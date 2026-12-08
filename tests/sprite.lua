local T = dofile((os.getenv("ROOT") or ".") .. "/tests/lib.lua")

local PLAYER_TILE, PLAYER_X, PLAYER_Y = 64, 120, 112 -- tile 64 is "@" in the font

T.run(function()
  T.wait(10)
  local found = false
  for i = 0, 63 do
    local s = T.oam(i)
    if s.tile == PLAYER_TILE and s.x == PLAYER_X and s.y == PLAYER_Y then found = true end
  end
  local s0 = T.oam(0)
  T.check(found, string.format("FAIL: sprite expected tile %d at x=%d y=%d, OAM entry 0 is y=%d tile=%d x=%d",
    PLAYER_TILE, PLAYER_X, PLAYER_Y, s0.y, s0.tile, s0.x))
  T.shot("sprite")
end, 60)
