# nes-tdd-demo

Companion code for the blog series *Test-driven NES development*: an NES game in C (llvm-mos, neslib/nesdoug), written test-first with Lua tests running headless in Mesen2.

This branch is only an index. Each chapter is a branch, and each branch builds on the previous one: check one out to see the code at that point of the series.

| Chapter | Branch | Post | Topic |
|---|---|---|---|
| Part 1 | [`part-1`](https://github.com/ilmanzo/nes-tdd-demo/tree/part-1) | [(1): red](https://ilmanzo.github.io/post/test-driven-nes-development-part-1/) | Project setup, test harness, first RED test (`hello.lua`) |
| Part 2 | [`part-2`](https://github.com/ilmanzo/nes-tdd-demo/tree/part-2) | [(2): green, then red again](https://ilmanzo.github.io/post/test-driven-nes-development-part-2/) | Minimal write, font in CHR-ROM (`font.lua`), second position RED (`hello_again.lua`) |
| Part 3 | [`part-3`](https://github.com/ilmanzo/nes-tdd-demo/tree/part-3) | [(3): the sprite appears](https://ilmanzo.github.io/post/test-driven-nes-development-part-3/) | Generalised greeting, harness refactor (`T.check_text`), sprite RED (`sprite.lua`) |
| Part 4 | [`part-4`](https://github.com/ilmanzo/nes-tdd-demo/tree/part-4) | [(4): the d-pad moves it](https://ilmanzo.github.io/post/test-driven-nes-development-part-4/) | Sprite in OAM, d-pad input (`movement.lua`), player module refactor (`player.c/h`, `T.oam`) |

To check out the complete project at the end of the series:

```bash
git clone -b part-4 https://github.com/ilmanzo/nes-tdd-demo
```
