# nes-tdd-demo

Companion code for the blog post [Test-driven NES development (3): the sprite appears](https://ilmanzo.github.io/post/test-driven-nes-development-part-3/).

Minimal NES C project built with llvm-mos (NROM) and Mesen2 headless Lua tests.

## Build and Test

```bash
make podman
make test
```

## Expected RED Output (part 3)

```
== tests/hello.lua
PASS: nametable row 14 col 12 expected "HELLO" got "HELLO"
1 checks, 0 failed
ALL PASSED
== tests/font.lua
PASS: pattern tile "H" (72) expected lit pixels, got 14 non-zero bytes
...
4 checks, 0 failed
ALL PASSED
== tests/hello_again.lua
PASS: nametable row 6 col 4 expected "HELLO" got "HELLO"
1 checks, 0 failed
ALL PASSED
== tests/sprite.lua
FAIL: sprite expected tile 64 at x=120 y=112, OAM entry 0 is y=0 tile=0 x=0
1 checks, 1 failed
1 FAILED
RED: tests/sprite.lua has failing checks
```

## Font

`assets/Alpha.chr` is the ASCII font from [nesdoug](https://github.com/nesdoug/01_Hello) by Doug Fraker (MIT, see `assets/LICENSE-nesdoug.txt`). It is a ready-made 8 KB CHR file where tile index == ASCII code. `src/chr.s` includes it into the `.chr_rom` section.
