; ============================================================================
; Library code routines.
; ============================================================================

.include "lib/maths.h.asm"

.macro LIB_PROGRESS
.if LibConfig_ShowInitProgress
swi OS_WriteI+'_'               ; TODO: Define progress to app_config.h
.endif
.endm

; ============================================================================

lib_code_gen_base_p:
    .long lib_code_gen_base_no_adr

; ============================================================================

lib_init:
    str lr, [sp, #-4]!

    ; No library tables or generated code are needed by this production.

    ldr r12, lib_code_gen_base_p

    ; R12 returns top of RAM.
    ldr pc, [sp], #4

; ============================================================================
