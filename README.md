# Chipo Django 3 (Acorn Archimedes)

Source code for the Acorn Archimedes version of **Chipo Django 3**, a chiptune musicdisk by Bitshifters & Rabenauge. It was released in the Wild Compo at [Revision 2026](https://2026.revision-party.net/), Easter 2026, alongside the Amiga and Atari versions.

- Prod page: https://bitshifters.github.io/posts/prods/bs-chipo-django3.html
- Pouet: https://www.pouet.net/prod.php?which=106004
- Video: https://www.youtube.com/watch?v=RaLQ68ro3q0

This repository is a snapshot of the source for the final released build. It is cut down from the [archie-verse](https://github.com/kieranhj/archie-verse) demo framework to only the code, data and tools this production uses.

## Credits

Kieran^Bitshifters, Phoenix^Quantum, Bodo^Rab, Insane^Rab.

Powered by the [QTMTracker](http://www.pi-star.co.uk/qtm/) MOD player and [RasterMan](http://www.pi-star.co.uk/rasterman/) by Phoenix^Quantum.

Music:

| Artist | Title |
|---|---|
| adkd | flight gone |
| 505 | 23 wavering kb |
| andy | chips asmussen |
| chavez | me doing me |
| crome | take me back |
| curt cool | bang for the beep |
| filippp | darkside |
| herr irrtum | die nmi miamichip gang |
| nomistake | wattwurmshredde |
| novel | showtime |
| okeanos | echoes of the past |
| rhino | slipping away |
| slaxx | chipfly |
| slik | body chip |
| teis | vproject7 |
| vincenzo | rettungsgasse |
| wotw | my life in melody |

## Running

You need an Archimedes with RISC OS 2 or 3.1 and at least 2 MB of RAM. The musicdisk refuses to run on a RiscPC or later. Under emulation use [Arculator](http://b-em.bbcmicro.com/arculator/) v2.1 or later: emulate an A3010 and set the sound output filter to "more reduced".

## Building

Builds on Windows, from cmd or Windows Terminal (not Git Bash).

You need Python 3 on the PATH as `python.exe`, with the `pypng`, `Pillow` and `numpy` packages:

```
pip install pypng Pillow numpy
```

The assembler (vasm), linker (vlink), LZ4, make (`snmake.exe`) and dos2unix are in `bin/`.

| Command | Builds |
|---|---|
| `make` or `make.bat` | Release build: the `!dj3` app folder with the LZ4-compressed `!RunImage`, plus the Spark archive `build\bs-django03,ddc`. |
| `make.bat uncompressed` | `!dj3` with an uncompressed `!RunImage`. |
| `make.bat debug` | Uncompressed, assembled with `_DEBUG=1`. |
| `make.bat deploy` | Copies `!dj3` to `..\arculator\hostfs\Builds`. Use `make.bat deploy HOSTFS=path` to copy somewhere else. |
| `make.bat clean` | Removes `build` and `!dj3`. |

The release build reproduces the released `!dj3` byte for byte. SHA-256 of the released files:

```
c184a7d4c63f40e144b1897298057a543b0b3e35cf79d7e8e99c78c696c31c35  !Run,feb
8d67fc39c41ba1aeec2ab40e3387b155140d8c924c33a8acfa9b92e156795171  !RunImage,ff8
b00b5029e44634c62398225058bcef1acb9ecbc9af6b0c95ed7e0e689e7dd436  !Sprites,ff9
e799448b746e544bfa6c4ca720e4e88d61a897c99da0d18a411ba795647a9c8a  MemAlloc,ffa
a91c08825eb99bfb96a8b4a93a3cb2ccd3fee7ff8a2533d710ef4d2fabf63bd7  QTM149rm24,ffa
0956776349b6db5b03adb6f802e3a321c0169185cf4623dd858e9d4fad1f70ae  RasterM40,ffa
```

The Spark archive itself won't match the released one byte for byte, because it stores file timestamps.

## Release history

The prod page download was updated twice after the party. This snapshot is the final version.

| Version | Date | Changes |
|---|---|---|
| Party release | 2026-04-05 | Released at Revision 2026. |
| Fix 1 | 2026-04-07 | Corrected the artist credit for "die nmi miamichip gang". |
| Fix 2 | 2026-04-23 | Corrected the artist credit for "rettungsgasse". |

## Layout

| Path | Contents |
|---|---|
| `archie-verse.asm` | Entry point: WIMP slot, system init, main loop. |
| `src/app.asm`, `src/fx/` | The musicdisk: song menu, VU bars, logo glitch, scroller, font plotting. |
| `src/rasters.asm` | RasterMan raster table setup. |
| `src/data/dj3/scrolltxt.i` | Scrolltext. |
| `src/sys/` | Audio (QTM), video and vsync handling. |
| `src/loader.asm` | Small loader that LZ4-decompresses the main binary. |
| `lib/` | The parts of the archie-verse framework library that this production uses. |
| `data/music/dj3/` | The MODs, and `songs.csv`, which lists the songs in menu order with their credits, volume and pause. `bin/dj3_gen.py` generates the song tables from it. |
| `data/gfx/`, `data/font/` | Logo, start screen, icon and fonts (PNG). The `bin/png2arc*.py` scripts convert them. |
| `data/riscos/` | RasterMan v0.40, QTMTracker 1.49 (RasterMan build) and MemAlloc modules. |

## License

The code is MIT licensed (see `LICENSE`). The music, graphics and the RasterMan, QTM and MemAlloc modules belong to their authors.
