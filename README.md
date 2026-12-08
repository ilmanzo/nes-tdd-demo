# nes-tdd-demo

Companion code for the blog post [Test-driven NES development (4): the d-pad moves it](https://ilmanzo.github.io/post/test-driven-nes-development-part-4/).

Minimal NES C project built with llvm-mos (NROM) and Mesen2 headless Lua tests.

## Build and Test

```bash
make podman
make test
```

## Expected Test Output (part 4)

```
== tests/hello.lua
PASS: nametable row 14 col 12 expected "HELLO" got "HELLO"
1 checks, 0 failed
ALL PASSED
== tests/font.lua
PASS: pattern tile "H" (72) expected lit pixels, got 14 non-zero bytes
PASS: pattern tile "E" (69) expected lit pixels, got 14 non-zero bytes
PASS: pattern tile "L" (76) expected lit pixels, got 14 non-zero bytes
PASS: pattern tile "O" (79) expected lit pixels, got 14 non-zero bytes
4 checks, 0 failed
ALL PASSED
== tests/hello_again.lua
PASS: nametable row 6 col 4 expected "HELLO" got "HELLO"
1 checks, 0 failed
ALL PASSED
== tests/sprite.lua
PASS: sprite expected tile 64 at x=120 y=112, OAM entry 0 is y=112 tile=64 x=120
1 checks, 0 failed
ALL PASSED
== tests/movement.lua
PASS: initial sprite x expected 120 got 120
PASS: sprite x expected 130 after moving right, got 130 (was 120)
PASS: sprite x expected 125 after moving left, got 125 (was 130)
3 checks, 0 failed
ALL PASSED
```

## Font

`assets/Alpha.chr` is the ASCII font from [nesdoug](https://github.com/nesdoug/01_Hello) by Doug Fraker (MIT, see `assets/LICENSE-nesdoug.txt`). It is a ready-made 8 KB CHR file where tile index == ASCII code. `src/chr.s` includes it into the `.chr_rom` section.
