##########################################################################
# CHIPO DJANGO 3 MAKEFILE
# Run with bin\snmake.exe via make.bat (Windows, cmd.exe).
##########################################################################

RM_RF:=-cmd /c rd /s /q
MKDIR_P:=-cmd /c mkdir
COPY:=copy
VASM?=bin\vasmarm_std_win32.exe
VLINK?=bin\vlink.exe
LZ4?=bin\lz4.exe
PYTHON3?=python.exe
DOS2UNIX?=bin\dos2unix.exe

PNG2ARC=./bin/png2arc.py
PNG2ARC_FONT=./bin/png2arc_font.py
PNG2ARC_SPRITE=./bin/png2arc_sprite.py
PNG2ARC_DEPS:=./bin/png2arc.py ./bin/arc.py ./bin/png2arc_font.py ./bin/png2arc_sprite.py
PNG2SCANPAL=./bin/png2scanpal.py
PAL_CONV=./bin/pal_conv.py
DJ3_GEN=./bin/dj3_gen.py
MAKE_SPARK=./bin/make_spark.py

FOLDER=!dj3
ARCHIVE=build/bs-django03,ddc
HOSTFS?=..\arculator\hostfs\Builds

##########################################################################
# RELEASE BUILD (default)
# !dj3 with the LZ4-compressed !RunImage, plus a Spark archive of it.
##########################################################################

.PHONY:release
release: compressed
	$(PYTHON3) $(MAKE_SPARK) $(FOLDER) -o $(ARCHIVE)

.PHONY:compressed
compressed: build ./build/!run.txt ./build/icon.bin ./build/loader.bin
	$(RM_RF) $(FOLDER)
	$(MKDIR_P) $(FOLDER)
	$(COPY) .\build\!run.txt "$(FOLDER)\!Run,feb"
	$(COPY) .\build\icon.bin "$(FOLDER)\!Sprites,ff9"
	$(COPY) ".\data\riscos\RasterM40,ffa" "$(FOLDER)"
	$(COPY) ".\data\riscos\QTM149rm24,ffa" "$(FOLDER)"
	$(COPY) ".\data\riscos\MemAlloc,ffa" "$(FOLDER)"
	$(COPY) .\build\loader.bin "$(FOLDER)\!RunImage,ff8"

##########################################################################
# DEVELOPMENT BUILDS
# Uncompressed !RunImage (quicker to iterate), optionally with _DEBUG=1.
##########################################################################

.PHONY:uncompressed
uncompressed: build ./build/!run.txt ./build/icon.bin ./build/archie-verse.bin
	$(RM_RF) $(FOLDER)
	$(MKDIR_P) $(FOLDER)
	$(COPY) .\build\!run.txt "$(FOLDER)\!Run,feb"
	$(COPY) .\build\icon.bin "$(FOLDER)\!Sprites,ff9"
	$(COPY) ".\data\riscos\RasterM40,ffa" "$(FOLDER)"
	$(COPY) ".\data\riscos\QTM149rm24,ffa" "$(FOLDER)"
	$(COPY) ".\data\riscos\MemAlloc,ffa" "$(FOLDER)"
	$(COPY) .\build\archie-verse.bin "$(FOLDER)\!RunImage,ff8"

.PHONY:debug
debug: VASM_FLAGS=-D_DEBUG=1
debug: uncompressed

# Copy the built folder to an Arculator hostfs (override HOSTFS=... as needed).
.PHONY:deploy
deploy:
	$(RM_RF) "$(HOSTFS)\$(FOLDER)"
	$(MKDIR_P) "$(HOSTFS)\$(FOLDER)"
	$(COPY) "$(FOLDER)\*.*" "$(HOSTFS)\$(FOLDER)\*.*"

build:
	$(MKDIR_P) "./build"

.PHONY:clean
clean:
	$(RM_RF) "build"
	$(RM_RF) "$(FOLDER)"

##########################################################################
# CODE
##########################################################################

./build/loader.bin: build ./src/loader.asm ./build/archie-verse.lz4
	$(VASM) -L build\loader.txt -m250 -Fbin -opt-adr -D_USE_SHRINKLER=0 -o $@ ./src/loader.asm

./build/archie-verse.lz4: ./build/archie-verse.bin
	$(LZ4) --best -f $< $@

./build/archie-verse.bin: build ./build/archie-verse.o link_script.txt
	$(VLINK) -T link_script.txt -b rawbin1 -o $@ build/archie-verse.o -Mbuild/linker.txt

.PHONY:./build/archie-verse.o	# always build as source dependencies aren't tracked.
./build/archie-verse.o: build archie-verse.asm ./build/assets.txt ./build/dj3_gen.stamp
	$(VASM) -L build/compile.txt -m250 -Fvobj -opt-adr $(VASM_FLAGS) -o build/archie-verse.o archie-verse.asm

##########################################################################
# MUSIC
# Song list, menu strings, volumes, durations etc. from songs.csv.
##########################################################################

SONGS_CSV := ./data/music/dj3/songs.csv

./build/dj3_gen.stamp: $(SONGS_CSV) $(wildcard ./data/music/dj3/*.mod) $(DJ3_GEN) | build
	$(PYTHON3) $(DJ3_GEN)
	echo done > $@

##########################################################################
# GRAPHICS
##########################################################################

./build/assets.txt: build ./build/cdlogo.bin ./build/cdlogo_vidc.bin \
	./build/startlogo.bin ./build/big-font.bin ./build/small-font.bin
	echo done > $@

./build/startlogo.bin: ./data/gfx/startlogo_1bit.png $(PNG2ARC_DEPS)
	$(PYTHON3) $(PNG2ARC) -o $@ $< 0

# png2scanpal generates cdlogo.bin, cdlogo.bin.pal and cdlogo_scanpal.png together.
./build/cdlogo.bin: ./data/gfx/cdlogo.png $(PNG2SCANPAL)
	$(PYTHON3) $(PNG2SCANPAL) $< ./build/cdlogo_scanpal.png ./build/cdlogo.bin.pal \
		--bin $@

# Delta-compressed VIDC palette stream for the logo.
./build/cdlogo_vidc.bin: ./build/cdlogo.bin $(PAL_CONV)
	$(PYTHON3) $(PAL_CONV) ./build/cdlogo.bin.pal $@

./build/big-font.bin: ./data/font/font-big-finalFINAL.png $(PNG2ARC_DEPS)
	$(PYTHON3) $(PNG2ARC_FONT) -o $@ --glyph-dim 16 16 $< 9

./build/small-font.bin: ./data/font/font8x5.png $(PNG2ARC_DEPS)
	$(PYTHON3) $(PNG2ARC_FONT) -o $@ --loud --mono-pal 15 --glyph-dim 8 5 $< 9

##########################################################################
# RISC OS APP FILES
##########################################################################

./build/icon.bin: ./data/gfx/cdlogo16.png $(PNG2ARC_DEPS)
	$(PYTHON3) $(PNG2ARC_SPRITE) --name !dj3 -o $@ $< 9

./build/!run.txt: ./data/text/!run.txt
	$(DOS2UNIX) -n $< $@
