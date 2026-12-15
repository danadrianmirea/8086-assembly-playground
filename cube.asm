; Windows x64 MASM, using the OpenGL 1.1 functions shipped with Windows.
includelib kernel32.lib
includelib user32.lib
includelib gdi32.lib
includelib opengl32.lib

GetModuleHandleA PROTO
ExitProcess PROTO
RegisterClassA PROTO
LoadCursorA PROTO
CreateWindowExA PROTO
ShowWindow PROTO
GetDC PROTO
ReleaseDC PROTO
GetClientRect PROTO
ValidateRect PROTO
GetMessageA PROTO
DispatchMessageA PROTO
DefWindowProcA PROTO
DestroyWindow PROTO
PostQuitMessage PROTO
ChoosePixelFormat PROTO
SetPixelFormat PROTO
SwapBuffers PROTO
wglCreateContext PROTO
wglMakeCurrent PROTO
wglDeleteContext PROTO
glViewport PROTO
glClear PROTO
glBegin PROTO
glColor3ub PROTO
includelib glu32.lib
gluPerspective PROTO
glMatrixMode PROTO
glLoadIdentity PROTO
glTranslatef PROTO
glRotatef PROTO
glEnable PROTO
glVertex3i PROTO
glEnd PROTO
SetTimer PROTO
GetTickCount64 PROTO

.const
className BYTE "MasMCube",0
titleText BYTE "Rotating Cube - OpenGL",0
ALIGN 8
fieldOfView REAL8 46.0
nearPlane REAL8 0.1
farPlane REAL8 50.0
distanceZ REAL4 -5.0
unitAxis REAL4 1.0
pitchRate REAL4 0.030       ; degrees per millisecond
yawRate REAL4 0.045
initialTilt REAL4 24.0

; PIXELFORMATDESCRIPTOR (40 bytes)
pixelFormat WORD 40, 1
    DWORD 25h
    BYTE 0, 24
    BYTE 15 DUP (0)
    BYTE 24                 ; depth buffer bits
    BYTE 14 DUP (0)

.data?
startTime QWORD ?
wc QWORD 9 DUP (?)             ; WNDCLASSA, 72 bytes on x64
msg QWORD 6 DUP (?)
client DWORD 4 DUP (?)
windowHandle QWORD ?
dc QWORD ?
context QWORD ?

.code
; Each face uses four corners, ordered counterclockwise from outside.
vertex MACRO vx, vy, vz
    mov ecx, vx
    mov edx, vy
    mov r8d, vz
    call glVertex3i
ENDM

colorRGB MACRO red, green, blue
    mov ecx, red
    mov edx, green
    mov r8d, blue
    call glColor3ub
ENDM

draw PROC
    sub rsp, 40
    mov rcx, windowHandle
    lea rdx, client
    call GetClientRect
    mov r8d, client[8]
    mov r9d, client[12]
    test r8d, r8d
    jz done
    test r9d, r9d
    jz done
    xor ecx, ecx
    xor edx, edx
    call glViewport

    ; Match the projection to the window. Keep the cube visible in portrait.
    mov ecx, 1701h             ; GL_PROJECTION
    call glMatrixMode
    call glLoadIdentity
    movsd xmm0, fieldOfView
    cvtsi2sd xmm1, client[8]
    cvtsi2sd xmm2, client[12]
    divsd xmm1, xmm2
    movsd xmm2, nearPlane
    movsd xmm3, farPlane
    call gluPerspective

    mov ecx, 1700h             ; GL_MODELVIEW
    call glMatrixMode
    call glLoadIdentity
    xorps xmm0, xmm0
    xorps xmm1, xmm1
    movss xmm2, distanceZ
    cvtsi2ss xmm3, client[12]
    cvtsi2ss xmm4, client[8]
    divss xmm3, xmm4
    maxss xmm3, unitAxis
    mulss xmm2, xmm3
    call glTranslatef

    ; Use elapsed time so speed stays independent of frame rate.
    call GetTickCount64
    sub rax, startTime
    xor edx, edx
    mov ecx, 24000             ; both rotations repeat every 24 seconds
    div rcx
    cvtsi2ss xmm0, edx
    movss DWORD PTR [rsp+32], xmm0
    mulss xmm0, pitchRate
    addss xmm0, initialTilt
    movss xmm1, unitAxis
    xorps xmm2, xmm2
    xorps xmm3, xmm3
    call glRotatef             ; X axis
    movss xmm0, DWORD PTR [rsp+32]
    mulss xmm0, yawRate
    addss xmm0, initialTilt
    xorps xmm1, xmm1
    movss xmm2, unitAxis
    xorps xmm3, xmm3
    call glRotatef             ; Y axis

    mov ecx, 4100h             ; clear color and depth
    call glClear
    mov ecx, 7                 ; GL_QUADS
    call glBegin
    colorRGB 255, 70, 90       ; front
    vertex -1,-1, 1
    vertex  1,-1, 1
    vertex  1, 1, 1
    vertex -1, 1, 1
    colorRGB 35, 205, 235      ; back
    vertex  1,-1,-1
    vertex -1,-1,-1
    vertex -1, 1,-1
    vertex  1, 1,-1
    colorRGB 65, 110, 255      ; left
    vertex -1,-1,-1
    vertex -1,-1, 1
    vertex -1, 1, 1
    vertex -1, 1,-1
    colorRGB 255, 145, 35      ; right
    vertex  1,-1, 1
    vertex  1,-1,-1
    vertex  1, 1,-1
    vertex  1, 1, 1
    colorRGB 50, 225, 145      ; top
    vertex -1, 1, 1
    vertex  1, 1, 1
    vertex  1, 1,-1
    vertex -1, 1,-1
    colorRGB 178, 85, 255      ; bottom
    vertex -1,-1,-1
    vertex  1,-1,-1
    vertex  1,-1, 1
    vertex -1,-1, 1
    call glEnd
    mov rcx, dc
    call SwapBuffers
done:
    add rsp, 40
    ret
draw ENDP

windowProc PROC
    cmp edx, 113h              ; WM_TIMER
    je paint
    cmp edx, 0Fh               ; WM_PAINT
    je paint
    cmp edx, 2                 ; WM_DESTROY
    je shutdown
    jmp DefWindowProcA
paint:
    sub rsp, 40
    call draw
    mov rcx, windowHandle
    xor edx, edx
    call ValidateRect
    jmp handled
shutdown:
    sub rsp, 40
    xor ecx, ecx
    xor edx, edx
    call wglMakeCurrent
    mov rcx, context
    call wglDeleteContext
    mov rcx, windowHandle
    mov rdx, dc
    call ReleaseDC
    xor ecx, ecx
    call PostQuitMessage
handled:
    xor eax, eax
    add rsp, 40
    ret
windowProc ENDP

main PROC
    sub rsp, 104               ; Room for CreateWindowExA's 12 arguments
    xor ecx, ecx
    call GetModuleHandleA
    mov wc[24], rax
    mov DWORD PTR wc, 23h      ; CS_OWNDC | CS_HREDRAW | CS_VREDRAW
    lea rax, windowProc
    mov wc[8], rax
    lea rax, className
    mov wc[64], rax
    xor ecx, ecx
    mov edx, 32512             ; IDC_ARROW
    call LoadCursorA
    mov wc[40], rax
    lea rcx, wc
    call RegisterClassA
    test ax, ax
    jz failed

    xor ecx, ecx
    lea rdx, className
    lea r8, titleText
    mov r9d, 02CF0000h         ; WS_OVERLAPPEDWINDOW | WS_CLIPCHILDREN
    mov DWORD PTR [rsp+32], 80000000h
    mov DWORD PTR [rsp+40], 0
    mov DWORD PTR [rsp+48], 800
    mov DWORD PTR [rsp+56], 600
    mov QWORD PTR [rsp+64], 0
    mov QWORD PTR [rsp+72], 0
    mov rax, wc[24]
    mov [rsp+80], rax
    mov QWORD PTR [rsp+88], 0
    call CreateWindowExA
    test rax, rax
    jz failed
    mov windowHandle, rax
    mov rcx, rax
    call GetDC
    mov dc, rax

    ; Select the framebuffer format before creating the rendering context.
    mov rcx, dc
    lea rdx, pixelFormat
    call ChoosePixelFormat
    test eax, eax
    jz failed
    mov edx, eax
    mov rcx, dc
    lea r8, pixelFormat
    call SetPixelFormat
    test eax, eax
    jz failed
    mov rcx, dc
    call wglCreateContext
    test rax, rax
    jz failed
    mov context, rax
    mov rdx, rax
    mov rcx, dc
    call wglMakeCurrent
    test eax, eax
    jz failed

    mov ecx, 0B71h             ; GL_DEPTH_TEST
    call glEnable
    call GetTickCount64
    mov startTime, rax
    mov rcx, windowHandle
    mov edx, 1
    mov r8d, 16                ; request a frame every 16 ms
    xor r9d, r9d
    call SetTimer
    test rax, rax
    jz failed

    mov rcx, windowHandle
    mov edx, 5                 ; SW_SHOW
    call ShowWindow
nextMessage:
    lea rcx, msg
    xor edx, edx
    xor r8d, r8d
    xor r9d, r9d
    call GetMessageA
    test eax, eax
    js failed
    jz finished
    lea rcx, msg
    call DispatchMessageA
    jmp nextMessage
failed:
    mov ecx, 1
    call ExitProcess
finished:
    xor ecx, ecx
    call ExitProcess
main ENDP
END
