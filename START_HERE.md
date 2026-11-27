# chipo-django3: start here

Chipo Django 3, a chiptune musicdisk for the Acorn Archimedes (ARM2/ARM250, 2 MB) by Bitshifters & Rabenauge, released at Revision 2026 in the Wild Compo. This repo is the clean release record: a single-commit snapshot cut down from archie-verse to only what the musicdisk uses. It rebuilds the released `!dj3` byte for byte.

| | |
|---|---|
| GitHub | https://github.com/bitshifters/chipo-django3 (public) |
| Origin | Cut from `D:\archie\mine\archie-verse` branch wip/chipo-django3 at d9f27fa (2026-04-23, the final release) on 2026-11-27. Full development history stays in archie-verse. |
| Local path | D:\bitshifters\chipo-django3 |
| Branch | main (only branch) |
| Prod page | https://bitshifters.github.io/posts/prods/bs-chipo-django3.html (download `bs-django03,ddc`; its `source:` link points here since bitshifters.github.io a8bc7f2) |

## What's in here

- `archie-verse.asm`: entry point; `src\app.asm` and `src\fx\` (dj-menu, dj-scroller, dj-font, vu-bars, logo-glitch): the musicdisk; `src\sys\`: audio, video, vsync; `src\loader.asm`: LZ4 loader.
- `lib\`: the 17 archie-verse library files the build actually opens (from vasm `-depend=list`). Dead `.if` branches for features this prod doesn't use (sync, events, ArchieKlang, embedded QTM, optional lib modules) were removed.
- `data\music\dj3\`: the 17 MODs plus `raven.mod` (splash tune); `songs.csv` lists the songs in menu order with their credits, volumes and pauses. `bin\dj3_gen.py` turns it into the song tables.
- `data\gfx`, `data\font`, `data\riscos` (RasterM40, QTM149rm24, MemAlloc), `data\text\!run.txt`.
- `bin\`: vasm, vlink, lz4, snmake, dos2unix, and the Python 3 converters.

## Build and run

- `make` (or `make.bat`): release build: `!dj3` with the LZ4-compressed `!RunImage`, plus `build\bs-django03,ddc` (Spark archive via `bin\make_spark.py`). Verified 2026-11-27, from a fresh clone, as byte-identical to the live download; SHA-256s are in README.md.
- `make uncompressed`, `make debug` (`_DEBUG=1`), `make deploy` (to `..\arculator\hostfs\Builds`; override with `make.bat deploy HOSTFS=...`), `make clean`.
- Needs `python.exe` (Python 3) with pypng, Pillow and numpy. Use cmd / Windows Terminal, not Git Bash.
- Run `!dj3` in Arculator (`D:\bitshifters\arculator`), A3010 preset.

## Local changes

- None.

## Status and next steps

- Done: published 2026-11-27 as the release record. The `small-font.bin` rule's `$(PYTHON2)` bug, which stops a fresh archie-verse checkout from building, is fixed here only.
- Release history (repo commits in archie-verse): party 2026-04-05 = 3387994; fix 1 2026-04-07 = bbfa5a1 (credit typo); fix 2 2026-04-23 = d9f27fa (credit fix).

## See also

- README.md; `D:\archie\mine\archie-verse` (framework, full history); `D:\bitshifters\arc-django`, `D:\bitshifters\arc-django-2` (parts 1 and 2); `D:\bitshifters\push`.
