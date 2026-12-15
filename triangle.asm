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
glVertex2f PROTO
glEnd PROTO

.const
className BYTE "MasMTriangle",0
titleText BYTE "RGB Triangle - OpenGL",0
ALIGN 4
leftX REAL4 -0.8
rightX REAL4 0.8
bottomY REAL4 -0.7
topY REAL4 0.8

; PIXELFORMATDESCRIPTOR (40 bytes)
pixelFormat WORD 40, 1
    DWORD 25h                  ; Draw to window, support OpenGL, double buffer
    BYTE 0, 24                 ; RGBA, 24 color bits
    BYTE 30 DUP (0)

.data?
wc QWORD 9 DUP (?)             ; WNDCLASSA, 72 bytes on x64
msg QWORD 6 DUP (?)
client DWORD 4 DUP (?)
windowHandle QWORD ?
dc QWORD ?
context QWORD ?

.code
draw PROC
    sub rsp, 40
    mov rcx, windowHandle
    lea rdx, client
    call GetClientRect
    xor ecx, ecx
    xor edx, edx
    mov r8d, client[8]         ; width
    mov r9d, client[12]        ; height
    call glViewport

    mov ecx, 4000h             ; GL_COLOR_BUFFER_BIT
    call glClear
    mov ecx, 4                 ; GL_TRIANGLES
    call glBegin

    ; Each color applies to the vertex that follows it.
    mov ecx, 255               ; red, top
    xor edx, edx
    xor r8d, r8d
    call glColor3ub
    xorps xmm0, xmm0
    movss xmm1, topY
    call glVertex2f

    xor ecx, ecx               ; green, bottom left
    mov edx, 255
    xor r8d, r8d
    call glColor3ub
    movss xmm0, leftX
    movss xmm1, bottomY
    call glVertex2f

    xor ecx, ecx               ; blue, bottom right
    xor edx, edx
    mov r8d, 255
    call glColor3ub
    movss xmm0, rightX
    movss xmm1, bottomY
    call glVertex2f
    call glEnd

    mov rcx, dc
    call SwapBuffers
    add rsp, 40
    ret
draw ENDP

windowProc PROC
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
