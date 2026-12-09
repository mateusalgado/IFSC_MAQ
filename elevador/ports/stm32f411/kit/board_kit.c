/* L298N. The bench image never sets IN1/IN2. Power builds require a separate hardware record. */
#include "board_port.h"
#include "elevator_config.h"
#include "main.h"
#include "kit_signals.h"

#define DIRECTION_PINS (GPIO_PIN_12 | GPIO_PIN_13)
#define SAFETY_PINS (GPIO_PIN_0 | GPIO_PIN_1 | GPIO_PIN_10)
static uint32_t sample_started;
static uint16_t joystick[2] = {2048u, 2048u}; /* ADC1 channel 0 (Y, PA0) and 1 (X, PA1) */
static uint8_t channel, converted;
static volatile uint32_t safety_edges;

static void pins(GPIO_TypeDef *port, uint32_t mask, uint32_t mode, uint32_t pull) {
    GPIO_InitTypeDef cfg = {.Pin = mask, .Mode = mode, .Pull = pull};
    HAL_GPIO_Init(port, &cfg);
}

void board_safe_init(void) {
    __HAL_RCC_GPIOB_CLK_ENABLE();
    HAL_GPIO_WritePin(GPIOB, DIRECTION_PINS | GPIO_PIN_5, GPIO_PIN_RESET);
    pins(GPIOB, DIRECTION_PINS | GPIO_PIN_5, GPIO_MODE_OUTPUT_PP, GPIO_NOPULL);
    /* ENA (PA8) is the only inhibit of the L298: hold it low until TIM1 takes it.
       Before this line and during reset it floats; the board needs a pull-down. */
    __HAL_RCC_GPIOA_CLK_ENABLE();
    HAL_GPIO_WritePin(GPIOA, GPIO_PIN_8, GPIO_PIN_RESET);
    pins(GPIOA, GPIO_PIN_8, GPIO_MODE_OUTPUT_PP, GPIO_NOPULL);
}

void board_peripherals_init(void) {
    __HAL_RCC_GPIOA_CLK_ENABLE();
    __HAL_RCC_GPIOC_CLK_ENABLE();
    HAL_GPIO_WritePin(GPIOC, GPIO_PIN_13, GPIO_PIN_SET);
    pins(GPIOC, GPIO_PIN_13, GPIO_MODE_OUTPUT_PP, GPIO_NOPULL);
    pins(GPIOA, GPIO_PIN_0 | GPIO_PIN_1, GPIO_MODE_ANALOG, GPIO_NOPULL);
    pins(GPIOA, GPIO_PIN_2 | GPIO_PIN_3 | GPIO_PIN_4 | GPIO_PIN_5, GPIO_MODE_INPUT, GPIO_PULLUP);
    pins(GPIOB, SAFETY_PINS, GPIO_MODE_IT_RISING, GPIO_PULLUP);
    /* HMI floor buttons T, 1, 2. PB3/PB4 leave JTAG; SWD on PA13/PA14 is unaffected. */
    pins(GPIOB, KIT_CALL_PINS, GPIO_MODE_INPUT, GPIO_PULLUP);
    HAL_NVIC_SetPriority(EXTI0_IRQn, 4, 0);
    HAL_NVIC_SetPriority(EXTI1_IRQn, 4, 0);
    HAL_NVIC_SetPriority(EXTI15_10_IRQn, 4, 0);
    HAL_NVIC_EnableIRQ(EXTI0_IRQn);
    HAL_NVIC_EnableIRQ(EXTI1_IRQn);
    HAL_NVIC_EnableIRQ(EXTI15_10_IRQn);

    __HAL_RCC_TIM1_CLK_ENABLE();
    TIM1->PSC = KIT_PWM_PRESCALER - 1u;
    TIM1->ARR = KIT_PWM_COUNTS - 1u;
    TIM1->CCR1 = 0;
    TIM1->CCMR1 = TIM_CCMR1_OC1M_2 | TIM_CCMR1_OC1M_1; /* PWM mode 1 */
    TIM1->EGR = TIM_EGR_UG;
    TIM1->CCER = TIM_CCER_CC1E;
    TIM1->BDTR = TIM_BDTR_MOE;
    TIM1->CR1 = TIM_CR1_CEN;
    GPIO_InitTypeDef pwm = {.Pin = GPIO_PIN_8, .Mode = GPIO_MODE_AF_PP, .Alternate = GPIO_AF1_TIM1};
    HAL_GPIO_Init(GPIOA, &pwm);

    /* Door servo: TIM10_CH1 on PB8, 50 Hz, starts at the closed pulse. */
    __HAL_RCC_TIM10_CLK_ENABLE();
    TIM10->PSC = KIT_SERVO_PRESCALER - 1u;
    TIM10->ARR = KIT_SERVO_PERIOD_US - 1u;
    TIM10->CCR1 = kit_servo_compare(false);
    TIM10->CCMR1 = TIM_CCMR1_OC1M_2 | TIM_CCMR1_OC1M_1 | TIM_CCMR1_OC1PE; /* PWM mode 1 */
    TIM10->EGR = TIM_EGR_UG;
    TIM10->CCER = TIM_CCER_CC1E;
    TIM10->CR1 = TIM_CR1_ARPE | TIM_CR1_CEN;
    GPIO_InitTypeDef servo = {.Pin = GPIO_PIN_8, .Mode = GPIO_MODE_AF_PP, .Alternate = GPIO_AF3_TIM10};
    HAL_GPIO_Init(GPIOB, &servo);

    /* Floor indicator servo: TIM3_CH1 on PA6 (AF2), 50 Hz, starts at "?".
       TIM3 sits on APB1 (48 MHz, divider 2), so its clock is 96 MHz like TIM10. */
    __HAL_RCC_TIM3_CLK_ENABLE();
    TIM3->PSC = KIT_SERVO_PRESCALER - 1u;
    TIM3->ARR = KIT_SERVO_PERIOD_US - 1u;
    TIM3->CCR1 = kit_indicator_compare(-1);
    TIM3->CCMR1 = TIM_CCMR1_OC1M_2 | TIM_CCMR1_OC1M_1 | TIM_CCMR1_OC1PE; /* PWM mode 1 */
    TIM3->EGR = TIM_EGR_UG;
    TIM3->CCER = TIM_CCER_CC1E;
    TIM3->CR1 = TIM_CR1_ARPE | TIM_CR1_CEN;
    GPIO_InitTypeDef dial = {.Pin = GPIO_PIN_6, .Mode = GPIO_MODE_AF_PP, .Alternate = GPIO_AF2_TIM3};
    HAL_GPIO_Init(GPIOA, &dial);

    __HAL_RCC_ADC1_CLK_ENABLE();
    ADC1_COMMON->CCR = ADC_CCR_ADCPRE_0; /* APB2 / 4 = 24 MHz */
    ADC1->SMPR2 = ADC_SMPR2_SMP0 | ADC_SMPR2_SMP1; /* channels 0 and 1, 480 cycles */
    ADC1->SQR3 = 0u; /* one conversion per control cycle, alternating Y and X */
    ADC1->CR2 = ADC_CR2_ADON;
    HAL_Delay(1);
    ADC1->CR2 |= ADC_CR2_SWSTART;
    sample_started = HAL_GetTick();

    /* Independent reset if Control stops. Nominal 1 s at LSI = 32 kHz. */
    IWDG->KR = 0xCCCCu;
    IWDG->KR = 0x5555u;
    IWDG->PR = 3u;
    IWDG->RLR = 999u;
    uint32_t start = HAL_GetTick();
    while (IWDG->SR) {
        if (HAL_GetTick() - start > 50u) Error_Handler();
    }
    IWDG->KR = 0xAAAAu;
}

RawInputs board_read_inputs(void) {
    uint32_t mask = __get_PRIMASK();
    __disable_irq();
    uint32_t pa = GPIOA->IDR, pb = GPIOB->IDR | safety_edges;
    safety_edges = 0;
    __set_PRIMASK(mask);
    uint32_t status = ADC1->SR, now = HAL_GetTick();
    bool fresh = (status & ADC_SR_EOC) && !(status & ADC_SR_OVR) &&
                 now - sample_started <= EL_MAX_GAP_MS;
    if (fresh) { joystick[channel] = (uint16_t)ADC1->DR; converted |= (uint8_t)(1u << channel); }
    else converted = 0; /* a stale axis must not survive a failed conversion */
    RawInputs raw = kit_decode(pa, pb, joystick[0], joystick[1], fresh && converted == 3u);
    ADC1->SR = 0;
    channel ^= 1u;
    ADC1->SQR3 = channel;
    ADC1->CR2 |= ADC_CR2_SWSTART;
    sample_started = now;
    return raw;
}

void board_fault_disable(void) {
    GPIOB->BSRR = (uint32_t)DIRECTION_PINS << 16;
    if (RCC->APB2ENR & RCC_APB2ENR_TIM1EN) TIM1->CCR1 = 0;
}

static void safety_edge(uint32_t pin) {
    if (EXTI->PR & pin) {
        EXTI->PR = pin;
        safety_edges |= pin;
        board_fault_disable();
    }
}
void EXTI0_IRQHandler(void) { safety_edge(GPIO_PIN_0); }
void EXTI1_IRQHandler(void) { safety_edge(GPIO_PIN_1); }
void EXTI15_10_IRQHandler(void) { safety_edge(GPIO_PIN_10); }

void board_motor_write(MotorOutput output) {
#ifdef KIT_POWER_COMMISSIONED
    KitSignals signals = kit_signals(output, true);
#else
    KitSignals signals = kit_signals(output, false); /* bench: IN1 = IN2 = low, motor braked */
#endif
    uint32_t mask = __get_PRIMASK();
    __disable_irq();
    if (safety_edges || ((GPIOB->IDR | EXTI->PR) & SAFETY_PINS)) {
        safety_edges |= (GPIOB->IDR | EXTI->PR) & SAFETY_PINS;
        board_fault_disable();
        __set_PRIMASK(mask);
        return;
    }
    /* ENA is the only inhibit of the L298: drop it before IN1/IN2 change, so the
       bridge never sees a new direction with the old duty. Enable last, with the
       direction established, and only on a fresh read of the NC stop/limit chain. */
    if ((GPIOB->ODR & DIRECTION_PINS) != (signals.port_b_bsrr & DIRECTION_PINS)) TIM1->CCR1 = 0;
    GPIOB->BSRR = signals.port_b_bsrr;
    TIM1->CCR1 = signals.compare;
    __set_PRIMASK(mask);
}

/* The servo keeps its last pulse in faults and panics: the door holds position. */
void board_door_write(bool open) { TIM10->CCR1 = kit_servo_compare(open); }

void board_floor_indicator_write(int floor) { TIM3->CCR1 = kit_indicator_compare(floor); }

void board_indicators(ElState state) {
    HAL_GPIO_WritePin(GPIOC, GPIO_PIN_13, state == EL_IDLE ? GPIO_PIN_RESET : GPIO_PIN_SET);
    HAL_GPIO_WritePin(GPIOB, GPIO_PIN_5, state == EL_FAULT ? GPIO_PIN_SET : GPIO_PIN_RESET);
}

void board_watchdog_refresh(void) { IWDG->KR = 0xAAAAu; }

static void halt_on_fault(void) {
    __disable_irq();
    board_fault_disable();
    for (;;) { } /* IWDG resets the board once started. */
}

void NMI_Handler(void) { halt_on_fault(); }
void HardFault_Handler(void) { halt_on_fault(); }
void MemManage_Handler(void) { halt_on_fault(); }
void BusFault_Handler(void) { halt_on_fault(); }
void UsageFault_Handler(void) { halt_on_fault(); }
