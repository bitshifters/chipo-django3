; ============================================================================
; App audio module.
; Ideally don't want this file hackable.
; Rename to main_audio or something?
; ============================================================================


; ============================================================================
; App audio code.
; ============================================================================


music_sample_speed:
    .long 0

; R12=top of RAM used.
audio_init:

    mov r0, #AudioConfig_SampleSpeed_Default
    str r0, music_sample_speed      ; to query on real hw because I paranoid.

	; Setup QTM for our needs.
	QTMSWI QTM_SetSampleSpeed

    .if 0
    mov r0, #AudioConfig_VuBars_Effect
    mov r1, #AudioConfig_VuBars_Gravity
    QTMSWI QTM_VUBarControl

    mov r0, #1
    mov r1, #AudioConfig_StereoPos_Ch1
    QTMSWI QTM_Stereo

    mov r0, #2
    mov r1, #AudioConfig_StereoPos_Ch2
    QTMSWI QTM_Stereo

    mov r0, #3
    mov r1, #AudioConfig_StereoPos_Ch3
    QTMSWI QTM_Stereo

    mov r0, #4
    mov r1, #AudioConfig_StereoPos_Ch4
    QTMSWI QTM_Stereo
    .endif

    ; NOTE: Music looping flag is ignored if using the RasterMan version of QTM.
    ; From Steve: The stop code has to call a bunch of SWIs, and it cannot do that
    ;             from the RasterMan driven IRQ (or it would hang RasterMan), so it
    ;             skips the stop code and allows the track to loop.
    ;             Solution (as long as you *know* that RM will *not* be running at
    ;             the point the track ends)... Add a QTM MusicInterrupt and when you
    ;             receive the Song ended (0) then switch to SVC mode and issue QTM_Pause,
    ;             to stop the track.
    mov r0, #0b0010
    .if SeqConfig_EnableLoop
    mov r1, #0b0000
    .else
    mov r1, #0b0010
    .endif
    QTMSWI QTM_MusicOptions

	; Load the music.

    mov pc, lr

.if _DYNAMIC_RELOAD
audio_reload:
    mov pc, lr
.endif

; NB. This may be entered in Supervisor mode if an error is raised.
audio_exit:
    str lr, [sp, #-4]!

	; Disable music
	mov r0, #0
	QTMSWI QTM_Clear

    ldr pc, [sp], #4

; ============================================================================
; ArchieKlang generated code.
; ============================================================================


; ============================================================================
