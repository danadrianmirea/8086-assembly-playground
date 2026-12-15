; Windows x64 MASM / OpenGL 4.3 Core. Embedded GLSL, no GLU dependency.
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
PeekMessageA PROTO
WaitMessage PROTO
IsIconic PROTO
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
QueryPerformanceCounter PROTO
QueryPerformanceFrequency PROTO

.const
swapName BYTE "wglSwapIntervalEXT",0
className BYTE "TeapotViewer",0
titleText BYTE "Parallax | P toggle relief | WASD | Space / C | Esc releases mouse | Click to resume",0
ALIGN 8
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
    BYTE 0                  ; no stencil required
    BYTE 15 DUP (0)

.data?
clockHz QWORD ?
lastTick QWORD ?
orbitStart QWORD ?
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
wglGetProcAddress PROTO
glEnable PROTO
glDisable PROTO
glDrawArrays PROTO
glGenTextures PROTO
glBindTexture PROTO
glTexImage2D PROTO
glTexParameteri PROTO
glDrawBuffer PROTO
glReadBuffer PROTO
glClearColor PROTO
glPolygonOffset PROTO
glGetError PROTO

ROCK_SIZE EQU 2048
SHADOW_SIZE EQU 2048
.const
contextName BYTE "wglCreateContextAttribsARB",0
contextAttrs DWORD 2091h,4,2092h,3,9126h,1,0
initError BYTE "Could not initialize OpenGL 4.3 Core or the shadow framebuffer.",0
nameGenVertexArrays BYTE "glGenVertexArrays",0
nameBindVertexArray BYTE "glBindVertexArray",0
nameGenBuffers BYTE "glGenBuffers",0
nameBindBuffer BYTE "glBindBuffer",0
nameBufferData BYTE "glBufferData",0
nameEnableVertexAttribArray BYTE "glEnableVertexAttribArray",0
nameVertexAttribPointer BYTE "glVertexAttribPointer",0
nameCreateShader BYTE "glCreateShader",0
nameShaderSource BYTE "glShaderSource",0
nameCompileShader BYTE "glCompileShader",0
nameGetShaderiv BYTE "glGetShaderiv",0
nameGetShaderInfoLog BYTE "glGetShaderInfoLog",0
nameCreateProgram BYTE "glCreateProgram",0
nameAttachShader BYTE "glAttachShader",0
nameLinkProgram BYTE "glLinkProgram",0
nameGetProgramiv BYTE "glGetProgramiv",0
nameGetProgramInfoLog BYTE "glGetProgramInfoLog",0
nameDeleteShader BYTE "glDeleteShader",0
nameUseProgram BYTE "glUseProgram",0
nameUniform4f BYTE "glUniform4f",0
nameUniform3f BYTE "glUniform3f",0
nameUniform1i BYTE "glUniform1i",0
nameGenFramebuffers BYTE "glGenFramebuffers",0
nameBindFramebuffer BYTE "glBindFramebuffer",0
nameFramebufferTexture2D BYTE "glFramebufferTexture2D",0
nameActiveTexture BYTE "glActiveTexture",0
nameGenerateMipmap BYTE "glGenerateMipmap",0
nameCheckFramebufferStatus BYTE "glCheckFramebufferStatus",0
ALIGN 8
functionNames QWORD nameGenVertexArrays
    QWORD nameBindVertexArray
    QWORD nameGenBuffers
    QWORD nameBindBuffer
    QWORD nameBufferData
    QWORD nameEnableVertexAttribArray
    QWORD nameVertexAttribPointer
    QWORD nameCreateShader
    QWORD nameShaderSource
    QWORD nameCompileShader
    QWORD nameGetShaderiv
    QWORD nameGetShaderInfoLog
    QWORD nameCreateProgram
    QWORD nameAttachShader
    QWORD nameLinkProgram
    QWORD nameGetProgramiv
    QWORD nameGetProgramInfoLog
    QWORD nameDeleteShader
    QWORD nameUseProgram
    QWORD nameUniform4f
    QWORD nameUniform3f
    QWORD nameUniform1i
    QWORD nameGenFramebuffers
    QWORD nameBindFramebuffer
    QWORD nameFramebufferTexture2D
    QWORD nameActiveTexture
    QWORD nameGenerateMipmap
    QWORD nameCheckFramebufferStatus
    QWORD 0
; GLSL vertex shader
vsSource LABEL BYTE
    BYTE "#version 430 core",10
    BYTE "layout(location=0) in vec3 normal;",10
    BYTE "layout(location=1) in vec3 position;",10
    BYTE "layout(location=0) uniform vec4 camera; // inverse translation, yaw",10
    BYTE "layout(location=1) uniform vec4 screen; // width, height, pitch, FPS",10
    BYTE "layout(location=2) uniform vec3 light;",10
    BYTE "layout(location=3) uniform int mode;",10
    BYTE "layout(location=4) uniform int relief;",10
    BYTE "layout(binding=3) uniform sampler2D terrain;",10
    BYTE "const float amplitude=.062; // rock heights span [-amplitude,+amplitude]",10
    BYTE "out vec3 P, N;",10
    BYTE "out vec4 lightClip;",10
    BYTE "out vec2 pixel;",10
    BYTE "const vec2 corners[4]=vec2[](vec2(0),vec2(1,0),vec2(0,1),vec2(1));",10
    BYTE "vec4 perspective(vec3 p,float scale,float aspect,float n,float f){",10
    BYTE "    return vec4(p.x*scale/aspect,p.y*scale,((f+n)*p.z-2*f*n)/(f-n),p.z);",10
    BYTE "}",10
    BYTE "void main(){",10
    BYTE "    int id=gl_VertexID;",10
    BYTE "    if(mode==5){ // bake one continuous floor texture at startup",10
    BYTE "        P=vec3(corners[id].x-.5,0,corners[id].y-.5)*32.;",10
    BYTE "        gl_Position=vec4(corners[id]*2.-1.,0,1);",10
    BYTE "        return;",10
    BYTE "    }",10
    BYTE "    if(mode==4){ // HUD quad, top-left pixel coordinates",10
    BYTE "        pixel=corners[id]*vec2(104,30);",10
    BYTE "        gl_Position=vec4((pixel+10.)/screen.xy*vec2(2,-2)+vec2(-1,1),0,1);",10
    BYTE "        return;",10
    BYTE "    }",10
    BYTE "    if(mode==2){",10
    BYTE "        // 256 rows of strips, two degenerate vertices between rows.",10
    BYTE "        int row=id/516;",10
    BYTE "        int k=clamp(id%516-1,0,513);",10
    BYTE "        vec2 uv=vec2(k/2,row+k%2)/256.;",10
    BYTE "        float y=relief==0 ? 0. : amplitude*(2.*textureLod(terrain,uv,2.).a-1.);",10
    BYTE "        P=vec3(uv.x*32.-16.,y,uv.y*32.-16.);",10
    BYTE "        N=vec3(0,1,0);",10
    BYTE "    }else if(mode==3){ // tessellate the light marker on the GPU",10
    BYTE "        const int tri[6]=int[](0,1,2,2,1,3);",10
    BYTE "        int cell=id/6;",10
    BYTE "        vec2 uv=(vec2(cell%32,cell/32)+corners[tri[id%6]])/vec2(32,16);",10
    BYTE "        float a=6.2831853*uv.x, b=3.14159265*(uv.y-.5);",10
    BYTE "        N=vec3(cos(a)*cos(b),sin(b),sin(a)*cos(b));",10
    BYTE "        P=light+.145*N;",10
    BYTE "    }else{",10
    BYTE "        P=position+vec3(0,.38,0);",10
    BYTE "        N=normal;",10
    BYTE "    }",10
    BYTE "    // A single light frustum covers the entire bounded caster on its orbit.",10
    BYTE "    vec3 f=normalize(vec3(0,1.9,0)-light);",10
    BYTE "    vec3 r=normalize(cross(f,vec3(0,1,0)));",10
    BYTE "    vec3 v=P-light;",10
    BYTE "    lightClip=perspective(vec3(dot(v,r),dot(v,cross(r,f)),dot(v,f)),1.,1.,.8,40.);",10
    BYTE "    if(mode==0){ gl_Position=lightClip; return; }",10
    BYTE "    vec2 a=radians(vec2(camera.w,screen.z));",10
    BYTE "    vec2 c=cos(a), s=sin(a);",10
    BYTE "    vec3 p=P+camera.xyz;",10
    BYTE "    p.xz=mat2(c.x,-s.x,s.x,c.x)*p.xz;",10
    BYTE "    p.yz=mat2(c.y,s.y,-s.y,c.y)*p.yz;",10
    BYTE "    gl_Position=perspective(vec3(p.xy,-p.z),1./tan(radians(32.5)),screen.x/screen.y,.1,1000.);",10
    BYTE "}",10
    BYTE 0

; GLSL fragment shader
fsSource LABEL BYTE
    BYTE "#version 430 core",10
    BYTE "layout(location=0) uniform vec4 camera;",10
    BYTE "layout(location=1) uniform vec4 screen;",10
    BYTE "layout(location=2) uniform vec3 light;",10
    BYTE "layout(location=3) uniform int mode;",10
    BYTE "layout(location=4) uniform int relief;",10
    BYTE "layout(binding=3) uniform sampler2D terrain;",10
    BYTE "const float amplitude=.062; // rock heights span [-amplitude,+amplitude]",10
    BYTE "layout(binding=0) uniform sampler2DShadow depthMap;",10
    BYTE "layout(binding=1) uniform sampler2D rockMap;",10
    BYTE "layout(binding=2) uniform sampler2D porcelainMap;",10
    BYTE "in vec3 P,N;",10
    BYTE "in vec4 lightClip;",10
    BYTE "in vec2 pixel;",10
    BYTE "out vec4 color;",10
    BYTE "// Blend four overlapping patches with different source offsets.",10
    BYTE "// All samples stay inside the JPEG, so its edges need not match.",10
    BYTE "vec3 rockPatch(vec2 cell,vec2 local){",10
    BYTE "    vec2 h=fract(sin(mat2(127.1,311.7,269.5,183.3)*cell)*43758.54);",10
    BYTE "    return textureGrad(rockMap,.5+.38*local+.2*(h-.5),dFdx(P.xz)/6.,dFdy(P.xz)/6.).rgb;",10
    BYTE "}",10
    BYTE "vec3 rockFloor(vec2 p){",10
    BYTE "    vec2 cell=floor(p), f=fract(p);",10
    BYTE "    vec2 w=smoothstep(.32,.68,f);",10
    BYTE "    vec2 x=vec2(1,0), y=vec2(0,1);",10
    BYTE "    vec3 a=mix(rockPatch(cell,f),rockPatch(cell+x,f-x),w.x);",10
    BYTE "    vec3 b=mix(rockPatch(cell+y,f-y),rockPatch(cell+1.,f-1.),w.x);",10
    BYTE "    return mix(a,b,w.y);",10
    BYTE "}",10
    BYTE "// Sample only the fine relief missing from the displaced grid by tracing",10
    BYTE "// from the absolute top of the height field along the camera ray.",10
    BYTE "vec4 ground(vec3 v, inout vec3 n, out vec3 hit){",10
    BYTE "    vec2 uv=P.xz/32.+.5;",10
    BYTE "    vec2 dx=dFdx(uv), dy=dFdy(uv);",10
    BYTE "    hit=P;",10
    BYTE "    if(relief==0) return textureGrad(terrain,uv,dx,dy);",10
    BYTE "    float footprint=max(length(dx),length(dy))*float(textureSize(terrain,0).x);",10
    BYTE "    float lod=clamp(log2(max(footprint,1.)),0.,5.);",10
    BYTE "    float fade=(1.-smoothstep(2.,4.,lod))*smoothstep(.06,.22,v.y);",10
    BYTE "    // Limit offsets at the mesh boundary and at grazing angles.",10
    BYTE "    fade*=smoothstep(0.,.45,16.-max(abs(P.x),abs(P.z)));",10
    BYTE "    if(fade>0.){",10
    BYTE "        vec2 ray=v.xz/max(v.y,.18);",10
    BYTE "        int steps=int(mix(24.,8.,clamp(v.y,0.,1.)));",10
    BYTE "        vec2 top=uv+ray*((amplitude-P.y)/32.);",10
    BYTE "        vec2 delta=ray*(2.*amplitude/32.);",10
    BYTE "        float t=0., prev=0., gap=0.;",10
    BYTE "        for(int i=0;i<=steps;i++){",10
    BYTE "            t=float(i)/float(steps);",10
    BYTE "            gap=1.-t-textureLod(terrain,top-delta*t,lod).a;",10
    BYTE "            if(gap<=0.) break;",10
    BYTE "            prev=gap;",10
    BYTE "        }",10
    BYTE "        // Refine the first intersection between consecutive depth samples.",10
    BYTE "        if(t>0.) t+=gap/(max(prev-gap,.00001)*float(steps));",10
    BYTE "        uv=mix(uv,top-delta*t,fade);",10
    BYTE "        hit=vec3((uv.x-.5)*32.,mix(P.y,amplitude*(1.-2.*t),fade),(uv.y-.5)*32.);",10
    BYTE "    }",10
    BYTE "    // Central differences give a world-space normal with Y pointing up.",10
    BYTE "    float d=1.5*exp2(lod)/float(textureSize(terrain,0).x);",10
    BYTE "    vec2 x=vec2(d,0.),z=x.yx;",10
    BYTE "    float sx=textureLod(terrain,uv-x,lod).a-textureLod(terrain,uv+x,lod).a;",10
    BYTE "    float sz=textureLod(terrain,uv-z,lod).a-textureLod(terrain,uv+z,lod).a;",10
    BYTE "    n=normalize(vec3(amplitude*sx,32.*d,amplitude*sz));",10
    BYTE "    return textureGrad(terrain,uv,dx,dy);",10
    BYTE "}",10
    BYTE "vec3 porcelain(vec3 p){",10
    BYTE "    vec3 cobalt=vec3(.008,.036,.21);",10
    BYTE "    float radius=length(p.xz);",10
    BYTE "    // Four mirrored repeats around the body. Wrap derivatives at the back.",10
    BYTE "    float u=.5+atan(p.x,p.z)*.63661977;",10
    BYTE "    vec2 uv=vec2(u,.5-(p.y-1.23)/3.2);",10
    BYTE "    vec2 dx=dFdx(uv), dy=dFdy(uv);",10
    BYTE "    dx.x-=4.*round(dx.x*.25); dy.x-=4.*round(dy.x*.25);",10
    BYTE "    vec3 body=textureGrad(porcelainMap,uv,dx,dy).rgb;",10
    BYTE "    vec3 lid=texture(porcelainMap,.5+p.xz/2.95).rgb;",10
    BYTE "    vec3 side=texture(porcelainMap,vec2(p.x,-p.y)/2.1).rgb;",10
    BYTE "    vec3 paint=mix(body,side,smoothstep(1.95,2.13,abs(p.x)));",10
    BYTE "    if(p.y>2.39 && radius<1.38) paint=lid;",10
    BYTE "    if(p.y>2.69 || (p.y>2.36 && radius>1.3 && radius<1.57)) return cobalt;",10
    BYTE "    float band=min(abs(p.y-.20)-.035,abs(p.y-2.27)-.022);",10
    BYTE "    float ink=1.-smoothstep(-.012,.012,band);",10
    BYTE "    return mix(paint,cobalt,ink*(1.-smoothstep(1.95,2.1,radius)));",10
    BYTE "}",10
    BYTE "float visibility(float nl,vec3 hit){",10
    BYTE "    vec4 clip=lightClip;",10
    BYTE "    if(mode==2){",10
    BYTE "        vec3 f=normalize(vec3(0,1.9,0)-light), r=normalize(cross(f,vec3(0,1,0)));",10
    BYTE "        vec3 d=hit-P;",10
    BYTE "        float dz=dot(d,f);",10
    BYTE "        clip+=vec4(dot(d,r),dot(d,cross(r,f)),dz*(40.8/39.2),dz);",10
    BYTE "    }",10
    BYTE "    vec3 q=.5*clip.xyz/clip.w+.5;",10
    BYTE "    if(clip.w<=0. || any(lessThan(q,vec3(0))) || any(greaterThan(q,vec3(1)))) return 1.;",10
    BYTE "    vec2 texel=1./vec2(textureSize(depthMap,0));",10
    BYTE "    float z=q.z-max(.00008,.00042*(1.-nl));",10
    BYTE "    float sum=0.;",10
    BYTE "    for(int y=-1;y<=1;++y)",10
    BYTE "        for(int x=-1;x<=1;++x)",10
    BYTE "            sum+=texture(depthMap,vec3(q.xy+vec2(x,y)*texel,z));",10
    BYTE "    return sum/9.;",10
    BYTE "}",10
    BYTE "vec3 hud(){",10
    BYTE "    // Packed 3x5 glyphs for 0-9, F, P, S and space.",10
    BYTE "    const int bits[14]=int[](31599,11415,29671,29647,23497,31183,31215,29257,31727,31695,31204,31716,31183,0);",10
    BYTE "    ivec2 p=ivec2(pixel-vec2(10,7))/3;",10
    BYTE "    int i=p.x/4, value=clamp(int(screen.w),0,999);",10
    BYTE "    int chars[7]=int[](value>=100?value/100:13,value>=10?value/10%10:13,value%10,13,10,11,12);",10
    BYTE "    if(pixel.x>=10 && pixel.y>=7 && i<7 && p.y<5 && p.x%4<3){",10
    BYTE "        if(((bits[chars[i]]>>(14-3*p.y-p.x%4))&1)!=0) return vec3(.90,.97,1.);",10
    BYTE "    }",10
    BYTE "    return vec3(.035,.055,.085);",10
    BYTE "}",10
    BYTE "void main(){",10
    BYTE "    if(mode==0) return;",10
    BYTE "    if(mode==5){",10
    BYTE "        // Smooth only the baked height. Keep the original rock colors sharp.",10
    BYTE "        vec2 uv=P.xz/(6.*.38);",10
    BYTE "        vec2 stepUV=dFdx(uv)+dFdy(uv);",10
    BYTE "        vec3 rock=rockFloor(uv);",10
    BYTE "        const float w[5]=float[](1.,4.,6.,4.,1.);",10
    BYTE "        float height=0.;",10
    BYTE "        for(int j=-2;j<=2;++j) for(int i=-2;i<=2;++i){",10
    BYTE "            vec3 c=rockFloor(uv+vec2(i,j)*stepUV*1.5);",10
    BYTE "            float h=smoothstep(.12,.98,dot(c,vec3(.2126,.7152,.0722)));",10
    BYTE "            height+=w[i+2]*w[j+2]*h;",10
    BYTE "        }",10
    BYTE "        color=vec4(rock,height/256.);",10
    BYTE "        return;",10
    BYTE "    }",10
    BYTE "    if(mode==4){ color=vec4(hud(),1); return; }",10
    BYTE "    if(mode==3){ color=vec4(1,.87,.49,1); return; }",10
    BYTE "    vec3 n=normalize(N), v=normalize(-camera.xyz-P), hit=P;",10
    BYTE "    vec3 base;",10
    BYTE "    if(mode==2){",10
    BYTE "        vec4 rock=ground(v,n,hit);",10
    BYTE "        base=rock.rgb*vec3(.64,.68,.74);",10
    BYTE "    }else{ base=porcelain(P-vec3(0,.38,0)); }",10
    BYTE "    vec3 l=light-hit;",10
    BYTE "    float power=65./(28.+dot(l,l));",10
    BYTE "    l=normalize(l);",10
    BYTE "    float nl=max(dot(n,l),0.);",10
    BYTE "    float lit=visibility(nl,hit)*power;",10
    BYTE "    float fill=max(dot(n,normalize(vec3(-.6,.8,.5))),0.);",10
    BYTE "    vec3 ambient=vec3(.11,.15,.22)+fill*vec3(.14,.19,.26);",10
    BYTE "    float spec=pow(max(dot(n,normalize(l+v)),0.),mode==2?28.:66.);",10
    BYTE "    vec3 direct=vec3(1.,.84,.49)*lit*nl*(base+spec*(mode==2?.055:1.55));",10
    BYTE "    color=vec4(pow(base*ambient+direct,vec3(1./2.2)),1.);",10
    BYTE "}",10
    BYTE 0
bg REAL4 0.045,0.065,0.105
offsetScale REAL4 1.4
.data?
ALIGN 8
pGenVertexArrays QWORD ?
pBindVertexArray QWORD ?
pGenBuffers QWORD ?
pBindBuffer QWORD ?
pBufferData QWORD ?
pEnableVertexAttribArray QWORD ?
pVertexAttribPointer QWORD ?
pCreateShader QWORD ?
pShaderSource QWORD ?
pCompileShader QWORD ?
pGetShaderiv QWORD ?
pGetShaderInfoLog QWORD ?
pCreateProgram QWORD ?
pAttachShader QWORD ?
pLinkProgram QWORD ?
pGetProgramiv QWORD ?
pGetProgramInfoLog QWORD ?
pDeleteShader QWORD ?
pUseProgram QWORD ?
pUniform4f QWORD ?
pUniform3f QWORD ?
pUniform1i QWORD ?
pGenFramebuffers QWORD ?
pBindFramebuffer QWORD ?
pFramebufferTexture2D QWORD ?
pActiveTexture QWORD ?
pGenerateMipmap QWORD ?
pCheckFramebufferStatus QWORD ?
shaderLog BYTE 4096 DUP (?)
emptyVAO DWORD ?
vao DWORD ?
vbo DWORD ?
fbo DWORD ?
depthTexture DWORD ?
programID DWORD ?
sampleStart QWORD ?
frameCount DWORD ?
fps REAL4 ?
lightPos REAL4 3 DUP (?)

.code
; The temporary Windows context only resolves the core context factory.
initCore PROC
    push rbx
    push rsi
    sub rsp, 88
    lea rcx, contextName
    call wglGetProcAddress
    test rax, rax
    jz badGL
    mov rcx, dc
    xor edx, edx
    lea r8, contextAttrs
    call rax
    test rax, rax
    jz badGL
    mov rbx, context
    mov context, rax
    mov rdx, rax
    mov rcx, dc
    call wglMakeCurrent
    test eax, eax
    jz badGL
    mov rcx, rbx
    call wglDeleteContext
    lea rbx, functionNames
    lea rsi, pGenVertexArrays
resolveNext:
    mov rcx, [rbx]
    test rcx, rcx
    jz resolved
    call wglGetProcAddress
    cmp rax, 3
    jbe badGL
    cmp rax, -1
    je badGL
    mov [rsi], rax
    add rsi, 8
    add rbx, 8
    jmp resolveNext
resolved:
    call pCreateProgram
    mov programID, eax
    mov ecx, 8B31h
    lea rdx, vsSource
    call compileStage
    test eax, eax
    jz badGL
    mov ecx, 8B30h
    lea rdx, fsSource
    call compileStage
    test eax, eax
    jz badGL
    mov ecx, programID
    call pLinkProgram
    mov ecx, programID
    mov edx, 8B82h             ; GL_LINK_STATUS
    lea r8, [rsp+72]
    call pGetProgramiv
    cmp DWORD PTR [rsp+72], 0
    jne linked
    mov ecx, programID
    mov edx, SIZEOF shaderLog
    xor r8d, r8d
    lea r9, shaderLog
    call pGetProgramInfoLog
    jmp badGL
linked:
    mov ecx, programID
    call pUseProgram

    ; Upload the interleaved OBJ data once. Locations 0/1 = normal/position.
    mov ecx, 1
    lea rdx, emptyVAO
    call pGenVertexArrays
    mov ecx, 1
    lea rdx, vao
    call pGenVertexArrays
    mov ecx, vao
    call pBindVertexArray
    mov ecx, 1
    lea rdx, vbo
    call pGenBuffers
    mov ecx, 8892h
    mov edx, vbo
    call pBindBuffer
    mov ecx, 8892h
    imul edx, cornerCount, 24
    lea r8, vertices
    mov r9d, 88E4h             ; GL_STATIC_DRAW
    call pBufferData
    xor ebx, ebx
attributeLoop:
    mov ecx, ebx
    call pEnableVertexAttribArray
    mov ecx, ebx
    mov edx, 3
    mov r8d, 1406h
    xor r9d, r9d
    mov DWORD PTR [rsp+32], 24
    imul eax, ebx, 12
    mov [rsp+40], rax
    call pVertexAttribPointer
    inc ebx
    cmp ebx, 2
    jb attributeLoop

    ; Depth-only FBO. Hardware comparison and linear filtering supply PCF.
    mov ecx, 1
    lea rdx, depthTexture
    call glGenTextures
    mov ecx, 0DE1h
    mov edx, depthTexture
    call glBindTexture
    mov ecx, 0DE1h
    xor edx, edx
    mov r8d, 81A6h             ; GL_DEPTH_COMPONENT24
    mov r9d, SHADOW_SIZE
    mov DWORD PTR [rsp+32], SHADOW_SIZE
    mov DWORD PTR [rsp+40], 0
    mov DWORD PTR [rsp+48], 1902h
    mov DWORD PTR [rsp+56], 1405h
    mov QWORD PTR [rsp+64], 0
    call glTexImage2D
    mov ecx, 0DE1h
    mov edx, 2801h
    mov r8d, 2601h              ; min linear
    call glTexParameteri
    mov ecx, 0DE1h
    mov edx, 2800h
    mov r8d, 2601h              ; mag linear
    call glTexParameteri
    mov ecx, 0DE1h
    mov edx, 2802h
    mov r8d, 812Fh              ; clamp S
    call glTexParameteri
    mov ecx, 0DE1h
    mov edx, 2803h
    mov r8d, 812Fh              ; clamp T
    call glTexParameteri
    mov ecx, 0DE1h
    mov edx, 884Ch
    mov r8d, 884Eh              ; compare reference to depth
    call glTexParameteri
    mov ecx, 0DE1h
    mov edx, 884Dh
    mov r8d, 203h              ; LEQUAL
    call glTexParameteri
    mov ecx, 1
    lea rdx, fbo
    call pGenFramebuffers
    mov ecx, 8D40h
    mov edx, fbo
    call pBindFramebuffer
    mov ecx, 8D40h
    mov edx, 8D00h
    mov r8d, 0DE1h
    mov r9d, depthTexture
    mov DWORD PTR [rsp+32], 0
    call pFramebufferTexture2D
    xor ecx, ecx
    call glDrawBuffer
    xor ecx, ecx
    call glReadBuffer
    mov ecx, 8D40h
    call pCheckFramebufferStatus
    cmp eax, 8CD5h
    jne badGL
    mov ecx, 8D40h
    xor edx, edx
    call pBindFramebuffer
    movss xmm0, bg
    movss xmm1, bg[4]
    movss xmm2, bg[8]
    movss xmm3, unitAxis
    call glClearColor
    call glGetError
    test eax, eax
    jnz badGL
    mov eax, 1
    jmp coreDone
badGL:
    xor eax, eax
coreDone:
    add rsp, 88
    pop rsi
    pop rbx
    ret
initCore ENDP

compileStage PROC
    push rbx
    sub rsp, 48
    mov [rsp+32], rdx
    call pCreateShader
    mov ebx, eax
    mov ecx, ebx
    mov edx, 1
    lea r8, [rsp+32]
    xor r9d, r9d
    call pShaderSource
    mov ecx, ebx
    call pCompileShader
    mov ecx, ebx
    mov edx, 8B81h
    lea r8, [rsp+40]
    call pGetShaderiv
    cmp DWORD PTR [rsp+40], 0
    jne compiled
    mov ecx, ebx
    mov edx, SIZEOF shaderLog
    xor r8d, r8d
    lea r9, shaderLog
    call pGetShaderInfoLog
    xor eax, eax
    jmp stageDone
compiled:
    mov ecx, programID
    mov edx, ebx
    call pAttachShader
    mov ecx, ebx
    call pDeleteShader
    mov eax, 1
stageDone:
    add rsp, 48
    pop rbx
    ret
compileStage ENDP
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

; Decode each color texture once with Windows GDI+. The OBJ loader has already
; resolved the executable directory, so reuse its path prefix.
includelib gdiplus.lib
GdiplusStartup PROTO
GdiplusShutdown PROTO
GdipCreateBitmapFromFile PROTO
GdipGetImageWidth PROTO
GdipGetImageHeight PROTO
GdipBitmapLockBits PROTO
GdipBitmapUnlockBits PROTO
GdipDisposeImage PROTO
MultiByteToWideChar PROTO

.const
rockName BYTE "data\rock_texture.jpeg",0
porcelainName BYTE "data\porcelain.png",0
porcelainError BYTE "Could not load or upload data\porcelain.png beside the executable.",0
bakeError BYTE "Could not create the rock height field.",0
rockError BYTE "Could not load or upload data\rock_texture.jpeg beside the executable.",0
ALIGN 8
startupInput DWORD 1,0
             QWORD 0
             DWORD 0,0
.data?
assetOffset DWORD ?
textureID DWORD ?
gdipToken QWORD ?
bitmapPtr QWORD ?
bitmapData QWORD 4 DUP (?)
imageRect DWORD 4 DUP (?)
widePath WORD 512 DUP (?)

.code
; RCX = asset name, EDX = texture unit. OpenGL keeps each binding alive.
loadColorMap PROC
    push rbx
    sub rsp, 80
    xor ebx, ebx
    mov [rsp+72], edx
    mov r8, rcx
    lea rdx, filePath
    mov eax, assetOffset
    add rdx, rax

    xor ecx, ecx
copyAsset:
    mov al, [r8+rcx]
    mov [rdx+rcx], al
    inc ecx
    test al, al
    jnz copyAsset
    xor ecx, ecx                  ; CP_ACP matches GetModuleFileNameA
    xor edx, edx
    lea r8, filePath
    mov r9d, -1
    lea rax, widePath
    mov [rsp+32], rax
    mov DWORD PTR [rsp+40], LENGTHOF widePath
    call MultiByteToWideChar
    test eax, eax
    jz mapDone
    lea rcx, gdipToken
    lea rdx, startupInput
    xor r8d, r8d
    call GdiplusStartup
    test eax, eax
    jnz mapDone
    lea rcx, widePath
    lea rdx, bitmapPtr
    call GdipCreateBitmapFromFile
    test eax, eax
    jnz stopGdip
    mov rcx, bitmapPtr
    lea rdx, imageRect[8]
    call GdipGetImageWidth
    test eax, eax
    jnz disposeImage
    mov rcx, bitmapPtr
    lea rdx, imageRect[12]
    call GdipGetImageHeight
    test eax, eax
    jnz disposeImage
    mov rcx, bitmapPtr
    lea rdx, imageRect
    mov r8d, 1                    ; ImageLockModeRead
    mov r9d, 26200Ah              ; PixelFormat32bppARGB
    lea rax, bitmapData
    mov [rsp+32], rax
    call GdipBitmapLockBits
    test eax, eax
    jnz disposeImage
    mov eax, imageRect[8]
    shl eax, 2
    cmp DWORD PTR bitmapData[8], eax
    jne unlockImage

    ; Units 1 and 2 hold rock and porcelain. Unit 0 holds the shadow map.
    mov ecx, [rsp+72]
    call pActiveTexture
    mov ecx, 1
    lea rdx, textureID
    call glGenTextures
    mov ecx, 0DE1h
    mov edx, textureID
    call glBindTexture
    mov ecx, 0DE1h
    xor edx, edx
    mov r8d, 8C43h                ; GL_SRGB8_ALPHA8 decodes to linear RGB
    mov r9d, imageRect[8]
    mov eax, imageRect[12]
    mov [rsp+32], eax
    mov DWORD PTR [rsp+40], 0
    mov DWORD PTR [rsp+48], 80E1h ; GL_BGRA
    mov DWORD PTR [rsp+56], 1401h ; GL_UNSIGNED_BYTE
    mov rax, bitmapData[16]
    mov [rsp+64], rax
    call glTexImage2D
    mov ecx, 0DE1h
    mov edx, 2802h                ; wrap S
    mov r8d, 8370h                ; GL_MIRRORED_REPEAT
    call glTexParameteri
    mov ecx, 0DE1h
    mov edx, 2803h                ; wrap T
    mov r8d, 8370h
    call glTexParameteri
    mov ecx, 0DE1h
    mov edx, 2801h
    mov r8d, 2703h                ; GL_LINEAR_MIPMAP_LINEAR
    call glTexParameteri
    mov ecx, 0DE1h
    call pGenerateMipmap
    mov ecx, 84C0h
    call pActiveTexture
    call glGetError
    test eax, eax
    setz bl
unlockImage:
    mov rcx, bitmapPtr
    lea rdx, bitmapData
    call GdipBitmapUnlockBits
disposeImage:
    mov rcx, bitmapPtr
    call GdipDisposeImage
stopGdip:
    mov rcx, gdipToken
    call GdiplusShutdown
mapDone:
    mov eax, ebx
    add rsp, 80
    pop rbx
    ret
loadColorMap ENDP
loadMesh PROC
    sub rsp, 72
    ; Resolve the asset relative to parallax_mapping.exe, independent of CMD's directory.
    xor ecx, ecx
    lea rdx, filePath
    mov r8d, SIZEOF filePath - SIZEOF rockName
    call GetModuleFileNameA
    cmp eax, SIZEOF filePath - SIZEOF rockName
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
    mov assetOffset, eax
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

; Locations 0-2 are shared across both passes. Location 3 selects the draw.
milliseconds PROC
    sub rsp, 40
    lea rcx, [rsp+32]
    call QueryPerformanceCounter
    mov rax, [rsp+32]
    mov ecx, 1000
    mul rcx
    div clockHz
    add rsp, 40
    ret
milliseconds ENDP

updateUniforms PROC
    sub rsp, 40
    call milliseconds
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
    fstp lightPos
    fmul orbitRadius
    fld orbitTilt
    fmul radians
    fsincos
    fmul st(0), st(2)
    fstp lightPos[8]
    fmulp st(1), st(0)
    fadd orbitHeight
    fstp lightPos[4]
    mov ecx, 2
    movss xmm1, lightPos
    movss xmm2, lightPos[4]
    movss xmm3, lightPos[8]
    call pUniform3f

    call milliseconds
    mov r9, rax
    sub rax, sampleStart
    cmp rax, 500
    jb uploadCamera
    mov sampleStart, r9
    cvtsi2ss xmm1, rax
    imul eax, frameCount, 1000
    cvtsi2ss xmm0, eax
    divss xmm0, xmm1
    cvtss2si eax, xmm0
    cvtsi2ss xmm0, eax
    movss fps, xmm0
    mov frameCount, 0
uploadCamera:
    xor ecx, ecx
    movss xmm1, viewX
    movss xmm2, viewY
    movss xmm3, viewZ
    mov eax, DWORD PTR yaw
    mov [rsp+32], eax
    call pUniform4f
    mov ecx, 1
    cvtsi2ss xmm1, client[8]
    cvtsi2ss xmm2, client[12]
    movss xmm3, pitch
    mov eax, DWORD PTR fps
    mov [rsp+32], eax
    call pUniform4f
    add rsp, 40
    ret
updateUniforms ENDP

renderBatch MACRO batchID, primitive, vertexCount
    mov ecx, 3
    mov edx, batchID
    call pUniform1i
    mov ecx, primitive
    xor edx, edx
    mov r8d, vertexCount
    call glDrawArrays
ENDM

.data
reliefOn DWORD 1
.data?
terrainID DWORD ?
bakeFBO DWORD ?
.code
; Bake the original four-patch rock blend once. Unit 3 stores linear RGB
; and height in alpha, shared by the grid, normal reconstruction and ray march.
bakeTerrain PROC
    sub rsp, 72
    mov ecx, 84C3h
    call pActiveTexture
    mov ecx, 1
    lea rdx, terrainID
    call glGenTextures
    mov ecx, 0DE1h
    mov edx, terrainID
    call glBindTexture
    mov ecx, 0DE1h
    xor edx, edx
    mov r8d, 8058h              ; GL_RGBA8
    mov r9d, ROCK_SIZE
    mov DWORD PTR [rsp+32], ROCK_SIZE
    mov DWORD PTR [rsp+40], 0
    mov DWORD PTR [rsp+48], 1908h
    mov DWORD PTR [rsp+56], 1401h
    mov QWORD PTR [rsp+64], 0
    call glTexImage2D
    mov ecx, 0DE1h
    mov edx, 2802h
    mov r8d, 812Fh              ; GL_CLAMP_TO_EDGE
    call glTexParameteri
    mov ecx, 0DE1h
    mov edx, 2803h
    mov r8d, 812Fh
    call glTexParameteri
    mov ecx, 0DE1h
    mov edx, 2801h
    mov r8d, 2703h
    call glTexParameteri
    mov ecx, 0DE1h
    xor edx, edx
    call glBindTexture
    mov ecx, 1
    lea rdx, bakeFBO
    call pGenFramebuffers
    mov ecx, 8D40h
    mov edx, bakeFBO
    call pBindFramebuffer
    mov ecx, 8D40h
    mov edx, 8CE0h              ; GL_COLOR_ATTACHMENT0
    mov r8d, 0DE1h
    mov r9d, terrainID
    mov DWORD PTR [rsp+32], 0
    call pFramebufferTexture2D
    mov ecx, 8D40h
    call pCheckFramebufferStatus
    cmp eax, 8CD5h
    jne bakeFailed
    xor ecx, ecx
    xor edx, edx
    mov r8d, ROCK_SIZE
    mov r9d, ROCK_SIZE
    call glViewport
    mov ecx, emptyVAO
    call pBindVertexArray
    renderBatch 5, 5, 4
    mov ecx, 8D40h
    xor edx, edx
    call pBindFramebuffer
    mov ecx, 0DE1h
    mov edx, terrainID
    call glBindTexture
    mov ecx, 0DE1h
    call pGenerateMipmap
    mov ecx, 84C0h
    call pActiveTexture
    call glGetError
    test eax, eax
    jnz bakeFailed
    mov eax, 1
    jmp bakeDone
bakeFailed:
    xor eax, eax
bakeDone:
    add rsp, 72
    ret
bakeTerrain ENDP

draw PROC
    sub rsp, 40
    mov rcx, windowHandle
    lea rdx, client
    call GetClientRect
    cmp client[8], 0
    je done
    cmp client[12], 0
    je done
    call updateUniforms
    ; Light pass: only the teapot casts shadows. Avoid texture feedback.
    mov ecx, 0DE1h
    xor edx, edx
    call glBindTexture
    mov ecx, 8D40h
    mov edx, fbo
    call pBindFramebuffer
    xor ecx, ecx
    xor edx, edx
    mov r8d, SHADOW_SIZE
    mov r9d, SHADOW_SIZE
    call glViewport
    mov ecx, 100h
    call glClear
    mov ecx, 8037h              ; GL_POLYGON_OFFSET_FILL
    call glEnable
    movss xmm0, offsetScale
    movss xmm1, unitAxis
    call glPolygonOffset
    mov ecx, vao
    call pBindVertexArray
    renderBatch 0, 4, cornerCount
    mov ecx, 8037h
    call glDisable

    ; Camera pass: sample the completed map for both the pot and floor.
    mov ecx, 8D40h
    xor edx, edx
    call pBindFramebuffer
    mov ecx, 0DE1h
    mov edx, depthTexture
    call glBindTexture
    xor ecx, ecx
    xor edx, edx
    mov r8d, client[8]
    mov r9d, client[12]
    call glViewport
    mov ecx, 4100h
    call glClear
    renderBatch 1, 4, cornerCount
    mov ecx, emptyVAO
    call pBindVertexArray
    mov ecx, 4
    mov edx, reliefOn
    call pUniform1i
    renderBatch 2, 5, <516 * 256> ; one connected strip across the grid
    renderBatch 3, 4, 3072       ; sphere
    mov ecx, 0B71h
    call glDisable
    renderBatch 4, 5, 4          ; FPS
    mov ecx, 0B71h
    call glEnable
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
    call milliseconds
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
    call milliseconds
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
    jne checkPaint
    cmp r8d, 'P'
    jne checkEscape
    test r9d, 40000000h         ; ignore key repeats
    jnz toggleDone
    xor reliefOn, 1
toggleDone:
    xor eax, eax
    ret
checkEscape:
    cmp r8d, 27                ; Escape
    je releaseMouse
checkPaint:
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
paint:
    sub rsp, 40
    cmp captured, 0
    je render
    call lockMouse             ; recenter after resize
render:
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

    call initCore
    test eax, eax
    jnz coreReady
    xor ecx, ecx
    lea rdx, initError
    lea rax, shaderLog
    cmp BYTE PTR shaderLog, 0
    cmovne rdx, rax
    lea r8, titleText
    mov r9d, 10h
    call MessageBoxA
    jmp failed
coreReady:
    lea rcx, rockName
    mov edx, 84C1h
    call loadColorMap
    test eax, eax
    jz rockFailed
    lea rcx, porcelainName
    mov edx, 84C2h
    call loadColorMap
    test eax, eax
    jnz textureReady
    lea rdx, porcelainError
    jmp mapFailed
rockFailed:
    lea rdx, rockError
mapFailed:
    xor ecx, ecx
    lea r8, titleText
    mov r9d, 10h
    call MessageBoxA
    jmp failed
textureReady:
    call bakeTerrain
    test eax, eax
    jnz terrainReady
    lea rdx, bakeError
    jmp mapFailed
terrainReady:
    lea rcx, clockHz
    call QueryPerformanceFrequency
    ; Ask the display driver to pace SwapBuffers at one refresh per frame.
    ; Keep the driver default when swap control is unavailable.
    lea rcx, swapName
    call wglGetProcAddress
    cmp rax, 3
    jbe clockReady
    cmp rax, -1
    je clockReady
    mov ecx, 1
    call rax
clockReady:
    call milliseconds
    mov orbitStart, rax
    mov sampleStart, rax
    mov ecx, 0B71h             ; GL_DEPTH_TEST
    call glEnable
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
    mov DWORD PTR [rsp+32], 1     ; PM_REMOVE
    call PeekMessageA
    test eax, eax
    jz nextFrame
    cmp DWORD PTR msg[8], 12h     ; WM_QUIT
    je finished
    lea rcx, msg
    call DispatchMessageA
    jmp nextMessage
nextFrame:
    mov rcx, windowHandle
    call IsIconic
    test eax, eax
    jnz minimized
    cmp captured, 0
    je presentFrame
    call moveCamera
presentFrame:
    call draw
    jmp nextMessage
minimized:
    call WaitMessage
    call milliseconds
    mov sampleStart, rax
    mov lastTick, rax
    mov frameCount, 0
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
