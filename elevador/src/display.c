#include "display.h"
#include <stdio.h>
#include <string.h>

/* 5 x 8 bitmaps, one byte per pixel row, bit 4 = leftmost column. */
const unsigned char display_glyphs[DISPLAY_GLYPHS][8] = {
    {0},                                                  /* slot 0, unused */
    {0x04, 0x0e, 0x15, 0x04, 0x04, 0x04, 0x04, 0x00},     /* up arrow */
    {0x04, 0x04, 0x04, 0x04, 0x15, 0x0e, 0x04, 0x00},     /* down arrow */
    {0x1f, 0x15, 0x15, 0x15, 0x15, 0x15, 0x1f, 0x00},     /* door closed: two leaves */
    {0x1f, 0x11, 0x11, 0x11, 0x11, 0x11, 0x1f, 0x00},     /* door open: empty frame */
    {0x04, 0x0e, 0x15, 0x04, 0x15, 0x0e, 0x04, 0x00},     /* up-down: floor selection */
    {0x00, 0x00, 0x0a, 0x1f, 0x0a, 0x00, 0x00, 0x00},     /* left-right: speed selection */
};

static void line(char dst[17], const char *src) {
    size_t n = strlen(src); if (n > 16) n = 16;
    memset(dst, ' ', 16); memcpy(dst, src, n); dst[16] = '\0';
}

static char floor_char(int floor) {
    return floor == 0 ? 'T' : floor == 1 ? '1' : floor == 2 ? '2' : '?';
}

const char *display_fault_code(ElFault f) {
    static const char *const codes[] = {"E0", "E1", "E2", "E3", "E4", "E5", "E6", "E7", "E8", "E9"};
    return (unsigned)f < sizeof codes / sizeof codes[0] ? codes[f] : "E?";
}

static const char *fault_text(ElFault f) {
    static const char *const texts[] = {"", "EMERGENCIA", "FIM DE CURSO", "SENSOR", "TEMPO REF",
        "TEMPO VIAGEM", "POSICAO", "ENTRADA", "PRAZO CTRL", "PORTA"};
    return (unsigned)f < sizeof texts / sizeof texts[0] ? texts[f] : "";
}

void display_format(const Elevator *e, uint32_t now, char lines[2][17]) {
    (void)now;
    char a[32], b[32];
    bool moving = e->state == EL_UP || e->state == EL_DOWN || e->state == EL_HOME;
    int shown = e->referenced || moving ? e->last_floor : -1;

    /* Row 0: [floor] motion+target, door, speed bars. */
    char motion = ' ', target = ' ';
    if (e->state == EL_UP) motion = (char)GLYPH_UP;
    if (e->state == EL_DOWN || e->state == EL_HOME) motion = (char)GLYPH_DOWN;
    if (moving || e->state == EL_CLOSING) target = floor_char(e->state == EL_HOME ? 0 : e->destination);
    if (e->state == EL_CLOSING) motion = e->destination > e->last_floor ? (char)GLYPH_UP : (char)GLYPH_DOWN;
    if (e->state == EL_IDLE) { motion = DISPLAY_ARROW_RIGHT; target = floor_char(e->selection); }
    char bars[4] = {'_', '_', '_', '\0'};
    for (int i = 0; i <= e->speed && i < 3; ++i) bars[i] = DISPLAY_BLOCK;
    snprintf(a, sizeof a, "[%c] %c%c   P%c V%s", floor_char(shown), motion, target,
             e->door_open ? (char)GLYPH_DOOR_OPEN : (char)GLYPH_DOOR_CLOSED, bars);

    /* Row 1: status in a few letters. */
    switch (e->state) {
    case EL_INIT:    snprintf(b, sizeof b, "REF: SEGURE 1s"); break;
    case EL_HOME:    snprintf(b, sizeof b, "REF    PWM %2u%%", e->motor.out.pwm / 10u); break;
    case EL_IDLE:    snprintf(b, sizeof b, "PRONTO %cAND %cVEL", (char)GLYPH_UPDOWN, (char)GLYPH_LEFTRIGHT); break;
    case EL_CLOSING: snprintf(b, sizeof b, "FECHANDO PORTA"); break;
    case EL_UP:
    case EL_DOWN:    snprintf(b, sizeof b, "%s PWM %2u%%", e->current_floor < 0 ? "ENTRE " : "ANDAR ",
                              e->motor.out.pwm / 10u); break;
    case EL_ARRIVAL: snprintf(b, sizeof b, "CHEGOU"); break;
    default:         snprintf(b, sizeof b, " "); break;
    }
    if (e->notice == NOTICE_BUSY) snprintf(b, sizeof b, "OCUPADO");
    if (e->notice == NOTICE_SAME_FLOOR) snprintf(b, sizeof b, "JA ESTA AQUI");
    if (e->notice == NOTICE_NEED_HOME) snprintf(b, sizeof b, "SEM REF:SEGURE1s");
    if (e->state == EL_IDLE && e->adjusting) {
        /* "AJUSTE V##_  25%" and the controls. */
        snprintf(a, sizeof a, "AJUSTE V%s  %2u%%", bars, e->level_pwm[e->speed < 0 ? 0 : e->speed > 2 ? 2 : e->speed] / 10u);
        snprintf(b, sizeof b, "%cPWM %cNIV CLQ=OK", (char)GLYPH_UPDOWN, (char)GLYPH_LEFTRIGHT);
    }
    if (e->state == EL_FAULT) {
        snprintf(a, sizeof a, "!%s %s", display_fault_code(e->fault), fault_text(e->fault));
        snprintf(b, sizeof b, "SEGURE 1s=RESET");
    }
    line(lines[0], a); line(lines[1], b);
}
