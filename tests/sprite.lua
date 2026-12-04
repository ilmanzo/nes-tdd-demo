local T = dofile((os.getenv("ROOT") or ".") .. "/tests/lib.lua")

local PLAYER_TILE, PLAYER_X, PLAYER_Y = 64, 120, 112 -- tile 64 is "@" in the font

-- OAM: 64 sprites x 4 bytes: y, tile, attributes, x
T.run(function()
  T.wait(10)
  local found = false
  for i = 0, 63 do
    local y, tile, x = emu.read(i * 4, T.OAM), emu.read(i * 4 + 1, T.OAM), emu.read(i * 4 + 3, T.OAM)
    if tile == PLAYER_TILE and x == PLAYER_X and y == PLAYER_Y then found = true end
  end
  T.check(found, string.format("FAIL: sprite expected tile %d at x=%d y=%d, OAM entry 0 is y=%d tile=%d x=%d",
    PLAYER_TILE, PLAYER_X, PLAYER_Y, emu.read(0, T.OAM), emu.read(1, T.OAM), emu.read(3, T.OAM)))
  T.shot("sprite")
end, 60)
