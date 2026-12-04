local T = dofile((os.getenv("ROOT") or ".") .. "/tests/lib.lua")

T.run(function()
  T.wait(10)
  T.check_text(12, 14, "HELLO")
  T.shot("hello")
end, 60)
