# nes-tdd-demo

Minimal NES C project built with llvm-mos (NROM) and Mesen2 headless Lua tests.

## Build and Test

```bash
make podman
make test
```

## Expected RED Output

```
FAIL: nametable row 14 col 12 expected "HELLO" got "\x00\x00\x00\x00\x00"
1 checks, 1 failed
1 FAILED
RED: tests/hello.lua has failing checks
```
