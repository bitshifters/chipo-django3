; ============================================================================
; DATA Segment.
; Hack as necessary per prod.
; ============================================================================

.p2align 6
.data

; ===========================================================================

.p2align 2
dj_logo_no_adr:
.incbin "build/cdlogo.bin"

.if 0
.p2align 2
dj_logo_raster_pal_no_adr:
.incbin "build/cdlogo.bin.pal"
.endif

.p2align 2
dj_logo_vidc_pal_no_adr:
.incbin "build/cdlogo_vidc.bin"

.p2align 2
startlogo_no_adr:
.incbin "build/startlogo.bin"

; ============================================================================
; Dj Scroller

.p2align 2
dj_scroller_font_data_no_adr:
.incbin "build/big-font.bin"


.p2align 2
dj_scroller_text_string_no_adr:
; Add 20 blank chars so that scroller begins on RHS of the screen, as per Amiga.
.byte "                    "
.include "src/data/dj3/scrolltxt.i"
dj_scroller_text_string_end_no_adr:
.p2align 2

; ============================================================================
; Dj Menu

.p2align 2
dj_menu_font_data_no_adr:
.incbin "build/small-font.bin"

; ============================================================================
; Library data.
; ============================================================================

.include "lib/lib_data.asm"

; ============================================================================
; QTM Embedded.
; ============================================================================


; ============================================================================
; Sequence data (RODATA Segment - ironically).
; ============================================================================

.p2align 2
seq_main_program:
.include "src/data/sequence-data.asm"
; TODO: Reinstate dynamic load.

; ============================================================================
; Events data (TODO: Dynamic load).
; ============================================================================


; ============================================================================
; Dj3 Music

.include "build/dj3_incbins.asm"

.p2align 2
splash_mod_no_adr:
.incbin "data/music/dj3/raven.mod"

; ============================================================================
; BSS IMMEDIATELY FOLLOWS.
; ============================================================================
