local T = dofile((os.getenv("ROOT") or ".") .. "/tests/lib.lua")

local START_X = 120

T.run(function()
  T.wait(10)
  local x_before = emu.read(3, T.OAM)
  T.check(x_before == START_X, string.format("initial sprite x expected %d got %d", START_X, x_before))

  -- Move right 10 frames
  T.press({right = true}, 10)
  T.wait(1)

  local x_right = emu.read(3, T.OAM)
  T.check(x_right == START_X + 10, string.format("FAIL: sprite x expected %d after moving right, got %d (was %d)", START_X + 10, x_right, x_before))

  -- Move left 5 frames (wait for release first)
  T.wait(2)
  T.press({left = true}, 5)
  T.wait(1)

  local x_left = emu.read(3, T.OAM)
  T.check(x_left == START_X + 5, string.format("FAIL: sprite x expected %d after moving left, got %d (was %d)", START_X + 5, x_left, x_right))

  T.shot("movement")
end, 60)
