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
includelib glu32.lib
gluPerspective PROTO
glMatrixMode PROTO
glLoadIdentity PROTO
glTranslatef PROTO
glRotatef PROTO
glEnable PROTO
SetTimer PROTO
GetTickCount64 PROTO

.const
className BYTE "TeapotViewer",0
titleText BYTE "Planar shadow | WASD | Space / C | Esc releases mouse | Click to resume",0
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
; Look at the center of the teapot, above its base.
viewX REAL4 -2.35
viewY REAL4 -6.9
viewZ REAL4 -9.4
yaw REAL4 -14.036
pitch REAL4 25.4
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
    BYTE 13 DUP (0)
    BYTE 24                 ; depth buffer bits
    BYTE 8                  ; stencil bits
    BYTE 15 DUP (0)

.data?
lastTick QWORD ?
orbitStart QWORD ?
bulb QWORD ?
wc QWORD 9 DUP (?)             ; WNDCLASSA, 72 bytes on x64
msg QWORD 6 DUP (?)
client DWORD 4 DUP (?)
windowHandle QWORD ?
dc QWORD ?
context QWORD ?

includelib ucrt.lib
fopen PROTO
fgets PROTO
fclose PROTO
ferror PROTO
__stdio_common_vsscanf PROTO
GetModuleFileNameA PROTO
MessageBoxA PROTO
glInterleavedArrays PROTO
glDrawArrays PROTO
glShadeModel PROTO
glLightfv PROTO
glStencilFunc PROTO
glStencilOp PROTO
glColorMask PROTO
glDepthMask PROTO
glMultMatrixf PROTO
glNewList PROTO
glEndList PROTO
glCallList PROTO
glBegin PROTO
glEnd PROTO
glNormal3f PROTO
glVertex3i PROTO
glGetIntegerv PROTO
glLightModeli PROTO
glPushMatrix PROTO
glPopMatrix PROTO
glDisable PROTO
glColor3f PROTO
gluNewQuadric PROTO
gluSphere PROTO
gluDeleteQuadric PROTO
glMaterialfv PROTO
glMaterialf PROTO
glClearColor PROTO

MAX_VECTORS EQU 16384
MAX_CORNERS EQU 98304

.const
relativeName BYTE "data\teapot.obj",0
readMode BYTE "r",0
vectorFmt BYTE "%f %f %f",0
; Read position/texture/normal triplets, skipping texture indices.
faceFmt BYTE "%d/%*d/%d %d/%*d/%d %d/%*d/%d %c",0
meshError BYTE "Cannot load data\teapot.obj beside the executable.",13,10
          BYTE "Expected triangles with positive v/vt/vn indices within the example limits.",0
ALIGN 4
ORBIT_MS EQU 8000
degreesPerTurn REAL4 360.0
orbitTilt REAL4 16.0
orbitHeight REAL4 6.1
orbitRadius REAL4 4.5
meshLift REAL4 0.38
floorColor REAL4 0.54, 0.56, 0.62, 1.0
matte REAL4 0.0, 0.0, 0.0, 1.0
.data
lightPos REAL4 0.0, 0.0, 0.0, 1.0
; Column-major matrix for projection onto y=0 from (Lx,Ly,Lz).
; (x,y,z,1) becomes (Ly*x-Lx*y, 0, Ly*z-Lz*y, Ly-y).
shadowMatrix REAL4 0.0, 0.0, 0.0, 0.0
             REAL4 0.0, 0.0, 0.0,-1.0
             REAL4 0.0, 0.0, 0.0, 0.0
             REAL4 0.0, 0.0, 0.0, 0.0
.const
warmLight REAL4 1.0, 0.86, 0.49, 1.0
ALIGN 8
bulbRadius REAL8 0.145
fillDir REAL4 -0.6, 0.8, 0.5, 0.0
fillColor REAL4 0.42, 0.54, 0.72, 1.0
glaze REAL4 0.095, 0.57, 0.62, 1.0
shine REAL4 1.0, 0.98, 0.90, 1.0
gloss REAL4 44.0
background REAL4 0.045, 0.065, 0.105

.data?
filePath BYTE 512 DUP (?)
lineBuf BYTE 512 DUP (?)
streamPtr QWORD ?
positions REAL4 (MAX_VECTORS * 3) DUP (?)
normals REAL4 (MAX_VECTORS * 3) DUP (?)
positionCount DWORD ?
normalCount DWORD ?
indices DWORD 7 DUP (?)
vertices REAL4 (MAX_CORNERS * 6) DUP (?)
cornerCount DWORD ?

GetStockObject PROTO
SelectObject PROTO
wglUseFontBitmapsA PROTO
wsprintfA PROTO
glPushAttrib PROTO
glPopAttrib PROTO
glOrtho PROTO
glRecti PROTO
glRasterPos2i PROTO
glListBase PROTO
glCallLists PROTO

.const
fpsFormat BYTE "%u FPS",0
panelColor REAL4 0.035, 0.055, 0.085
.data
fpsText BYTE "-- FPS",0, 17 DUP (0)
fpsLength DWORD 6
.data?
sampleStart QWORD ?
frameCount DWORD ?

.code
; Reserve lists 32..127 for ASCII 32..127. List 1 contains the floor.
setupFPS PROC
    sub rsp, 40
    mov ecx, 11                    ; ANSI_FIXED_FONT
    call GetStockObject
    mov rdx, rax
    mov rcx, dc
    call SelectObject
    mov [rsp+32], rax
    mov rcx, dc
    mov edx, 32
    mov r8d, 96
    mov r9d, 32
    call wglUseFontBitmapsA
    mov rcx, dc
    mov rdx, [rsp+32]
    mov [rsp+32], eax
    call SelectObject
    mov eax, [rsp+32]
    add rsp, 40
    ret
setupFPS ENDP

drawFPS PROC
    sub rsp, 56
    ; Average completed frames over at least half a second.
    call GetTickCount64
    mov r9, rax
    sub rax, sampleStart
    cmp rax, 500
    jb showFPS
    mov sampleStart, r9
    mov rcx, rax
    imul eax, frameCount, 1000
    mov frameCount, 0
    mov rdx, rcx
    shr rdx, 1
    add rax, rdx                   ; round to nearest integer
    xor edx, edx
    div rcx
    mov r8d, eax
    lea rcx, fpsText
    lea rdx, fpsFormat
    call wsprintfA
    mov fpsLength, eax
showFPS:
    mov ecx, 23001h                ; current, enable, transform and list state
    call glPushAttrib
    mov ecx, 0B50h
    call glDisable
    mov ecx, 0B71h
    call glDisable
    mov ecx, 1701h
    call glMatrixMode
    call glPushMatrix
    call glLoadIdentity
    ; Orthographic pixel coordinates with (0,0) at the upper left.
    xorps xmm0, xmm0
    cvtsi2sd xmm1, client[8]
    cvtsi2sd xmm2, client[12]
    xorps xmm3, xmm3
    mov eax, -1
    cvtsi2sd xmm4, eax
    movsd QWORD PTR [rsp+32], xmm4
    mov eax, 1
    cvtsi2sd xmm4, eax
    movsd QWORD PTR [rsp+40], xmm4
    call glOrtho
    mov ecx, 1700h
    call glMatrixMode
    call glPushMatrix
    call glLoadIdentity
    movss xmm0, panelColor
    movss xmm1, panelColor[4]
    movss xmm2, panelColor[8]
    call glColor3f
    mov ecx, 10
    mov edx, 10
    imul r8d, fpsLength, 9
    add r8d, 30
    mov r9d, 40
    call glRecti
    movss xmm0, unitAxis
    movss xmm1, unitAxis
    movss xmm2, unitAxis
    call glColor3f
    mov ecx, 20
    mov edx, 30
    call glRasterPos2i
    xor ecx, ecx                   ; list index = ASCII
    call glListBase
    mov ecx, fpsLength
    mov edx, 1401h                 ; GL_UNSIGNED_BYTE
    lea r8, fpsText
    call glCallLists
    call glPopMatrix
    mov ecx, 1701h
    call glMatrixMode
    call glPopMatrix
    call glPopAttrib
    add rsp, 56
    ret
drawFPS ENDP
; Expand each OBJ corner to six floats: normal.xyz followed by position.xyz.
; A position can have different normals on different faces.
copyVector MACRO sourceArray, countVar, indexOffset, destOffset
    mov eax, [r10+indexOffset]
    dec eax
    cmp eax, countVar
    jae invalidMesh
    imul eax, eax, 12
    lea rdx, sourceArray
    add rdx, rax
    mov rax, [rdx]
    mov [r11+destOffset], rax
    mov eax, [rdx+8]
    mov [r11+destOffset+8], eax
ENDM

; Forward the output pointers as a contiguous Win64 va_list to the UCRT.
scanLine PROC
    mov [rsp+24], r8
    mov [rsp+32], r9
    lea rax, [rsp+24]
    sub rsp, 56
    mov [rsp+40], rax
    mov QWORD PTR [rsp+32], 0     ; default locale
    mov r9, rdx                   ; format
    mov r8, -1                    ; null-terminated input
    mov rdx, rcx                  ; line
    xor ecx, ecx                  ; standard scanning options
    call __stdio_common_vsscanf
    add rsp, 56
    ret
scanLine ENDP

loadMesh PROC
    sub rsp, 72
    ; Resolve the asset relative to basic_shadowing.exe, independent of CMD's directory.
    xor ecx, ecx
    lea rdx, filePath
    mov r8d, SIZEOF filePath - SIZEOF relativeName
    call GetModuleFileNameA
    cmp eax, SIZEOF filePath - SIZEOF relativeName
    jae noFile
    lea rdx, filePath
findSlash:
    test eax, eax
    jz noFile
    cmp BYTE PTR [rdx+rax-1], 92
    je appendName
    dec eax
    jmp findSlash
appendName:
    add rdx, rax
    lea r8, relativeName
    xor ecx, ecx
copyName:
    mov al, [r8+rcx]
    mov [rdx+rcx], al
    inc ecx
    test al, al
    jnz copyName
    lea rcx, filePath
    lea rdx, readMode
    call fopen
    test rax, rax
    jz noFile
    mov streamPtr, rax
nextLine:
    lea rcx, lineBuf
    mov edx, SIZEOF lineBuf
    mov r8, streamPtr
    call fgets
    test rax, rax
    jz endFile
    cmp WORD PTR lineBuf, 2066h   ; "f "
    je readFace
    cmp WORD PTR lineBuf, 2076h   ; "v "
    je readPosition
    cmp WORD PTR lineBuf, 6E76h   ; "vn"
    jne nextLine
    lea rcx, lineBuf[2]
    mov eax, normalCount
    lea r8, normals
    inc normalCount
    jmp readVector
readPosition:
    lea rcx, lineBuf[2]
    mov eax, positionCount
    lea r8, positions
    inc positionCount
readVector:
    cmp eax, MAX_VECTORS
    jae invalidMesh
    imul eax, eax, 12
    add r8, rax
    lea r9, [r8+4]
    lea rax, [r8+8]
    mov [rsp+32], rax
    lea rdx, vectorFmt
    call scanLine
    cmp eax, 3
    jne invalidMesh
    jmp nextLine
readFace:
    cmp cornerCount, MAX_CORNERS - 3
    ja invalidMesh
    lea rcx, lineBuf[2]
    lea rdx, faceFmt
    lea r8, indices
    lea r9, indices[4]
    lea rax, indices[8]
    mov [rsp+32], rax
    lea rax, indices[12]
    mov [rsp+40], rax
    lea rax, indices[16]
    mov [rsp+48], rax
    lea rax, indices[20]
    mov [rsp+56], rax
    lea rax, indices[24]
    mov [rsp+64], rax
    call scanLine
    cmp eax, 6                    ; a seventh field means a non-triangle
    jne invalidMesh
    lea r10, indices
    lea r11, vertices
    imul eax, cornerCount, 24
    add r11, rax
    mov ecx, 3
emitCorner:
    copyVector normals, normalCount, 4, 0
    copyVector positions, positionCount, 0, 12
    add r10, 8
    add r11, 24
    dec ecx
    jnz emitCorner
    add cornerCount, 3
    jmp nextLine
endFile:
    mov rcx, streamPtr
    call ferror
    test eax, eax
    jnz invalidMesh
    cmp cornerCount, 0
    je invalidMesh
    mov rcx, streamPtr
    call fclose
    mov eax, 1
    jmp loadDone
invalidMesh:
    mov rcx, streamPtr
    call fclose
noFile:
    xor eax, eax
loadDone:
    add rsp, 72
    ret
loadMesh ENDP

; Fixed-function Gouraud shading evaluates lighting at each vertex.
; GL_SMOOTH interpolates those colors across the triangle.
setupLighting PROC
    sub rsp, 40
    movss xmm0, background
    movss xmm1, background[4]
    movss xmm2, background[8]
    movss xmm3, unitAxis
    call glClearColor
    mov ecx, 1D01h                ; GL_SMOOTH
    call glShadeModel
    mov ecx, 0B50h                ; GL_LIGHTING
    call glEnable
    mov ecx, 0B51h                ; GL_LIGHT_MODEL_LOCAL_VIEWER
    mov edx, 1                    ; highlights follow the actual camera
    call glLightModeli
    mov ecx, 4000h
    mov edx, 1201h                ; GL_DIFFUSE
    lea r8, warmLight
    call glLightfv
    mov ecx, 4000h
    mov edx, 1202h                ; GL_SPECULAR
    lea r8, warmLight
    call glLightfv
    mov ecx, 4000h                ; GL_LIGHT0
    call glEnable
    mov ecx, 4001h                ; GL_LIGHT1
    call glEnable
    mov ecx, 4001h
    mov edx, 1201h                ; GL_DIFFUSE
    lea r8, fillColor
    call glLightfv
    mov ecx, 408h                 ; GL_FRONT_AND_BACK
    mov edx, 1602h                ; GL_AMBIENT_AND_DIFFUSE
    lea r8, glaze
    call glMaterialfv
    mov ecx, 408h
    mov edx, 1202h                ; GL_SPECULAR
    lea r8, shine
    call glMaterialfv
    mov ecx, 408h
    mov edx, 1601h                ; GL_SHININESS
    movss xmm2, gloss
    call glMaterialf
    mov ecx, 2A25h                ; GL_N3F_V3F
    xor edx, edx
    lea r8, vertices
    call glInterleavedArrays
    add rsp, 40
    ret
setupLighting ENDP
; Cache a grid on the XZ plane so Gouraud lighting samples the floor
; throughout its surface, including directly below the point light.
buildFloor PROC
    push rbx
    push rsi
    sub rsp, 40
    mov ecx, 1
    mov edx, 1300h                ; GL_COMPILE
    call glNewList
    xorps xmm0, xmm0
    movss xmm1, unitAxis
    xorps xmm2, xmm2
    call glNormal3f
    mov esi, -16
floorRow:
    mov ecx, 8                    ; GL_QUAD_STRIP
    call glBegin
    mov ebx, -16
floorPair:
    mov ecx, ebx
    xor edx, edx
    mov r8d, esi
    call glVertex3i
    mov ecx, ebx
    xor edx, edx
    lea r8d, [rsi+1]
    call glVertex3i
    inc ebx
    cmp ebx, 16
    jle floorPair
    call glEnd
    inc esi
    cmp esi, 16
    jl floorRow
    call glEndList
    add rsp, 40
    pop rsi
    pop rbx
    ret
buildFloor ENDP

; Translate the model identically in the solid and shadow passes.
drawPot PROC
    sub rsp, 40
    call glPushMatrix
    xorps xmm0, xmm0
    movss xmm1, meshLift
    xorps xmm2, xmm2
    call glTranslatef
    mov ecx, 4
    xor edx, edx
    mov r8d, cornerCount
    call glDrawArrays
    call glPopMatrix
    add rsp, 40
    ret
drawPot ENDP

surface MACRO diffuseColor, specColor
    mov ecx, 408h
    mov edx, 1602h
    lea r8, diffuseColor
    call glMaterialfv
    mov ecx, 408h
    mov edx, 1202h
    lea r8, specColor
    call glMaterialfv
ENDM

drawFloor PROC
    sub rsp, 40
    ; Record a binary silhouette without touching color or depth.
    ; Existing depth from the pot and bulb hides occluded floor pixels.
    mov ecx, 0B90h                ; GL_STENCIL_TEST
    call glEnable
    mov ecx, 207h                 ; GL_ALWAYS
    mov edx, 1
    mov r8d, 1
    call glStencilFunc
    mov ecx, 1E00h                ; GL_KEEP
    mov edx, ecx
    mov r8d, 1E01h                ; GL_REPLACE
    call glStencilOp
    xor ecx, ecx
    xor edx, edx
    xor r8d, r8d
    xor r9d, r9d
    call glColorMask
    xor ecx, ecx
    call glDepthMask
    mov ecx, 0B50h
    call glDisable
    call glPushMatrix
    lea rcx, shadowMatrix
    call glMultMatrixf
    call drawPot
    call glPopMatrix
    mov ecx, 0B50h
    call glEnable
    mov ecx, 1
    call glDepthMask
    mov ecx, 1
    mov edx, 1
    mov r8d, 1
    mov r9d, 1
    call glColorMask
    mov ecx, 1E00h
    mov edx, ecx
    mov r8d, ecx
    call glStencilOp

    ; Unshadowed floor receives both lights. Inside the silhouette
    ; only ambient and fill remain, regardless of triangle overlap.
    surface floorColor, matte
    mov ecx, 202h                 ; GL_EQUAL
    xor edx, edx
    mov r8d, 1
    call glStencilFunc
    mov ecx, 1
    call glCallList
    mov ecx, 4000h
    call glDisable
    mov ecx, 202h
    mov edx, 1
    mov r8d, 1
    call glStencilFunc
    mov ecx, 1
    call glCallList
    mov ecx, 4000h
    call glEnable
    mov ecx, 0B90h
    call glDisable
    surface glaze, shine
    add rsp, 40
    ret
drawFloor ENDP

; Compute one world-space position for lighting, the sphere and projection.
; Keep the lowest point of the orbit above the raised lid.
drawLight PROC
    sub rsp, 40
    call GetTickCount64
    sub rax, orbitStart
    xor edx, edx
    mov ecx, ORBIT_MS
    div rcx
    cvtsi2ss xmm0, edx
    cvtsi2ss xmm1, ecx
    divss xmm0, xmm1
    mulss xmm0, degreesPerTurn
    movss DWORD PTR [rsp+32], xmm0
    fld DWORD PTR [rsp+32]
    fmul radians
    fsincos
    fmul orbitRadius
    fst lightPos
    fchs
    fstp shadowMatrix[16]
    fmul orbitRadius
    fld orbitTilt
    fmul radians
    fsincos
    fmul st(0), st(2)
    fst lightPos[8]
    fchs
    fstp shadowMatrix[24]
    fmulp st(1), st(0)
    fadd orbitHeight
    fst lightPos[4]
    fst shadowMatrix
    fst shadowMatrix[40]
    fstp shadowMatrix[60]

    mov ecx, 4000h
    mov edx, 1203h
    lea r8, lightPos
    call glLightfv
    call glPushMatrix
    movss xmm0, lightPos
    movss xmm1, lightPos[4]
    movss xmm2, lightPos[8]
    call glTranslatef
    ; Keep the bulb bright even on the far side of the orbit.
    mov ecx, 0B50h
    call glDisable
    movss xmm0, warmLight
    movss xmm1, warmLight[4]
    movss xmm2, warmLight[8]
    call glColor3f
    mov rcx, bulb
    movsd xmm1, bulbRadius
    mov r8d, 32
    mov r9d, 20
    call gluSphere
    mov ecx, 0B50h
    call glEnable
    call glPopMatrix
    add rsp, 40
    ret
drawLight ENDP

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
    ; Inverse camera transform. The mesh itself never moves.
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

    mov ecx, 4500h             ; clear color, depth and stencil
    call glClear
    call drawLight
    mov ecx, 4001h
    mov edx, 1203h
    lea r8, fillDir
    call glLightfv
    call drawPot
    call drawFloor
    call drawFPS
    mov rcx, dc
    call SwapBuffers
    inc frameCount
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
    sub rsp, 40
    cmp captured, 0
    je render                     ; animate even when the mouse is released
    call moveCamera
    jmp render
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
    mov rcx, bulb
    call gluDeleteQuadric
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
    call loadMesh
    test eax, eax
    jnz meshReady
    xor ecx, ecx
    lea rdx, meshError
    lea r8, titleText
    mov r9d, 10h
    call MessageBoxA
    jmp failed
meshReady:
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

    call gluNewQuadric
    test rax, rax
    jz failed
    mov bulb, rax
    call GetTickCount64
    mov orbitStart, rax
    mov sampleStart, rax
    mov ecx, 0D57h                ; GL_STENCIL_BITS
    lea rdx, [rsp+96]
    call glGetIntegerv
    cmp DWORD PTR [rsp+96], 0
    je failed
    call setupFPS
    test eax, eax
    jz failed
    call buildFloor
    call setupLighting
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
