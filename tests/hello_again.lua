local T = dofile((os.getenv("ROOT") or ".") .. "/tests/lib.lua")

T.run(function()
  T.wait(10)
  T.check_text(4, 6, "HELLO")
  T.shot("hello_again")
end, 60)
