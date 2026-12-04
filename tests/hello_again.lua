local T = dofile((os.getenv("ROOT") or ".") .. "/tests/lib.lua")

local function printable(s)
  return (s:gsub("[^ -~]", function(c)
    return string.format("\\x%02x", c:byte())
  end))
end

T.run(function()
  T.wait(10)
  local COL, ROW = 4, 6
  local got = T.nt_text(COL, ROW, 5)
  local msg = string.format('FAIL: nametable row %d col %d expected "HELLO" got "%s"', ROW, COL, printable(got))
  T.check(got == "HELLO", msg)
  T.shot("hello_again")
end, 60)
