#include "kit_signals.h"
#include "elevator_config.h"

RawInputs kit_decode(uint32_t port_a, uint32_t port_b, uint16_t adc_y, uint16_t adc_x, bool fresh) {
    return (RawInputs){
        .joystick = adc_y, .joystick_x = adc_x, .valid = fresh,
        .button = !(port_a & (1u << 2)),
        .floors = (uint8_t)((~port_a >> 3) & 7u), /* NO to ground */
        .calls = (uint8_t)((!(port_b & (1u << 3)) ? 1u : 0u) | (!(port_b & (1u << 4)) ? 2u : 0u) |
                           (!(port_b & (1u << 15)) ? 4u : 0u)),
        .lower_limit = (port_b & (1u << 0)) != 0,
        .upper_limit = (port_b & (1u << 1)) != 0,
        .stop = (port_b & (1u << 10)) != 0 /* NC to ground */
    };
}

KitSignals kit_signals(MotorOutput command, bool power) {
    uint32_t direction = 0, compare = 0;
    if ((command.direction == 1 || command.direction == -1) &&
        command.pwm && command.pwm <= EL_PWM_MAX &&
        (command.stop == MOTOR_NORMAL || command.stop == MOTOR_REVERSAL)) {
        if (power) direction = command.direction == 1 ? (1u << 12) : (1u << 13);
        compare = (uint32_t)command.pwm * KIT_PWM_COUNTS / 1000u;
    }
    /* BSRR: low half sets, high half clears. Every pin not driven is cleared. */
    return (KitSignals){((KIT_DIRECTION_BITS ^ direction) << 16) | direction, compare};
}

uint32_t kit_servo_compare(bool open) {
    return open ? KIT_SERVO_OPEN_US : KIT_SERVO_CLOSED_US;
}

uint32_t kit_indicator_compare(int floor) {
    unsigned position = floor >= 0 && floor <= 2 ? (unsigned)floor + 1u : 0u; /* 0 = "?" */
    uint32_t us = KIT_INDICATOR_UNKNOWN_US + position * KIT_INDICATOR_STEP_US;
#ifdef KIT_INDICATOR_MIRROR
    us = 3000u - us; /* mirror around 1.5 ms */
#endif
    return us;
}
