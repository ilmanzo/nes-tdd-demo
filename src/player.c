#include "player.h"
#include <neslib.h>

#define PLAYER_TILE 64
#define PLAYER_ATTR 2 // Subpalette 2: coral red ($26), distinct from white text

static unsigned char player_x;
static unsigned char player_y;

void player_init(void) {
    player_x = 120;
    player_y = 112;
}

void player_update(unsigned char pad) {
    if (pad & PAD_RIGHT) {
        player_x++;
    }
    if (pad & PAD_LEFT) {
        player_x--;
    }
}

void player_draw(void) {
    oam_spr(player_x, player_y, PLAYER_TILE, PLAYER_ATTR);
}
