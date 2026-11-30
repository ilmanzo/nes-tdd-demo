# Glossary

**check**: One assertion in a test (`T.check`). It passes or fails.

**test**: One Lua file in `tests/`. It runs one scenario against the ROM and holds one or more checks.

**suite**: All tests, run by `make test`.

**red**: The suite fails because at least one check failed. The output names the failed check.

**green**: The suite passes: every check of every test passed.

**broken**: The suite did not run to a verdict: build failure, runner error, timeout or a test that ran no check. Broken is not red.

**frame**: One video frame, 1/60 s. Tests advance time in frames.

**nametable**: The 32x30 grid of tile numbers that tells the video chip which tile to draw where. Tests read text from it.

**OAM**: The sprite memory: 64 entries of position, tile and attributes.
