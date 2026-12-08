#ifndef EL_DISPLAY_H
#define EL_DISPLAY_H
#include "elevator.h"
/* Two 16-character rows for an HD44780 LCD 1602.
 * Row 0, fixed layout:  "[T] ^2   P# V##_"  floor, motion and target, door, speed.
 * Row 1: short status, hint or fault code. See docs/TELA_LCD.md.
 * Custom characters live in CGRAM 1..6; the LCD driver loads display_glyphs
 * at start-up. 0x7E (right arrow) and 0xFF (full block) come from the ROM. */
enum {
    GLYPH_UP = 1, GLYPH_DOWN, GLYPH_DOOR_CLOSED, GLYPH_DOOR_OPEN, GLYPH_UPDOWN, GLYPH_LEFTRIGHT,
    DISPLAY_GLYPHS = 7 /* CGRAM slots 0..6; slot 0 is unused (it would end a C string) */
};
#define DISPLAY_ARROW_RIGHT '\x7e'
#define DISPLAY_BLOCK '\xff'
extern const unsigned char display_glyphs[DISPLAY_GLYPHS][8];
/* Short fault code shown on the LCD, "E1".."E9", or "E?" for an unknown value. */
const char *display_fault_code(ElFault fault);
void display_format(const Elevator *e, uint32_t now, char lines[2][17]);
#endif
