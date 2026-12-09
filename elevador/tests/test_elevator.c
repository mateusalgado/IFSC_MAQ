#include "elevator.h"
#include "display.h"
#include "controller.h"
#include "elevator_config.h"
#include <assert.h>
#include <stdio.h>
#include <string.h>
static Elevator e;
static Sensors s;
static uint32_t now;
static unsigned tests;
static void tick(InputEvent event) {
    now += EL_CONTROL_MS; elevator_step(&e, &s, event, now);
    assert(e.motor.out.pwm <= EL_PWM_MAX);
    if (e.state == EL_INIT || e.state == EL_IDLE || e.state == EL_CLOSING ||
        e.state == EL_ARRIVAL || e.state == EL_FAULT)
        assert(e.motor.out.pwm == 0 && e.motor.out.direction == 0);
    /* Interlock: the hoist motor never runs with the door commanded open. */
    if (e.door_open) assert(e.motor.out.pwm == 0);
}
static void wait_ms(uint32_t ms) { for (uint32_t n = 0; n < ms; n += EL_CONTROL_MS) tick(EV_NONE); }
static void fresh(void) {
    now = 0; elevator_init(&e, now);
    s = (Sensors){.valid = true, .coherent = true, .ready = true};
}
static void home(void) {
    fresh(); tick(EV_LONG); assert(e.state == EL_HOME);
    wait_ms(EL_DOOR_MS + 500); assert(e.motor.out.direction == -1);
    s.floors = 1; tick(EV_NONE); assert(e.state == EL_ARRIVAL);
    wait_ms(EL_ARRIVAL_MS); assert(e.state == EL_IDLE && e.referenced);
}
/* Confirm a selected destination and wait for the door before the trip starts. */
static void depart(ElState expected) {
    tick(EV_CONFIRM); assert(e.state == EL_CLOSING && !e.door_open);
    wait_ms(EL_DOOR_MS); assert(e.state == expected);
}
static void to_second(void) {
    home(); tick(EV_UP); tick(EV_UP); depart(EL_UP);
    s.floors = 0; wait_ms(500);
    s.floors = 2; tick(EV_NONE); s.floors = 0; wait_ms(500);
    s.floors = 4; tick(EV_NONE); assert(e.state == EL_ARRIVAL);
    wait_ms(EL_ARRIVAL_MS); assert(e.last_floor == 2 && e.state == EL_IDLE);
}
static void test_boot(void) {
    fresh(); wait_ms(1000); assert(e.state == EL_INIT && !e.referenced);
    tick(EV_CONFIRM); assert(e.state == EL_INIT && e.notice == NOTICE_NEED_HOME);
    s.floors = 4; tick(EV_NONE); assert(!e.referenced);
}
static void test_home(void) { home(); assert(e.last_floor == 0); }
static void test_existing_ground(void) {
    fresh(); s.floors = 1; tick(EV_LONG); tick(EV_NONE);
    assert(e.state == EL_ARRIVAL && e.motor.out.pwm == 0);
}
static void test_both_directions(void) {
    to_second(); tick(EV_DOWN); tick(EV_DOWN); depart(EL_DOWN);
    s.floors = 0; wait_ms(500);
    assert(e.motor.out.direction == -1);
    s.floors = 2; tick(EV_NONE); s.floors = 0; wait_ms(500);
    s.floors = 1; tick(EV_NONE); wait_ms(EL_ARRIVAL_MS);
    assert(e.state == EL_IDLE && e.last_floor == 0);
}
static void test_same_floor(void) { home(); tick(EV_CONFIRM); assert(e.notice == NOTICE_SAME_FLOOR && e.state == EL_IDLE); }
static void test_busy(void) {
    home(); tick(EV_UP); depart(EL_UP); s.floors = 0; wait_ms(500);
    tick(EV_DOWN); tick(EV_CONFIRM); tick(EV_LONG);
    assert(e.state == EL_UP && e.destination == 1 && e.notice == NOTICE_BUSY);
    s.floors = 2; tick(EV_CONFIRM); wait_ms(EL_ARRIVAL_MS + 100);
    assert(e.state == EL_IDLE && e.destination == -1);
}
static void test_home_timeout(void) {
    fresh(); tick(EV_LONG); wait_ms(EL_HOME_TIMEOUT_MS);
    assert(e.state == EL_FAULT && e.fault == FAULT_HOME_TIMEOUT);
}
static void test_travel_timeout(void) {
    home(); tick(EV_UP); depart(EL_UP); s.floors = 0; wait_ms(EL_TRAVEL_TIMEOUT_MS);
    assert(e.state == EL_FAULT && e.fault == FAULT_TRAVEL_TIMEOUT);
}
static void test_sensors(void) {
    home(); s.floors = 3; tick(EV_CONFIRM); assert(e.fault == FAULT_SENSOR);
    home(); tick(EV_UP); tick(EV_UP); depart(EL_UP); s.floors = 4;
    tick(EV_NONE); assert(e.fault == FAULT_SENSOR); /* missing intermediate floor */
    home(); tick(EV_UP); depart(EL_UP); wait_ms(EL_DEPART_TIMEOUT_MS);
    assert(e.fault == FAULT_SENSOR);
}
static void test_limits(void) {
    for (unsigned limit = 0; limit < 2; ++limit) {
        home(); tick(EV_UP); depart(EL_UP); s.floors = 0; wait_ms(500);
        s.lower_limit = limit == 0; s.upper_limit = limit == 1;
        tick(EV_CONFIRM); assert(e.fault == FAULT_LIMIT && e.motor.out.pwm == 0);
        tick(EV_LONG); assert(e.state == EL_FAULT);
    }
    fresh(); s.lower_limit = true; s.upper_limit = true; tick(EV_LONG); assert(e.state == EL_FAULT);
}
static void test_stop_recovery(void) {
    home(); tick(EV_UP); depart(EL_UP); s.floors = 0; wait_ms(500);
    s.stop = true; tick(EV_CONFIRM); assert(e.fault == FAULT_STOP && !e.referenced);
    tick(EV_LONG); assert(e.state == EL_FAULT);
    s.stop = false; tick(EV_CONFIRM); assert(e.state == EL_FAULT);
    tick(EV_LONG); assert(e.state == EL_INIT && e.motor.out.pwm == 0);
    wait_ms(500); tick(EV_CONFIRM); assert(e.state == EL_INIT);
    tick(EV_LONG); assert(e.state == EL_HOME);
}
static void test_reset(void) {
    home(); tick(EV_UP); depart(EL_UP); s.floors = 0; wait_ms(500);
    elevator_init(&e, now); wait_ms(500);
    assert(e.state == EL_INIT && !e.referenced && e.last_floor == -1);
}
static void test_position_loss(void) { home(); s.floors = 0; tick(EV_CONFIRM); assert(e.fault == FAULT_POSITION); }
static void test_deadline(void) { home(); now += 100; tick(EV_UP); assert(e.fault == FAULT_DEADLINE); }
static void test_invalid_sample(void) { home(); s.valid = false; tick(EV_UP); assert(e.fault == FAULT_INPUT); }
static void test_wrap(void) {
    fresh(); now = UINT32_MAX - 200; elevator_init(&e, now);
    tick(EV_LONG); wait_ms(EL_DOOR_MS + 500); assert(e.state == EL_HOME && e.motor.out.direction == -1);
    wait_ms(EL_HOME_TIMEOUT_MS); assert(e.fault == FAULT_HOME_TIMEOUT);
}
static void test_motor(void) {
    Motor m; motor_init(&m, 0);
    for (uint32_t t = 10; t <= 2000; t += 10) motor_step(&m, t, 1, 1000);
    assert(m.out.pwm == EL_PWM_MAX && m.out.direction == 1);
    uint32_t t = 2000, zero = 0;
    do {
        t += 10; motor_step(&m, t, -1, EL_PWM_TRAVEL);
        if (m.out.pwm) assert(m.out.direction == 1);
    } while (m.out.pwm);
    zero = t;
    while (t + 10 < zero + EL_REVERSE_MS) { t += 10; motor_step(&m, t, -1, EL_PWM_TRAVEL); assert(m.out.pwm == 0); }
    t += 10; motor_step(&m, t, -1, EL_PWM_TRAVEL); assert(m.out.direction == -1 && m.out.pwm <= EL_RAMP_PER_SECOND * EL_CONTROL_MS / 1000u);
    motor_stop(&m, t, MOTOR_FAULT); assert(m.out.pwm == 0 && m.out.stop == MOTOR_FAULT);
    motor_step(&m, t + 10, 1, 250); assert(m.out.pwm == 0);
}
static RawInputs neutral(void) {
    return (RawInputs){.valid = true, .joystick = EL_ADC_CENTER, .joystick_x = EL_ADC_CENTER};
}
static void test_joystick(void) {
    Inputs i; Sensors out; RawInputs r = neutral(); inputs_init(&i, 0);
    unsigned count = 0; uint32_t t;
    for (t = 0; t < 1000; t += 10) assert(inputs_step(&i, &r, t, &out) == EV_NONE);
    r.joystick = 4095;
    for (; t < 2000; t += 10) if (inputs_step(&i, &r, t, &out) == EV_UP) ++count;
    assert(count == 1);
    r.joystick = 0;
    for (; t < 2500; t += 10) assert(inputs_step(&i, &r, t, &out) == EV_NONE);
    r.joystick = EL_ADC_CENTER;
    for (; t < 3000; t += 10) (void)inputs_step(&i, &r, t, &out);
    r.joystick = 0;
    for (; t < 4000; t += 10) if (inputs_step(&i, &r, t, &out) == EV_DOWN) ++count;
    assert(count == 2);
}
static void test_debounce(void) {
    Inputs i; Sensors out; RawInputs r = neutral(); inputs_init(&i, 0);
    (void)inputs_step(&i, &r, 100, &out);
    r.floors = 1; (void)inputs_step(&i, &r, 110, &out); assert(out.floors == 0);
    r.floors = 0; (void)inputs_step(&i, &r, 120, &out);
    r.floors = 1; (void)inputs_step(&i, &r, 130, &out);
    (void)inputs_step(&i, &r, 160, &out); assert(out.floors == 1);
    r.floors = 3; r.stop = true; (void)inputs_step(&i, &r, 170, &out);
    assert(!out.coherent && out.stop);
}
static void test_button(void) {
    Inputs i; Sensors out; RawInputs r = neutral(); inputs_init(&i, 0);
    r.button = true;
    for (uint32_t t = 0; t <= 1500; t += 10) assert(inputs_step(&i, &r, t, &out) == EV_NONE);
    r.button = false;
    for (uint32_t t = 1510; t <= 1600; t += 10) assert(inputs_step(&i, &r, t, &out) == EV_NONE);
    r.button = true;
    for (uint32_t t = 1610; t <= 1710; t += 10) assert(inputs_step(&i, &r, t, &out) == EV_NONE);
    r.button = false;
    (void)inputs_step(&i, &r, 1720, &out);
    assert(inputs_step(&i, &r, 1750, &out) == EV_CONFIRM);
    r.button = true; (void)inputs_step(&i, &r, 1800, &out); (void)inputs_step(&i, &r, 1830, &out);
    assert(inputs_step(&i, &r, 3000, &out) == EV_NONE);
    r.button = false; (void)inputs_step(&i, &r, 3010, &out);
    assert(inputs_step(&i, &r, 3040, &out) == EV_LONG);
}
static void test_display(void) {
    char lines[2][17]; home(); tick(EV_UP); depart(EL_UP); s.floors = 0; tick(EV_NONE);
    display_format(&e, 0, lines);
    assert(!strcmp(lines[0], "[T] \x01" "1   P\x03 V\xff\xff_"));
    assert(!strncmp(lines[1], "ENTRE  PWM", 10) && strchr(lines[1], '%'));
    assert(strlen(lines[0]) == 16 && strlen(lines[1]) == 16);
    s.floors = 2; tick(EV_NONE); display_format(&e, 0, lines); assert(lines[0][1] == '1');
    /* A fault shows a short code and the reset hint. */
    s.stop = true; tick(EV_NONE); s.stop = false; display_format(&e, 0, lines);
    assert(!strncmp(lines[0], "!E1 EMERGENCIA", 14) && !strncmp(lines[1], "SEGURE 1s=RESET", 15));
    for (int f = 0; f <= 9; ++f) {
        e.fault = (ElFault)f; display_format(&e, 0, lines);
        assert(strlen(lines[0]) == 16 && display_fault_code((ElFault)f)[0] == 'E');
    }
    assert(!strcmp(display_fault_code((ElFault)99), "E?"));
}
static void test_safety_sweep(void) {
    for (int st = EL_INIT; st < EL_STATE_COUNT; ++st) {
        for (int event = EV_NONE; event < EV_COUNT; ++event) {
            fresh(); e.state = (ElState)st; e.motor.out = (MotorOutput){1, 200, MOTOR_NORMAL};
            s.stop = true; tick((InputEvent)event);
            assert(e.state == EL_FAULT && e.motor.out.pwm == 0);
        }
    }
}
static void raw_wait(Controller *c, RawInputs *raw, uint32_t *time, uint32_t duration) {
    for (uint32_t j = 0; j < duration; j += 10) {
        *time += 10; controller_step(c, raw, *time);
    }
}
static void raw_press(Controller *c, RawInputs *raw, uint32_t *time, uint32_t duration) {
    raw->button = true; raw_wait(c, raw, time, duration);
    raw->button = false; raw_wait(c, raw, time, 100);
}
static void test_integrated_raw_trip(void) {
    Controller c; RawInputs raw = neutral(); uint32_t time = 0;
    controller_init(&c, time); raw_wait(&c, &raw, &time, 200);
    raw_press(&c, &raw, &time, 1100); assert(c.elevator.state == EL_HOME);
    raw_wait(&c, &raw, &time, 500); raw.floors = 1;
    raw_wait(&c, &raw, &time, 500); assert(c.elevator.state == EL_IDLE);
    raw.joystick = 4095; raw_wait(&c, &raw, &time, 200);
    raw.joystick = 2048; raw_wait(&c, &raw, &time, 200);
    raw_press(&c, &raw, &time, 100); assert(c.elevator.state == EL_CLOSING);
    raw_wait(&c, &raw, &time, EL_DOOR_MS); assert(c.elevator.state == EL_UP);
    raw.floors = 0; raw_wait(&c, &raw, &time, 500);
    raw.button = true; raw_wait(&c, &raw, &time, 100);
    raw.floors = 2; raw_wait(&c, &raw, &time, 500);
    raw.button = false; raw_wait(&c, &raw, &time, 100);
    assert(c.elevator.state == EL_IDLE && c.elevator.notice == NOTICE_NONE);
}
static void test_fault_requires_new_press(void) {
    Controller c; RawInputs raw = neutral(); uint32_t time = 0;
    controller_init(&c, time); raw_wait(&c, &raw, &time, 200);
    raw.button = true; raw_wait(&c, &raw, &time, 1100);
    raw.stop = true; raw_wait(&c, &raw, &time, 10);
    raw.stop = false; raw.button = false; raw_wait(&c, &raw, &time, 100);
    assert(c.elevator.state == EL_FAULT);
    raw_press(&c, &raw, &time, 1100); assert(c.elevator.state == EL_INIT);
}
static void test_door(void) {
    /* Closed while unreferenced and during the whole reference search. */
    fresh(); assert(!e.door_open);
    tick(EV_LONG); wait_ms(EL_DOOR_MS - 20);
    assert(e.state == EL_HOME && e.motor.out.pwm == 0); /* waits for the servo */
    wait_ms(200); assert(e.motor.out.direction == -1 && !e.door_open);
    s.floors = 1; tick(EV_NONE); assert(e.state == EL_ARRIVAL && !e.door_open);
    wait_ms(EL_ARRIVAL_MS); assert(e.state == EL_IDLE);
    tick(EV_NONE); assert(e.door_open);
    /* A request closes the door first; the trip starts only after the allowance. */
    tick(EV_UP); tick(EV_CONFIRM); assert(e.state == EL_CLOSING && !e.door_open);
    tick(EV_DOWN); assert(e.state == EL_CLOSING && e.notice == NOTICE_NONE);
    tick(EV_CALL2); assert(e.state == EL_CLOSING && e.notice == NOTICE_BUSY);
    wait_ms(EL_DOOR_MS - 30); assert(e.state == EL_CLOSING);
    wait_ms(30); assert(e.state == EL_UP && e.destination == 1);
    s.floors = 0; wait_ms(500); assert(e.motor.out.direction == 1 && !e.door_open);
    s.floors = 2; tick(EV_NONE); wait_ms(EL_ARRIVAL_MS); tick(EV_NONE);
    assert(e.state == EL_IDLE && e.door_open && e.last_floor == 1);
    /* Losing the floor sensor while closing is a position fault. */
    home(); tick(EV_UP); tick(EV_CONFIRM); s.floors = 0; tick(EV_NONE);
    assert(e.fault == FAULT_POSITION);
    /* A fault freezes the door; recognition closes it without motion. */
    home(); tick(EV_NONE); assert(e.door_open);
    s.stop = true; tick(EV_NONE); assert(e.state == EL_FAULT && e.door_open);
    s.stop = false; tick(EV_LONG); assert(e.state == EL_INIT && !e.door_open);
    tick(EV_LONG); assert(e.state == EL_HOME);
    s.floors = 0; wait_ms(EL_DOOR_MS - 30); assert(e.motor.out.pwm == 0);
    wait_ms(200); assert(e.motor.out.direction == -1);
    /* Defensive interlock: an open command during travel is a door fault. */
    home(); tick(EV_UP); depart(EL_UP); e.door_open = true; tick(EV_NONE);
    assert(e.fault == FAULT_DOOR && e.motor.out.pwm == 0);
}
static void test_door_display(void) {
    char lines[2][17]; home(); tick(EV_NONE);
    display_format(&e, 0, lines);
    assert(!strcmp(lines[0], "[T] ~T   P\x04 V\xff\xff_") && !strncmp(lines[1], "PRONTO \x05" "AND \x06" "VEL", 16));
    tick(EV_UP); tick(EV_CONFIRM);
    display_format(&e, 0, lines);
    assert(!strcmp(lines[0], "[T] \x01" "1   P\x03 V\xff\xff_") && !strncmp(lines[1], "FECHANDO PORTA", 14));
    assert(strlen(lines[0]) == 16 && strlen(lines[1]) == 16);
}
static void test_calls(void) {
    /* A call from another floor closes the door and travels there. */
    home(); tick(EV_CALL2); assert(e.state == EL_CLOSING && e.destination == 2 && !e.door_open);
    wait_ms(EL_DOOR_MS); assert(e.state == EL_UP);
    s.floors = 0; wait_ms(500); s.floors = 2; tick(EV_NONE); s.floors = 0; wait_ms(500);
    s.floors = 4; tick(EV_NONE); wait_ms(EL_ARRIVAL_MS); tick(EV_NONE);
    assert(e.state == EL_IDLE && e.last_floor == 2 && e.door_open && e.selection == 2);
    /* A call on the current floor keeps the door open and only warns. */
    tick(EV_CALL2); assert(e.state == EL_IDLE && e.notice == NOTICE_SAME_FLOOR && e.door_open);
    /* Calls are refused while busy and before referencing. */
    tick(EV_CALL0); assert(e.state == EL_CLOSING);
    tick(EV_CALL1); assert(e.destination == 0 && e.notice == NOTICE_BUSY);
    fresh(); tick(EV_CALL1); assert(e.state == EL_INIT && e.notice == NOTICE_NEED_HOME);
}
static void test_call_inputs(void) {
    Inputs i; Sensors out; RawInputs r = neutral(); inputs_init(&i, 0);
    unsigned seen[EV_COUNT] = {0}; uint32_t t;
    for (t = 0; t < 200; t += 10) (void)inputs_step(&i, &r, t, &out);
    /* A 20 ms bounce is rejected; a held press is delivered once. */
    r.calls = 2; (void)inputs_step(&i, &r, t, &out); t += 20;
    r.calls = 0; for (; t < 300; t += 10) ++seen[inputs_step(&i, &r, t, &out)];
    assert(seen[EV_CALL1] == 0);
    r.calls = 2; for (; t < 1500; t += 10) ++seen[inputs_step(&i, &r, t, &out)];
    assert(seen[EV_CALL1] == 1);
    /* Two buttons pressed together are delivered one after the other. */
    r.calls = 0; for (; t < 1600; t += 10) (void)inputs_step(&i, &r, t, &out);
    r.calls = 5; for (; t < 1800; t += 10) ++seen[inputs_step(&i, &r, t, &out)];
    assert(seen[EV_CALL0] == 1 && seen[EV_CALL2] == 1);
}
static void test_call_trip_raw(void) {
    Controller c; RawInputs raw = neutral(); uint32_t time = 0;
    controller_init(&c, time); raw_wait(&c, &raw, &time, 200);
    raw_press(&c, &raw, &time, 1100); raw.floors = 1;
    raw_wait(&c, &raw, &time, EL_DOOR_MS + 500); assert(c.elevator.state == EL_IDLE);
    raw.calls = 2; raw_wait(&c, &raw, &time, 100); raw.calls = 0;
    assert(c.elevator.state == EL_CLOSING && c.elevator.destination == 1);
    /* A call pressed during the door closing is discarded, not queued. */
    raw.calls = 4; raw_wait(&c, &raw, &time, 100); raw.calls = 0;
    raw_wait(&c, &raw, &time, EL_DOOR_MS); assert(c.elevator.state == EL_UP);
    raw.floors = 0; raw_wait(&c, &raw, &time, 300); raw.floors = 2;
    raw_wait(&c, &raw, &time, 500); assert(c.elevator.state == EL_IDLE && c.elevator.last_floor == 1);
    assert(c.elevator.destination == -1);
}
/* Three travel speeds chosen with joystick X while stopped; medium by default. */
static uint16_t travel_pwm(void) {
    to_second(); tick(EV_DOWN); tick(EV_DOWN); depart(EL_DOWN);
    s.floors = 0; wait_ms(3000); assert(e.state == EL_DOWN);
    return e.motor.out.pwm;
}
static void test_speed(void) {
    char lines[2][17];
    home(); assert(e.speed == 1);
    display_format(&e, 0, lines); assert(!strcmp(lines[0] + 13, "\xff\xff_"));
    tick(EV_LEFT); tick(EV_LEFT); assert(e.speed == 0);
    display_format(&e, 0, lines); assert(!strcmp(lines[0] + 13, "\xff__") && strlen(lines[1]) == 16);
    tick(EV_RIGHT); tick(EV_RIGHT); tick(EV_RIGHT); assert(e.speed == 2);
    display_format(&e, 0, lines); assert(!strcmp(lines[0] + 13, "\xff\xff\xff"));
    assert(EL_PWM_SLOW < EL_PWM_TRAVEL && EL_PWM_TRAVEL < EL_PWM_FAST && EL_PWM_FAST <= EL_PWM_MAX);
    assert(travel_pwm() == EL_PWM_TRAVEL);
    /* to_second() re-homes, which keeps the speed of a fresh start: set it after. */
    to_second(); tick(EV_LEFT); tick(EV_DOWN); tick(EV_DOWN); depart(EL_DOWN);
    s.floors = 0; wait_ms(3000); assert(e.motor.out.pwm == EL_PWM_SLOW);
    to_second(); tick(EV_RIGHT); tick(EV_DOWN); tick(EV_DOWN); depart(EL_DOWN);
    s.floors = 0; wait_ms(3000); assert(e.motor.out.pwm == EL_PWM_FAST);
    /* The level cannot change during a trip; joystick moves are ignored. */
    tick(EV_LEFT); assert(e.speed == 2 && e.notice == NOTICE_NONE);
}
/* HMI adjust mode: long press while stopped, 1 % steps, ordered levels, 10..30 %. */
static void test_adjust(void) {
    char lines[2][17];
    home(); tick(EV_LONG); assert(e.adjusting && e.state == EL_IDLE && e.door_open);
    display_format(&e, 0, lines);
    assert(!strcmp(lines[0], "AJUSTE V\xff\xff_  80%") && !strcmp(lines[1], "\x05PWM \x06NIV CLQ=OK"));
    tick(EV_UP); assert(e.level_pwm[1] == EL_PWM_TRAVEL + 10 && e.selection == 0);
    for (int n = 0; n < 80; ++n) tick(EV_UP);
    assert(e.level_pwm[1] == e.level_pwm[2]); /* medium never passes fast */
    tick(EV_RIGHT); assert(e.speed == 2);
    for (int n = 0; n < 80; ++n) tick(EV_UP);
    assert(e.level_pwm[2] == EL_PWM_MAX); /* never above the build cap */
    tick(EV_LEFT); tick(EV_LEFT); assert(e.speed == 0);
    for (int n = 0; n < 80; ++n) tick(EV_DOWN);
    assert(e.level_pwm[0] == EL_PWM_ADJ_MIN);
    display_format(&e, 0, lines); assert(!strcmp(lines[0], "AJUSTE V\xff__  10%"));
    /* A click leaves without starting a trip. */
    tick(EV_CONFIRM); assert(!e.adjusting && e.state == EL_IDLE && e.notice == NOTICE_NONE);
    tick(EV_UP); assert(e.selection == 1 && e.level_pwm[0] == EL_PWM_ADJ_MIN);
    /* The adjusted level is used on the next trip and kept after re-homing. */
    depart(EL_UP); s.floors = 0; wait_ms(3000);
    assert(e.state == EL_UP && e.motor.out.pwm == EL_PWM_ADJ_MIN);
    s.floors = 2; tick(EV_NONE); wait_ms(EL_ARRIVAL_MS + 10); assert(e.state == EL_IDLE);
    /* A floor call leaves the mode and is served. */
    tick(EV_LONG); assert(e.adjusting);
    tick(EV_CALL0); assert(!e.adjusting && e.state == EL_CLOSING && e.destination == 0);
    /* Any fault ends the mode. */
    home(); tick(EV_LONG); assert(e.adjusting);
    s.stop = true; tick(EV_NONE); assert(e.state == EL_FAULT && !e.adjusting);
}
static void test_speed_inputs(void) {
    Inputs i; Sensors out; RawInputs r = neutral(); inputs_init(&i, 0);
    unsigned seen[EV_COUNT] = {0}; uint32_t t;
    for (t = 0; t < 200; t += 10) assert(inputs_step(&i, &r, t, &out) == EV_NONE);
    r.joystick_x = 4095; for (; t < 1200; t += 10) ++seen[inputs_step(&i, &r, t, &out)];
    r.joystick_x = EL_ADC_CENTER; for (; t < 1700; t += 10) ++seen[inputs_step(&i, &r, t, &out)];
    r.joystick_x = 0; for (; t < 2700; t += 10) ++seen[inputs_step(&i, &r, t, &out)];
    assert(seen[EV_RIGHT] == 1 && seen[EV_LEFT] == 1 && seen[EV_UP] == 0 && seen[EV_DOWN] == 0);
    r.joystick_x = 5000; (void)inputs_step(&i, &r, t, &out); assert(!out.valid);
}
/* The dial in the HMI shows "?" until referenced and in faults, then the last confirmed floor. */
static void test_indicator(void) {
    fresh(); assert(elevator_indicator(&e) == -1);
    tick(EV_LONG); wait_ms(EL_DOOR_MS + 100); assert(e.state == EL_HOME && elevator_indicator(&e) == -1);
    s.floors = 1; tick(EV_NONE); wait_ms(EL_ARRIVAL_MS); assert(elevator_indicator(&e) == 0);
    tick(EV_UP); tick(EV_UP); depart(EL_UP);
    s.floors = 0; wait_ms(300); assert(elevator_indicator(&e) == 0);
    s.floors = 2; tick(EV_NONE); assert(elevator_indicator(&e) == 1); /* passing the 1st floor */
    s.floors = 0; wait_ms(300); s.floors = 4; tick(EV_NONE); wait_ms(EL_ARRIVAL_MS);
    assert(e.state == EL_IDLE && elevator_indicator(&e) == 2);
    s.stop = true; tick(EV_NONE); assert(e.state == EL_FAULT && elevator_indicator(&e) == -1);
}
#define RUN(fn) do { fn(); ++tests; puts("PASS " #fn); } while (0)
int main(void) {
    RUN(test_boot); RUN(test_home); RUN(test_existing_ground); RUN(test_both_directions);
    RUN(test_same_floor); RUN(test_busy); RUN(test_home_timeout); RUN(test_travel_timeout);
    RUN(test_sensors); RUN(test_limits); RUN(test_stop_recovery); RUN(test_reset);
    RUN(test_position_loss); RUN(test_deadline); RUN(test_invalid_sample); RUN(test_wrap);
    RUN(test_motor); RUN(test_joystick); RUN(test_debounce); RUN(test_button);
    RUN(test_display); RUN(test_safety_sweep); RUN(test_integrated_raw_trip);
    RUN(test_fault_requires_new_press); RUN(test_door); RUN(test_door_display);
    RUN(test_calls); RUN(test_call_inputs); RUN(test_call_trip_raw);
    RUN(test_speed); RUN(test_adjust); RUN(test_speed_inputs); RUN(test_indicator);
    printf("%u test groups passed\n", tests); return 0;
}
