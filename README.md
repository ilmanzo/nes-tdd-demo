# nes-tdd-demo

Companion code for the blog post [Test-driven NES development (2): green, then red again](https://ilmanzo.github.io/post/test-driven-nes-development-part-2/).

Minimal NES C project built with llvm-mos (NROM) and Mesen2 headless Lua tests.

## Build and Test

```bash
make podman
make test
```

## Expected RED Output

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
FAIL: nametable row 6 col 4 expected "HELLO" got "\x00\x00\x00\x00\x00"
1 checks, 1 failed
1 FAILED
RED: tests/hello_again.lua has failing checks
```

## Font

`assets/Alpha.chr` is the ASCII font from [nesdoug](https://github.com/nesdoug/01_Hello) by Doug Fraker (MIT, see `assets/LICENSE-nesdoug.txt`). It is a ready-made 8 KB CHR file where tile index == ASCII code. `src/chr.s` includes it into the `.chr_rom` section.
