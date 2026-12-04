local T = dofile((os.getenv("ROOT") or ".") .. "/tests/lib.lua")

-- the nametable holds tile numbers; the pattern table holds the pixels.
-- tile index == ASCII code, 16 bytes per tile at PPU $0000
T.run(function()
  T.wait(2)
  for ch in ("HELO"):gmatch(".") do
    local lit = 0
    for i = 0, 15 do
      if emu.read(ch:byte() * 16 + i, T.PPU) ~= 0 then lit = lit + 1 end
    end
    T.check(lit > 0, string.format('FAIL: pattern tile "%s" (%d) expected lit pixels, got %d non-zero bytes', ch, ch:byte(), lit))
  end
end, 30)
