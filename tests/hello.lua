local T = dofile((os.getenv("ROOT") or ".") .. "/tests/lib.lua")

local function printable(s)
  return (s:gsub("[%z\1-\31\127-\255]", function(c)
    return string.format("\\x%02x", c:byte())
  end))
end

T.run(function()
  T.wait(10)
  local COL, ROW = 12, 14
  local got = T.nt_text(COL, ROW, 5)
  local msg = string.format('FAIL: nametable row %d col %d expected "HELLO" got "%s"', ROW, COL, printable(got))
  T.check(got == "HELLO", msg)
  T.shot("hello")
end, 60)
