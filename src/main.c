#include <neslib.h>
#include <nesdoug.h>

static const unsigned char palette[16] = {
    0x0f, 0x00, 0x10, 0x30,
    0x0f, 0x01, 0x11, 0x31,
    0x0f, 0x06, 0x16, 0x26,
    0x0f, 0x09, 0x19, 0x29
};

int main(void) {
    pal_bg(palette);
    ppu_off();
    vram_adr(NTADR_A(12, 14));
    vram_write("HELLO", 5);
    ppu_on_all();

    while (1) {
        ppu_wait_nmi();
    }

    return 0;
}
