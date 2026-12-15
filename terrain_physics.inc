; Terrain and contact calculations for third_person_terrain.asm.
; Each 0.5-unit square is split along the (1,0) to (0,1) diagonal.
HALF_CELLS EQU 360             ; 180 world units at half-unit spacing
SIDE EQU (2*HALF_CELLS+1)
ROW_BYTES EQU SIDE*4
POSE_STRIDE EQU POINTS*32
.const
halfUnit REAL4 0.5
; Each row gives X/Z frequencies, phase in radians, and amplitude.
waves REAL4 0.071, 0.032, 1.8, 3.8
      REAL4 -0.029, 0.104, 0.7, 2.45
      REAL4 0.113, -0.081, 2.4, 1.45
      REAL4 0.195, 0.173, -1.6, 0.59
      REAL4 -0.31, 0.224, 1.2, 0.22
      REAL4 0.47, 0.39, 0.05, 0.075
waveEnd LABEL BYTE
clipFirst DWORD 0,150,185,204
clipLength DWORD 150,35,19,58
clipRate REAL4 0.015,0.03,0.03,0.05
blendTime REAL4 130.0
three REAL4 3.0
soleClearance REAL4 0.008
soleHeight REAL4 0.10
legRange REAL4 0.75
camDistance REAL4 4.25
camLift REAL4 1.08
camMargin REAL4 0.18
sampleStep REAL4 0.0625
jumpSpeed REAL4 0.009
gravityHalf REAL4 0.000027
.data?
heightBuffer DWORD ?
heights REAL4 (SIDE*SIDE) DUP (?)
floorY REAL4 ?
modelY REAL4 ?
boomLength REAL4 ?
airborne DWORD ?
launchY REAL4 ?
airMS DWORD ?
; Pointers to adjacent baked frames and the fraction between them.
ALIGN 16
frameA QWORD ?
frameB QWORD ?
weightA REAL4 ?
oldA QWORD ?
oldB QWORD ?
weightB REAL4 ?
.code

buildHeights PROC
    lea r10, heights
    mov r8d,-HALF_CELLS
zRow:
    mov [rsp+8],r8d
    mov r9d,-HALF_CELLS
xColumn:
    mov [rsp+12],r9d
    lea rax,waves
    lea rdx,waveEnd
    fldz
sumWave:
    fild DWORD PTR [rsp+12]
    fmul DWORD PTR [rax]
    fild DWORD PTR [rsp+8]
    fmul DWORD PTR [rax+4]
    faddp st(1),st(0)
    fmul halfUnit
    fadd DWORD PTR [rax+8]
    fsin
    fmul DWORD PTR [rax+12]
    faddp st(1),st(0)
    add rax,16
    cmp rax,rdx
    jb sumWave
    fstp DWORD PTR [r10]
    add r10,4
    inc r9d
    cmp r9d,HALF_CELLS
    jle xColumn
    inc r8d
    cmp r8d,HALF_CELLS
    jle zRow
    ret
buildHeights ENDP

; XMM0, XMM1 = world X,Z within the field. Return height in XMM0.
; Player bounds leave sixty units for all pose and camera samples.
; Clobbers only RAX, RCX, RDX and XMM0.0.3.
surfaceHeight PROC
    addss xmm0,fieldExtent
    addss xmm1,fieldExtent
    addss xmm0,xmm0
    addss xmm1,xmm1
    cvttss2si eax,xmm0
    cvttss2si ecx,xmm1
    cvtsi2ss xmm2,eax
    subss xmm0,xmm2
    cvtsi2ss xmm2,ecx
    subss xmm1,xmm2
    imul ecx,ecx,SIDE
    add eax,ecx
    lea rdx,heights
    lea rdx,[rdx+rax*4]
    movaps xmm2,xmm0
    addss xmm2,xmm1
    comiss xmm2,unitAxis
    ja upperTriangle
    movss xmm2,DWORD PTR [rdx]
    movss xmm3,DWORD PTR [rdx+4]
    subss xmm3,xmm2
    mulss xmm0,xmm3
    movss xmm3,DWORD PTR [rdx+ROW_BYTES]
    jmp interpolate
upperTriangle:
    movss xmm2,DWORD PTR [rdx+ROW_BYTES+4]
    movss xmm3,unitAxis
    subss xmm3,xmm0
    movaps xmm0,xmm3
    movss xmm3,unitAxis
    subss xmm3,xmm1
    movaps xmm1,xmm3
    movss xmm3,DWORD PTR [rdx+ROW_BYTES]
    subss xmm3,xmm2
    mulss xmm0,xmm3
    movss xmm3,DWORD PTR [rdx+4]
interpolate:
    subss xmm3,xmm2
    mulss xmm1,xmm3
    addss xmm0,xmm1
    addss xmm0,xmm2
    ret
surfaceHeight ENDP

; Match the GLSL sampleClip interpolation, including non-looping jump.
posePair PROC
    lea rax,clipRate
    cvtsi2ss xmm0,edx
    mulss xmm0,DWORD PTR [rax+rcx*4]
    cmp ecx,3
    jne frameTime
    mov eax,57
    cvtsi2ss xmm1,eax
    minss xmm0,xmm1
frameTime:
    cvttss2si eax,xmm0
    cvtsi2ss xmm1,eax
    subss xmm0,xmm1
    movss DWORD PTR [r8+16],xmm0
    lea r9,clipLength
    mov r10d,[r9+rcx*4]
    xor edx,edx
    div r10d
    lea r9,clipFirst
    mov r11d,[r9+rcx*4]
    lea rcx,poseCache[16+CORNERS*16]
    lea eax,[r11+rdx]
    imul eax,eax,POSE_STRIDE
    add rax,rcx
    mov [r8],rax
    inc edx
    cmp edx,r10d
    jb nextPose
    xor edx,edx
nextPose:
    add edx,r11d
    imul edx,edx,POSE_STRIDE
    add rdx,rcx
    mov [r8+8],rdx
    ret
posePair ENDP

; Find the smallest root offset that keeps the entire animated mesh
; above the terrain. Use the same crossfade and heading as the GPU.
resolveContacts PROC
    sub rsp,72
    movss xmm0,playerX
    movss xmm1,playerZ
    call surfaceHeight
    movss floorY,xmm0
    mov ecx,clipID
    mov edx,clipAge
    lea r8,frameA
    call posePair
    mov ecx,oldClip
    mov edx,oldAge
    lea r8,oldA
    call posePair
    cvtsi2ss xmm0,clipAge
    divss xmm0,blendTime
    minss xmm0,unitAxis
    movss xmm1,three
    subss xmm1,xmm0
    subss xmm1,xmm0
    mulss xmm0,xmm0
    mulss xmm0,xmm1
    shufps xmm0,xmm0,0
    movups [rsp+32],xmm0
    movss xmm4,limitLow        ; maximum support offset
    movss xmm5,limitHigh       ; lowest local vertex
    mov r8,frameA
    mov r9,frameB
    mov r10,oldA
    mov r11,oldB
    mov DWORD PTR [rsp+48],POINTS
contactLoop:
    movups xmm0,[r8]
    movups xmm1,[r9]
    subps xmm1,xmm0
    movss xmm2,weightA
    shufps xmm2,xmm2,0
    mulps xmm1,xmm2
    addps xmm0,xmm1
    cmp clipAge,130
    jae poseReady
    movups xmm1,[r10]
    movups xmm2,[r11]
    subps xmm2,xmm1
    movss xmm3,weightB
    shufps xmm3,xmm3,0
    mulps xmm2,xmm3
    addps xmm1,xmm2
    subps xmm0,xmm1
    mulps xmm0,[rsp+32]
    addps xmm0,xmm1
poseReady:
    movaps xmm1,xmm0
    shufps xmm1,xmm1,55h
    minss xmm5,xmm1
    movss DWORD PTR [rsp+52],xmm1
    movaps xmm2,xmm0
    shufps xmm2,xmm2,0AAh
    movaps xmm1,xmm2
    mulss xmm1,faceZ
    movaps xmm3,xmm0
    mulss xmm3,faceX
    subss xmm1,xmm3
    addss xmm1,playerZ
    mulss xmm0,faceZ
    mulss xmm2,faceX
    addss xmm0,xmm2
    addss xmm0,playerX
    call surfaceHeight
    ; The shader moves low vertices with the local slope. Subtract that
    ; displacement from the required support, matching its smoothstep.
    movss xmm1,DWORD PTR [rsp+52]
    subss xmm1,soleHeight
    divss xmm1,legRange
    xorps xmm2,xmm2
    maxss xmm1,xmm2
    minss xmm1,unitAxis
    movss xmm2,three
    subss xmm2,xmm1
    subss xmm2,xmm1
    mulss xmm1,xmm1
    mulss xmm1,xmm2
    subss xmm0,floorY
    mulss xmm0,xmm1
    addss xmm0,floorY
    subss xmm0,DWORD PTR [rsp+52]
    maxss xmm4,xmm0
    add r8,32
    add r9,32
    add r10,32
    add r11,32
    dec DWORD PTR [rsp+48]
    jnz contactLoop
    ; Preserve the run cycle's natural airborne phase.
    cmp clipID,3
    je jumping
    maxss xmm4,floorY
    jmp supported
jumping:
    ; The FBX takes off at frame 16. Replace its vertical travel with
    ; a world-space parabola, ending on contact even on a different slope.
    cmp clipAge,320
    jb groundedJump
    cmp airborne,0
    jne inFlight
    cmp clipAge,420
    jae groundedJump
    mov airborne,1
    movss xmm0,xmm4
    addss xmm0,xmm5
    movss launchY,xmm0
    mov airMS,0
inFlight:
    mov eax,deltaMS
    add airMS,eax
    cvtsi2ss xmm0,airMS
    movss xmm1,gravityHalf
    mulss xmm1,xmm0
    movss xmm2,jumpSpeed
    subss xmm2,xmm1
    mulss xmm2,xmm0
    addss xmm2,launchY
    subss xmm2,xmm5
    comiss xmm2,xmm4
    ja flying
    cmp airMS,150
    jb supported
groundedJump:
    mov airborne,0
    jmp supported
flying:
    movaps xmm4,xmm2
supported:
    addss xmm4,soleClearance
    movss modelY,xmm4
    call adjustCamera
    add rsp,72
    ret
resolveContacts ENDP

; Sample along the boom from the target outwards. Shorten it before a
; ridge can enter the sight line. The pitch stays aligned with the target.
adjustCamera PROC
    sub rsp,56
    fld pitch
    fmul radians
    fsincos
    fmul camDistance
    fstp DWORD PTR [rsp+32]
    fmul camDistance
    fstp DWORD PTR [rsp+36]
    fld yaw
    fmul radians
    fsincos
    fmul DWORD PTR [rsp+32]
    fstp DWORD PTR [rsp+40]
    fmul DWORD PTR [rsp+32]
    fstp DWORD PTR [rsp+44]
    xorps xmm4,xmm4
    mov r8d,16
boomStep:
    addss xmm4,sampleStep
    movss xmm0,playerX
    movss xmm2,DWORD PTR [rsp+44]
    mulss xmm2,xmm4
    subss xmm0,xmm2
    movss xmm1,DWORD PTR [rsp+40]
    mulss xmm1,xmm4
    addss xmm1,playerZ
    call surfaceHeight
    addss xmm0,camMargin
    movss xmm1,DWORD PTR [rsp+36]
    mulss xmm1,xmm4
    addss xmm1,floorY
    addss xmm1,camLift
    comiss xmm1,xmm0
    jb obstructed
    dec r8d
    jnz boomStep
    jmp boomDone
obstructed:
    subss xmm4,sampleStep
boomDone:
    mulss xmm4,camDistance
    movss boomLength,xmm4
    add rsp,56
    ret
adjustCamera ENDP
