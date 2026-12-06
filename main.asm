; Super Mario (NASM, 16-bit real mode .COM, VGA mode 13h) - for DOSBox
cpu 386
bits 16
org 100h

jmp start

%include "src/constants.inc"
%include "src/data.inc"

%include "src/module01_setup.inc"
%include "src/module02_video.inc"
%include "src/module03_map.inc"
%include "src/module04_sprites.inc"
%include "src/module05_framebuffer.inc"
%include "src/module06_camera.inc"
%include "src/module07_keyboard.inc"
%include "src/module08_timer.inc"
%include "src/module09_physics.inc"
%include "src/module10_collision.inc"
%include "src/module11_enemies.inc"
%include "src/module12_objects.inc"
%include "src/module13_hud.inc"
%include "src/module14_states.inc"
%include "src/module15_restart_exit.inc"

start:
    cld
    call InitializeGame

.main_loop:
.wait_tick:
    mov ax,[game_ticks]
    cmp ax,[last_tick]
    jne .have_tick
    hlt                         ; sleep until the next interrupt
    jmp .wait_tick
.have_tick:
    sub ax,[last_tick]          ; how many ticks are pending?
    cmp ax,6
    jbe .ok
    mov ax,[game_ticks]         ; too far behind: resynchronise
    dec ax
    mov [last_tick],ax
.ok:
    inc word [last_tick]
    call UpdateGameState        ; one 1/60 s logic step
    call CopyKeysToPrev
    cmp byte [quit_flag],0
    jne .quit
    mov ax,[game_ticks]
    cmp ax,[last_tick]
    jne .main_loop              ; still behind: skip drawing this time
    call RenderFrame
    jmp .main_loop

.quit:
    call CleanExit
    mov ax,4C00h
    int 21h
