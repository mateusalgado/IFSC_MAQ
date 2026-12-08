#include "elevator.h"
#include "elevator_config.h"
#include <string.h>
static int floor_number(uint8_t bits) {
    return bits == 1 ? 0 : bits == 2 ? 1 : bits == 4 ? 2 : -1;
}
static void state(Elevator *e, ElState next, uint32_t now) {
    e->state = next; e->state_ms = now; ++e->revision;
    e->adjusting = false; /* adjust mode never survives leaving EL_IDLE */
}
static void notice(Elevator *e, ElNotice n, uint32_t now) {
    e->notice = n; e->notice_ms = now; ++e->revision;
}
/* Only a button press is a request that can be refused; joystick moves while
 * busy are ignored, so a noisy axis cannot keep "busy" on the display. */
static void refuse(Elevator *e, InputEvent event, uint32_t now) {
    if (event == EV_CONFIRM || event == EV_LONG || (event >= EV_CALL0 && event <= EV_CALL2))
        notice(e, NOTICE_BUSY, now);
}
/* The door servo has no feedback: "closed" means commanded closed for long
 * enough to finish its travel. The hoist motor may only run in that condition. */
static void door(Elevator *e, bool open, uint32_t now) {
    if (e->door_open != open) { e->door_open = open; e->door_ms = now; ++e->revision; }
}
static bool door_closed(const Elevator *e, uint32_t now) {
    return !e->door_open && (uint32_t)(now - e->door_ms) >= EL_DOOR_MS;
}
/* A fault freezes the door where it was commanded; only recognition closes it. */
static void fail(Elevator *e, ElFault f, uint32_t now) {
    motor_stop(&e->motor, now, MOTOR_FAULT);
    if (e->state != EL_FAULT) {
        e->fault = f; e->referenced = false; e->destination = -1;
        e->notice = NOTICE_NONE; state(e, EL_FAULT, now);
    }
}
void elevator_init(Elevator *e, uint32_t now) {
    memset(e, 0, sizeof *e);
    e->last_floor = e->current_floor = e->destination = -1;
    e->speed = 1;
    for (int n = 0; n < 3; ++n) e->level_pwm[n] = elevator_speed_pwm(n);
    e->last_ms = e->state_ms = e->door_ms = now;
    motor_init(&e->motor, now);
}
static void arrive(Elevator *e, uint32_t now) {
    /* Stop at the confirmed point sensor; no invented pre-arrival deceleration. */
    motor_stop(&e->motor, now, MOTOR_NORMAL);
    e->last_floor = e->current_floor;
    e->referenced = true;
    state(e, EL_ARRIVAL, now);
}
typedef void (*Handler)(Elevator *, InputEvent, uint32_t);
static void initializing(Elevator *e, InputEvent event, uint32_t now) {
    if (event == EV_LONG) {
        e->destination = 0; e->floor_ms = now;
        state(e, EL_HOME, now);
    } else if (event != EV_NONE) notice(e, NOTICE_NEED_HOME, now);
}
static void homing(Elevator *e, InputEvent event, uint32_t now) {
    refuse(e, event, now);
    if ((uint32_t)(now - e->state_ms) >= EL_HOME_TIMEOUT_MS) {
        fail(e, FAULT_HOME_TIMEOUT, now); return;
    }
    if (e->current_floor == 0) { arrive(e, now); return; }
    if (!door_closed(e, now)) { motor_stop(&e->motor, now, MOTOR_NORMAL); return; }
    motor_step(&e->motor, now, -1, EL_PWM_HOME);
}
/* HMI adjust mode: up/down change the PWM of the chosen level by 1 %, left/right
 * choose the level, a click or a long press leaves. Levels stay ordered
 * slow <= medium <= fast inside [EL_PWM_ADJ_MIN, EL_PWM_MAX].
 * Returns false only for a floor call, which leaves the mode and is served. */
static bool adjust(Elevator *e, InputEvent event) {
    int n = e->speed;
    unsigned low = n > 0 ? e->level_pwm[n - 1] : EL_PWM_ADJ_MIN;
    unsigned high = n < 2 ? e->level_pwm[n + 1] : EL_PWM_MAX;
    unsigned pwm = e->level_pwm[n];
    switch (event) {
    case EV_UP:    pwm = pwm + EL_PWM_ADJ_STEP > high ? high : pwm + EL_PWM_ADJ_STEP; break;
    case EV_DOWN:  pwm = pwm < low + EL_PWM_ADJ_STEP ? low : pwm - EL_PWM_ADJ_STEP; break;
    case EV_RIGHT: if (n < 2) ++e->speed; break;
    case EV_LEFT:  if (n > 0) --e->speed; break;
    case EV_CONFIRM:
    case EV_LONG:  e->adjusting = false; break;
    case EV_CALL0: case EV_CALL1: case EV_CALL2: e->adjusting = false; return false;
    default: return true;
    }
    e->level_pwm[n] = (uint16_t)pwm; ++e->revision;
    return true;
}
static void idle(Elevator *e, InputEvent event, uint32_t now) {
    if (e->current_floor != e->last_floor || !e->referenced) {
        fail(e, FAULT_POSITION, now); return;
    }
    door(e, true, now);
    if (e->adjusting) {
        if (adjust(e, event)) return; /* a floor call leaves the mode and is served */
    } else if (event == EV_LONG) { e->adjusting = true; ++e->revision; return; }
    if (event == EV_UP && e->selection < 2) { ++e->selection; ++e->revision; }
    if (event == EV_DOWN && e->selection > 0) { --e->selection; ++e->revision; }
    if (event == EV_RIGHT && e->speed < 2) { ++e->speed; ++e->revision; }
    if (event == EV_LEFT && e->speed > 0) { --e->speed; ++e->revision; }
    if (event >= EV_CALL0 && event <= EV_CALL2) {
        /* An HMI floor button is a selected and confirmed request for that floor. */
        e->selection = (int)(event - EV_CALL0); ++e->revision;
        event = EV_CONFIRM;
    }
    if (event == EV_CONFIRM) {
        if (e->selection == e->current_floor) { notice(e, NOTICE_SAME_FLOOR, now); return; }
        e->destination = e->selection;
        e->notice = NOTICE_NONE;
        door(e, false, now);
        state(e, EL_CLOSING, now);
    }
}
static void closing(Elevator *e, InputEvent event, uint32_t now) {
    refuse(e, event, now);
    if (e->current_floor != e->last_floor) { fail(e, FAULT_POSITION, now); return; }
    if (door_closed(e, now)) {
        e->floor_ms = now;
        state(e, e->destination > e->current_floor ? EL_UP : EL_DOWN, now);
    }
}
static void moving(Elevator *e, InputEvent event, uint32_t now) {
    refuse(e, event, now);
    if ((uint32_t)(now - e->state_ms) >= EL_TRAVEL_TIMEOUT_MS) {
        fail(e, FAULT_TRAVEL_TIMEOUT, now); return;
    }
    if (!door_closed(e, now)) { fail(e, FAULT_DOOR, now); return; }
    int direction = e->state == EL_UP ? 1 : -1;
    if (e->current_floor >= 0 && e->current_floor != e->last_floor) {
        if (e->current_floor != e->last_floor + direction) {
            fail(e, FAULT_SENSOR, now); return;
        }
        e->last_floor = e->current_floor; e->floor_ms = now; ++e->revision;
    }
    if (e->current_floor == e->destination) { arrive(e, now); return; }
    if (e->current_floor >= 0 && (uint32_t)(now - e->floor_ms) >= EL_DEPART_TIMEOUT_MS) {
        fail(e, FAULT_SENSOR, now); return;
    }
    motor_step(&e->motor, now, direction, e->level_pwm[e->speed < 0 ? 0 : e->speed > 2 ? 2 : e->speed]);
}
static void arrival(Elevator *e, InputEvent event, uint32_t now) {
    refuse(e, event, now);
    if (e->current_floor != e->last_floor) { fail(e, FAULT_POSITION, now); return; }
    if ((uint32_t)(now - e->state_ms) >= EL_ARRIVAL_MS) {
        e->selection = e->last_floor; e->destination = -1;
        state(e, EL_IDLE, now);
    }
}
static void faulted(Elevator *e, InputEvent event, uint32_t now) {
    if (event == EV_LONG) {
        e->fault = FAULT_NONE;
        door(e, false, now);
        /* Recognition never starts motion. A second, separate long press homes. */
        state(e, EL_INIT, now);
    }
}
void elevator_step(Elevator *e, const Sensors *s, InputEvent event, uint32_t now) {
    static const Handler handlers[EL_STATE_COUNT] = {
        initializing, homing, idle, closing, moving, moving, arrival, faulted
    };
    uint32_t dt = now - e->last_ms; e->last_ms = now;
    e->current_floor = floor_number(s->floors);
    if (e->notice != NOTICE_NONE && (uint32_t)(now - e->notice_ms) >= EL_NOTICE_MS) {
        e->notice = NOTICE_NONE; ++e->revision;
    }
    /* Global guards run before every state and every ordinary input event. */
    if (s->stop) { fail(e, FAULT_STOP, now); return; }
    if (s->lower_limit || s->upper_limit) { fail(e, FAULT_LIMIT, now); return; }
    if (!s->valid) { fail(e, FAULT_INPUT, now); return; }
    if (!s->coherent || s->floors > 7 || (s->floors & (s->floors - 1u))) {
        fail(e, FAULT_SENSOR, now); return;
    }
    if (dt > EL_MAX_GAP_MS) { fail(e, FAULT_DEADLINE, now); return; }
    if (!s->ready) { motor_stop(&e->motor, now, MOTOR_NORMAL); return; }
    if ((unsigned)e->state >= EL_STATE_COUNT) { fail(e, FAULT_SENSOR, now); return; }
    handlers[e->state](e, event, now);
}
int elevator_indicator(const Elevator *e) {
    if (!e->referenced || e->state == EL_FAULT || e->last_floor < 0 || e->last_floor > 2) return -1;
    return e->last_floor;
}
uint16_t elevator_speed_pwm(int speed) {
    return speed <= 0 ? EL_PWM_SLOW : speed == 1 ? EL_PWM_TRAVEL : EL_PWM_FAST;
}
const char *elevator_speed_name(int speed) {
    return speed <= 0 ? "baixa" : speed == 1 ? "media" : "alta";
}
const char *elevator_state_name(ElState s) {
    static const char *const names[] = {"INICIO", "REFERENCIA", "PARADO", "FECHANDO", "SUBIDA", "DESCIDA", "CHEGADA", "FALHA"};
    return (unsigned)s < EL_STATE_COUNT ? names[s] : "INVALIDO";
}
const char *elevator_fault_name(ElFault f) {
    static const char *const names[] = {"nenhuma", "parada", "fim_curso", "sensor", "tempo_ref", "tempo_viagem", "posicao", "entrada", "prazo_controle", "porta"};
    return (unsigned)f < sizeof names / sizeof names[0] ? names[f] : "invalida";
}
