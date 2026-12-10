#ifndef KIT_SIGNALS_H
#define KIT_SIGNALS_H
#include "inputs.h"
#include "motor.h"

/* L298N dual H-bridge.
 * Channel A, cabin motor: ENA = PA8 (TIM1_CH1 PWM, jumper removed), IN1 = PB12, IN2 = PB13.
 * Channel B is not used.
 * The L298 has no standby pin: ENA low (compare 0) is the inhibit, and the outputs coast. */
#define KIT_CALL_PINS ((1u << 3) | (1u << 4) | (1u << 15)) /* port B, NO to ground */
#define KIT_DIRECTION_BITS ((1u << 12) | (1u << 13))
/* TIM1 at 96 MHz / 5 = 19.2 MHz, 19200 counts: 1 kHz, close to the Arduino
 * analogWrite examples for the L298N. The bipolar L298 switches slowly, so a
 * low frequency keeps the useful part of each pulse. */
#define KIT_PWM_PRESCALER 5u
#define KIT_PWM_COUNTS 19200u
/* Door servo on TIM10_CH1 (PB8): 1 MHz tick, 50 Hz frame, compare in microseconds.
 * Provisional end points; calibrate with the real servo and door. */
#define KIT_SERVO_PRESCALER 96u /* TIM10 at 96 MHz */
#define KIT_SERVO_PERIOD_US 20000u
#define KIT_SERVO_CLOSED_US 1000u
#define KIT_SERVO_OPEN_US 2000u
typedef struct { uint32_t port_b_bsrr, compare; } KitSignals;
RawInputs kit_decode(uint32_t port_a, uint32_t port_b, uint16_t adc_y, uint16_t adc_x, bool fresh);
/* power: false for the bench image. The cabin motor then never gets a direction:
 * IN1 = IN2 = low with ENA pulsing is a brake, so the PWM can be measured on PA8
 * even if VM is connected by mistake. */
KitSignals kit_signals(MotorOutput command, bool power);
uint32_t kit_servo_compare(bool open);
/* Floor indicator servo on TIM3_CH1 (PA6), same 1 MHz tick and 50 Hz frame.
 * Pulses for "?", T, 1 and 2: 600/1200/1800/2400 us, nominally 54 degrees
 * apart (162 degrees total). Calibrate against the printed lid with the real servo.
 * Larger pulse turns the pointer to the right, seen from the front of the HMI.
 * If the real servo turns the other way, build with -DKIT_INDICATOR_MIRROR. */
#define KIT_INDICATOR_UNKNOWN_US 600u
#define KIT_INDICATOR_STEP_US 600u
uint32_t kit_indicator_compare(int floor);
#endif
