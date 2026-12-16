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
className BYTE "FlyCamera",0
titleText BYTE "Fly camera | WASD | Space / C | Esc releases mouse | Click to resume",0
ALIGN 8
fieldOfView REAL8 65.0
nearPlane REAL8 0.1
farPlane REAL8 1000.0
unitAxis REAL4 1.0
speed REAL4 0.0035          ; world units per millisecond
sensitivity REAL4 0.12      ; degrees per raw mouse count
radians REAL4 0.017453293
pitchMin REAL4 -89.0
pitchMax REAL4 89.0
ALIGN 8
mouseDevice WORD 1, 2       ; generic desktop mouse, foreground only
    DWORD 0
    QWORD 0

.data
; Store the inverse camera translation and view angles in degrees.
; Start at (3,2,5), looking towards the origin.
viewX REAL4 -3.0
viewY REAL4 -2.0
viewZ REAL4 -5.0
yaw REAL4 -30.964
pitch REAL4 18.932
.data?
captured DWORD ?
clipBox DWORD 4 DUP (?)
packetSize DWORD ?
ALIGN 8
packet BYTE 48 DUP (?)      ; RAWINPUTHEADER + RAWMOUSE on x64
stepSize REAL4 ?
ahead REAL4 ?
sideways REAL4 ?
vertical REAL4 ?

.const
; PIXELFORMATDESCRIPTOR (40 bytes)
pixelFormat WORD 40, 1
    DWORD 25h
    BYTE 0, 24
    BYTE 13 DUP (0)         ; color channel and accumulation fields
    BYTE 24                 ; cDepthBits at offset 23
    BYTE 16 DUP (0)

.data?
lastTick QWORD ?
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

    ; Match the projection to the window.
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
    ; Inverse camera transform. The cube itself never moves.
    movss xmm0, pitch
    movss xmm1, unitAxis
    xorps xmm2, xmm2
    xorps xmm3, xmm3
    call glRotatef
    movss xmm0, yaw
    xorps xmm1, xmm1
    movss xmm2, unitAxis
    xorps xmm3, xmm3
    call glRotatef
    movss xmm0, viewX
    movss xmm1, viewY
    movss xmm2, viewZ
    call glTranslatef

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

RegisterRawInputDevices PROTO
GetRawInputData PROTO
GetAsyncKeyState PROTO
GetForegroundWindow PROTO
ClientToScreen PROTO
ClipCursor PROTO
ShowCursor PROTO

; Clip the pointer to one pixel. Raw input still reports physical motion.
lockMouse PROC
    sub rsp, 40
    call GetForegroundWindow
    cmp rax, windowHandle
    jne lockDone
    mov rcx, windowHandle
    lea rdx, clipBox
    call GetClientRect
    test eax, eax
    jz lockDone
    mov eax, clipBox[8]
    shr eax, 1
    jz lockDone
    mov clipBox, eax
    mov eax, clipBox[12]
    shr eax, 1
    jz lockDone
    mov clipBox[4], eax
    mov rcx, windowHandle
    lea rdx, clipBox
    call ClientToScreen
    test eax, eax
    jz lockDone
    mov eax, clipBox
    inc eax
    mov clipBox[8], eax
    mov eax, clipBox[4]
    inc eax
    mov clipBox[12], eax
    lea rcx, clipBox
    call ClipCursor
    test eax, eax
    jz lockDone
    cmp captured, 0
    jne lockDone
    mov captured, 1
    xor ecx, ecx
    call ShowCursor
    call GetTickCount64
    mov lastTick, rax
lockDone:
    add rsp, 40
    ret
lockMouse ENDP

unlockMouse PROC
    cmp captured, 0
    je unlocked
    sub rsp, 40
    mov captured, 0
    xor ecx, ecx
    call ClipCursor
    mov ecx, 1
    call ShowCursor
    add rsp, 40
unlocked:
    ret
unlockMouse ENDP

; Poll held keys each frame. Opposite directions cancel each other.
readAxis MACRO positiveKey, negativeKey, destination
    mov ecx, positiveKey
    call GetAsyncKeyState
    shr ax, 15
    mov WORD PTR [rsp+32], ax
    mov ecx, negativeKey
    call GetAsyncKeyState
    shr ax, 15
    sub WORD PTR [rsp+32], ax
    movsx eax, WORD PTR [rsp+32]
    cvtsi2ss xmm0, eax
    mulss xmm0, stepSize
    movss destination, xmm0
ENDM

moveCamera PROC
    sub rsp, 40
    call GetTickCount64
    mov rcx, rax
    sub rax, lastTick
    mov lastTick, rcx
    cmp rax, 100               ; limit jumps after stalls
    jbe elapsed
    mov eax, 100
elapsed:
    cvtsi2ss xmm0, eax
    mulss xmm0, speed
    movss stepSize, xmm0
    readAxis 'W', 'S', ahead
    readAxis 'D', 'A', sideways
    readAxis 32, 'C', vertical

    ; Forward = (sin(yaw)*cos(pitch), -sin(pitch), -cos(yaw)*cos(pitch))
    ; Right = (cos(yaw), 0, sin(yaw)). World up always stays +Y.
    fld pitch
    fmul radians
    fsincos
    fmul ahead
    fstp DWORD PTR [rsp+32]    ; horizontal forward distance
    fmul ahead
    fsub vertical
    fadd viewY
    fstp viewY

    fld yaw
    fmul radians
    fsincos
    fstp DWORD PTR [rsp+36]    ; cos(yaw), leaving sin(yaw)
    fld st(0)
    fmul DWORD PTR [rsp+32]
    fld sideways
    fmul DWORD PTR [rsp+36]
    faddp st(1), st(0)
    fsubr viewX
    fstp viewX
    fmul sideways
    fsubr viewZ
    fld DWORD PTR [rsp+32]
    fmul DWORD PTR [rsp+36]
    faddp st(1), st(0)
    fstp viewZ
    add rsp, 40
    ret
moveCamera ENDP

windowProc PROC
    cmp edx, 0FFh              ; WM_INPUT
    je mouseMotion
    cmp edx, 201h              ; left click resumes
    je grab
    cmp edx, 8                 ; WM_KILLFOCUS
    je releaseMouse
    cmp edx, 100h              ; WM_KEYDOWN
    jne checkTimer
    cmp r8d, 27                ; Escape
    je releaseMouse
checkTimer:
    cmp edx, 113h              ; WM_TIMER
    je tick
    cmp edx, 0Fh               ; WM_PAINT
    je paint
    cmp edx, 2                 ; WM_DESTROY
    je shutdown
    jmp DefWindowProcA
grab:
    sub rsp, 40
    call lockMouse
    jmp handled
releaseMouse:
    sub rsp, 40
    call unlockMouse
    jmp handled
mouseMotion:
    ; Preserve original arguments for foreground raw input cleanup.
    mov [rsp+8], rcx
    mov [rsp+24], r8
    mov [rsp+32], r9
    sub rsp, 40
    cmp captured, 0
    je cleanupInput
    mov rcx, r9
    mov edx, 10000003h         ; RID_INPUT
    lea r8, packet
    mov packetSize, SIZEOF packet
    lea r9, packetSize
    mov DWORD PTR [rsp+32], 24
    call GetRawInputData
    cmp eax, 48
    jne cleanupInput
    cmp DWORD PTR packet, 0    ; RIM_TYPEMOUSE
    jne cleanupInput
    test WORD PTR packet[24], 1
    jnz cleanupInput           ; ignore absolute pointing devices
    cvtsi2ss xmm0, DWORD PTR packet[36]
    mulss xmm0, sensitivity
    addss xmm0, yaw
    movss yaw, xmm0
    cvtsi2ss xmm0, DWORD PTR packet[40]
    mulss xmm0, sensitivity
    addss xmm0, pitch
    maxss xmm0, pitchMin
    minss xmm0, pitchMax
    movss pitch, xmm0
cleanupInput:
    add rsp, 40
    mov rcx, [rsp+8]
    mov edx, 0FFh
    mov r8, [rsp+24]
    mov r9, [rsp+32]
    jmp DefWindowProcA
tick:
    cmp captured, 0
    je idle
    sub rsp, 40
    call moveCamera
    jmp render
idle:
    xor eax, eax
    ret
paint:
    sub rsp, 40
    cmp captured, 0
    je render
    call lockMouse             ; recenter after resize
render:
    call draw
    mov rcx, windowHandle
    xor edx, edx
    call ValidateRect
    jmp handled
shutdown:
    sub rsp, 40
    call unlockMouse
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
    mov lastTick, rax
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
    lea rcx, mouseDevice
    mov edx, 1
    mov r8d, 16
    call RegisterRawInputDevices
    test eax, eax
    jz failed
    call lockMouse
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
    call unlockMouse
    mov ecx, 1
    call ExitProcess
finished:
    xor ecx, ecx
    call ExitProcess
main ENDP
END
