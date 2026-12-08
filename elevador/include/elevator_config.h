#ifndef ELEVATOR_CONFIG_H
#define ELEVATOR_CONFIG_H
/* Provisional simulation values. Recalibrate before energizing a real motor. */
#define EL_CONTROL_MS 10u
#define EL_MAX_GAP_MS 50u
#define EL_DEBOUNCE_MS 30u
#define EL_SETTLE_MS 100u
#define EL_LONG_PRESS_MS 1000u
#define EL_HOME_TIMEOUT_MS 15000u
#define EL_TRAVEL_TIMEOUT_MS 20000u
#define EL_DEPART_TIMEOUT_MS 2000u
#define EL_ARRIVAL_MS 300u
#define EL_DOOR_MS 800u /* servo travel allowance; the door has no sensor */
#define EL_NOTICE_MS 1500u
#ifndef KIT_POWER_COMMISSIONED
#define EL_PWM_MAX 1000u /* permille, command only; NOT measured speed */
#define EL_PWM_HOME 500u /* the L298N drops 2-3 V: low duty does not move the TT motor */
#define EL_PWM_SLOW 600u   /* speed level 0 */
#define EL_PWM_TRAVEL 800u /* speed level 1, the default */
#define EL_PWM_FAST 1000u  /* speed level 2 */
#define EL_RAMP_PER_SECOND 1000u /* 0 to 80 % in 0.8 s, well inside the 2 s departure check */
#define EL_REVERSE_MS 300u
#else
#if !defined(EL_PWM_MAX) || !defined(EL_PWM_HOME) || !defined(EL_PWM_TRAVEL) || !defined(EL_PWM_SLOW) || !defined(EL_PWM_FAST) || !defined(EL_RAMP_PER_SECOND) || !defined(EL_REVERSE_MS)
#error Missing commissioned motor parameters
#endif
#endif
#define EL_PWM_ADJ_MIN 300u /* lowest level PWM accepted by the HMI adjust mode */
#define EL_PWM_ADJ_STEP 10u /* one joystick move = 1 % */
#define EL_ADC_CENTER 2048
#define EL_ADC_DEADZONE 250
#define EL_ADC_TRIGGER 700
#define EL_LCD_MS 100u
#define EL_LOG_QUEUE_LENGTH 16u
#define EL_LOG_PERIOD_MS 1000u
#if EL_PWM_ADJ_MIN > EL_PWM_SLOW || EL_PWM_ADJ_STEP == 0
#error "the HMI PWM adjustment limits are inconsistent"
#endif
#if EL_PWM_HOME > EL_PWM_MAX || EL_PWM_TRAVEL > EL_PWM_MAX || EL_PWM_SLOW > EL_PWM_TRAVEL || \
    EL_PWM_TRAVEL > EL_PWM_FAST || EL_PWM_FAST > EL_PWM_MAX || EL_PWM_MAX > 1000
#error Invalid provisional motor limits
#endif
#endif
