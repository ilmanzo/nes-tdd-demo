#include <neslib.h>
#include <nesdoug.h>
#include "player.h"

static const unsigned char palette[16] = {
    0x0f, 0x00, 0x10, 0x30,
    0x0f, 0x01, 0x11, 0x31,
    0x0f, 0x06, 0x16, 0x26,
    0x0f, 0x09, 0x19, 0x29
};

static void greet(unsigned char col, unsigned char row) {
    vram_adr(NTADR_A(col, row));
    vram_write("HELLO", 5);
}

static unsigned char pad;

int main(void) {
    pal_bg(palette);
    pal_spr(palette);
    ppu_off();
    greet(12, 14);
    greet(4, 6);
    player_init();
    ppu_on_all();

    while (1) {
        ppu_wait_nmi();
        pad = pad_poll(0);
        player_update(pad);
        oam_clear();
        player_draw();
    }

    return 0;
}
