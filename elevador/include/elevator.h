#ifndef ELEVATOR_H
#define ELEVATOR_H
#include "inputs.h"
#include "motor.h"
typedef enum { EL_INIT, EL_HOME, EL_IDLE, EL_CLOSING, EL_UP, EL_DOWN, EL_ARRIVAL, EL_FAULT, EL_STATE_COUNT } ElState;
typedef enum { FAULT_NONE, FAULT_STOP, FAULT_LIMIT, FAULT_SENSOR, FAULT_HOME_TIMEOUT,
    FAULT_TRAVEL_TIMEOUT, FAULT_POSITION, FAULT_INPUT, FAULT_DEADLINE, FAULT_DOOR } ElFault;
typedef enum { NOTICE_NONE, NOTICE_BUSY, NOTICE_SAME_FLOOR, NOTICE_NEED_HOME } ElNotice;
typedef struct {
    ElState state;
    ElFault fault;
    ElNotice notice;
    int last_floor, current_floor, destination, selection;
    int speed; /* travel speed level 0 slow, 1 medium, 2 fast */
    /* PWM command of each level, permille. Starts at the build values and can be
     * changed from the HMI in adjust mode; kept until power-off. */
    uint16_t level_pwm[3];
    bool adjusting; /* adjust mode, only while EL_IDLE */
    bool referenced;
    bool door_open; /* servo command; no position feedback */
    uint32_t state_ms, last_ms, floor_ms, notice_ms, door_ms, revision;
    Motor motor;
} Elevator;
void elevator_init(Elevator *e, uint32_t now);
void elevator_step(Elevator *e, const Sensors *s, InputEvent event, uint32_t now);
/* Floor shown by the dial servo in the HMI: the last confirmed floor while
 * referenced, -1 ("?") before referencing and in faults. */
int elevator_indicator(const Elevator *e);
/* Build-time PWM of a speed level, permille. */
uint16_t elevator_speed_pwm(int speed);
const char *elevator_speed_name(int speed);
const char *elevator_state_name(ElState state);
const char *elevator_fault_name(ElFault fault);
#endif
