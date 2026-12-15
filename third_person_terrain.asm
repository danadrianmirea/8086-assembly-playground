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
className BYTE "ThirdPersonViewer",0
titleText BYTE "Rolling hills | WASD move | Shift run | Space jump | Esc release | Click resume",0
ALIGN 8
unitAxis REAL4 1.0
speed REAL4 0.00155          ; world units per millisecond
sensitivity REAL4 0.12      ; degrees per raw mouse count
radians REAL4 0.017453293
pitchMin REAL4 -6.0
pitchMax REAL4 76.0
ALIGN 8
mouseDevice WORD 1, 2       ; generic desktop mouse, foreground only
    DWORD 0
    QWORD 0

.data
; The player position and camera orbit are independent of facing.
playerX REAL4 0.0
playerZ REAL4 0.0
faceX REAL4 0.0
faceZ REAL4 -1.0
yaw REAL4 0.0
pitch REAL4 12.0
sunDirection REAL4 7.0, 9.0, 4.0
; World-space half widths. Leave room behind the player for the orbit camera.
fieldExtent REAL4 128.0
limitLow REAL4 -120.0
limitHigh REAL4 120.0
runScale REAL4 2.8
.data?
clipID DWORD ?
clipAge DWORD ?
oldClip DWORD ?
oldAge DWORD ?
jumpRequest DWORD ?
deltaMS DWORD ?
captured DWORD ?
clipBox DWORD 4 DUP (?)
packetSize DWORD ?
ALIGN 8
packet BYTE 48 DUP (?)      ; RAWINPUTHEADER + RAWMOUSE on x64
ahead REAL4 ?
sideways REAL4 ?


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
wc QWORD 9 DUP (?)             ; WNDCLASSA, 72 bytes on x64
msg QWORD 6 DUP (?)
client DWORD 4 DUP (?)
windowHandle QWORD ?
dc QWORD ?
context QWORD ?

includelib ucrt.lib
fopen PROTO
fread PROTO
fclose PROTO
GetModuleFileNameA PROTO
MessageBoxA PROTO

.const
relativeName BYTE "data\character_poses.bin",0
readMode BYTE "rb",0
meshError BYTE "Character pose cache missing or invalid. Run build_third_person_terrain.bat rebake.",0
; Export contract in bake_character.py. Each corner occupies one vec4.
CORNERS EQU 11730
POINTS EQU 1908
FRAMES EQU 262
CACHE_BYTES EQU (16 + CORNERS*16 + POINTS*FRAMES*32)
.data?
filePath BYTE 512 DUP (?)
streamPtr QWORD ?
ALIGN 16
poseCache BYTE CACHE_BYTES DUP (?)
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

FIELD_SIZE EQU 2048
SHADOW_SIZE EQU 2048
.const
contextName BYTE "wglCreateContextAttribsARB",0
contextAttrs DWORD 2091h,4,2092h,3,9126h,1,0
initError BYTE "Could not initialize OpenGL 4.3 Core or the shadow framebuffer.",0
nameBindBufferBase BYTE "glBindBufferBase",0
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
    QWORD nameBindBufferBase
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
; Use the same player-centered orthographic projection for casters and receivers.
; The sun direction is constant across the whole field.
shadowProjection MACRO
    BYTE "vec3 shadowSpace(vec3 world){",10
    BYTE "    vec3 f=-normalize(light);",10
    BYTE "    vec3 r=normalize(cross(f,vec3(0,0,1)));",10
    BYTE "    vec3 d=world-vec3(actor.x,contact.y+1.,actor.y);",10
    BYTE "    return vec3(dot(d,r),dot(d,cross(r,f)),dot(d,f))/vec3(4.,4.,8.);",10
    BYTE "}",10
ENDM

; GLSL vertex shader
vsSource LABEL BYTE
    BYTE "#version 430 core",10
    BYTE "layout(location=0) uniform vec4 camera;",10
    BYTE "layout(location=1) uniform vec4 screen; // width, height, pitch, FPS",10
    BYTE "layout(location=2) uniform vec3 light;",10
    BYTE "layout(location=3) uniform int mode;",10
    BYTE "layout(location=4) uniform int relief;",10
    BYTE "layout(location=7) uniform vec3 contact; // model offset, ground, camera distance",10
    BYTE "layout(location=5) uniform vec4 actor; // x,z,heading.x,heading.z",10
    BYTE "layout(location=6) uniform vec4 anim;  // clip,elapsed ms,previous clip,previous ms",10
    BYTE "vec3 eye(){",10
    BYTE "    vec2 a=radians(vec2(camera.w,screen.z));",10
    BYTE "    vec3 dir=vec3(sin(a.x)*cos(a.y),-sin(a.y),-cos(a.x)*cos(a.y));",10
    BYTE "    return vec3(actor.x,contact.y+1.08,actor.y)-contact.z*dir;",10
    BYTE "}",10
    shadowProjection
    BYTE "// Fade only the nearby perimeter, using the player as the reference.",10
    BYTE "float boundaryFade(vec2 p){",10
    BYTE "    float extent=max(abs(p.x),abs(p.y));",10
    BYTE "    if(extent<camera.x-4.) return 0.;",10
    BYTE "    vec2 nearest=clamp(p,-camera.x,camera.x);",10
    BYTE "    if(abs(p.x)>abs(p.y)) nearest.x=sign(p.x)*camera.x;",10
    BYTE "    else nearest.y=sign(p.y)*camera.x;",10
    BYTE "    return 1.-smoothstep(2.,10.,length(nearest-actor.xy));",10
    BYTE "}",10
    BYTE "layout(binding=3) uniform sampler2D terrain;",10
    BYTE "const float amplitude=.022; // grass heights span [-amplitude,+amplitude]",10
    BYTE "layout(std430,binding=1) readonly buffer Hills { float heights[]; };",10
    BYTE "float hill(ivec2 cell){",10
    BYTE "    ivec2 c=clamp(cell,ivec2(0),ivec2(512));",10
    BYTE "    return heights[c.y*513+c.x];",10
    BYTE "}",10
    BYTE "// Same diagonal as surfaceHeight in terrain_physics.inc.",10
    BYTE "float grassHeight(vec2 p){",10
    BYTE "    vec2 grid=clamp((p+128.)*2.,0.,512.);",10
    BYTE "    ivec2 c=min(ivec2(grid),ivec2(511));",10
    BYTE "    vec2 f=grid-vec2(c);",10
    BYTE "    float b=hill(c+ivec2(1,0)),d=hill(c+ivec2(0,1));",10
    BYTE "    if(f.x+f.y<=1.) return (1.-f.x-f.y)*hill(c)+f.x*b+f.y*d;",10
    BYTE "    return (f.x+f.y-1.)*hill(c+1)+(1.-f.x)*d+(1.-f.y)*b;",10
    BYTE "}",10
    BYTE "vec3 hillNormal(ivec2 c){",10
    BYTE "    ivec2 x=ivec2(1,0),z=x.yx;",10
    BYTE "    return normalize(vec3(hill(c-x)-hill(c+x),1.,hill(c-z)-hill(c+z)));",10
    BYTE "}",10
    BYTE "out vec3 P,N;",10
    BYTE "out vec2 texCoord;",10
    BYTE "layout(std430,binding=0) readonly buffer Model { uvec4 header; vec4 data[]; };",10
    BYTE "void sampleClip(vec2 state,int vertex,out vec3 p,out vec3 n){",10
    BYTE "    const int first[4]=int[](0,150,185,204);",10
    BYTE "    const int count[4]=int[](150,35,19,58);",10
    BYTE "    int c=int(state.x);",10
    BYTE "    float t=state.y*(c==0?.015:(c==3?.05:.030));",10
    BYTE "    if(c==3) t=min(t,57.);",10
    BYTE "    int a=int(t)%count[c], b=(a+1)%count[c];",10
    BYTE "    int i=int(header.x)+2*((first[c]+a)*int(header.y)+vertex);",10
    BYTE "    int j=int(header.x)+2*((first[c]+b)*int(header.y)+vertex);",10
    BYTE "    p=mix(data[i].xyz,data[j].xyz,fract(t));",10
    BYTE "    n=mix(data[i+1].xyz,data[j+1].xyz,fract(t));",10
    BYTE "}",10
    BYTE "out vec2 pixel;",10
    BYTE "const vec2 corners[4]=vec2[](vec2(0),vec2(1,0),vec2(0,1),vec2(1));",10
    BYTE "vec4 perspective(vec3 p,float scale,float aspect,float n,float f){",10
    BYTE "    return vec4(p.x*scale/aspect,p.y*scale,((f+n)*p.z-2*f*n)/(f-n),p.z);",10
    BYTE "}",10
    BYTE "void main(){",10
    BYTE "    int id=gl_VertexID;",10
    BYTE "    if(mode==3){ // Sky at the far plane, independent of camera translation.",10
    BYTE "        pixel=corners[id]*2.-1.;",10
    BYTE "        gl_Position=vec4(pixel,.99995,1.);",10
    BYTE "        return;",10
    BYTE "    }",10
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
    BYTE "        // The middle 512 cells still match the collision grid exactly.",10
    BYTE "        // Add 64 progressively wider rows of scenery on each side.",10
    BYTE "        int row=id/1284;",10
    BYTE "        int k=clamp(id%1284-1,0,1281);",10
    BYTE "        ivec2 c=ivec2(k/2,row+k%2)-64;",10
    BYTE "        ivec2 edge=clamp(c,ivec2(0),ivec2(512));",10
    BYTE "        vec2 outside=vec2(c-edge);",10
    BYTE "        vec2 stretch=.5+.032*abs(outside);",10
    BYTE "        vec2 xz=vec2(edge)*.5-128.+outside*stretch;",10
    BYTE "        ivec2 sampleCell=2*edge-c;",10
    BYTE "        P=vec3(xz.x,hill(sampleCell),xz.y);",10
    BYTE "        N=hillNormal(sampleCell);",10
    BYTE "        N.xz*=mix(vec2(1.),-.5/(.5+.064*abs(outside)),notEqual(c,edge));",10
    BYTE "        N=normalize(N);",10
    BYTE "    }else if(mode==6){",10
    BYTE "        // Three tapered blades per clump, anchored to a stable world grid.",10
    BYTE "        int blade=id/3, part=id%3, clump=blade/3;",10
    BYTE "        vec2 cell=floor(actor.xy*10.)+vec2(clump%200,clump/200)-100.;",10
    BYTE "        vec3 h=fract(vec3(cell.xyx)*vec3(.1031,.1030,.0973));",10
    BYTE "        h+=dot(h,h.yzx+33.33);",10
    BYTE "        h=fract((h.xxy+h.yzz)*h.zyx);",10
    BYTE "        vec2 root=(cell+h.xy)*.1;",10
    BYTE "        float fade=1.-smoothstep(3.,9.9,length(root-actor.xy));",10
    BYTE "        float a=h.z*6.28+float(blade%3)*2.0944;",10
    BYTE "        vec2 dir=vec2(cos(a),sin(a));",10
    BYTE "        // Trim the grass along the painted perimeter.",10
    BYTE "        fade*=mix(1.,smoothstep(.15,.35,abs(max(abs(root.x),abs(root.y))-camera.x)),boundaryFade(root));",10
    BYTE "        float y=grassHeight(root);",10
    BYTE "        fade*=1.-smoothstep(127.5,128.,max(abs(root.x),abs(root.y)));",10
    BYTE "        float tip=part==2?1.:0.;",10
    BYTE "        vec2 p=root+fade*(tip*.041*dir+(1.-tip)*vec2(-dir.y,dir.x)*(float(part)-.5)*.021);",10
    BYTE "        P=vec3(p.x,y-.012+tip*fade*(.05+.075*h.z),p.y);",10
    BYTE "        N=normalize(vec3(dir.x*.26,1.,dir.y*.26));",10
    BYTE "        texCoord=vec2(tip,h.y);",10
    BYTE "    }else{",10
    BYTE "        vec4 corner=data[id];",10
    BYTE "        texCoord=corner.yz;",10
    BYTE "        sampleClip(anim.xy,int(corner.x),P,N);",10
    BYTE "        if(anim.y<130.){",10
    BYTE "            vec3 p0,n0;",10
    BYTE "            sampleClip(anim.zw,int(corner.x),p0,n0);",10
    BYTE "            float blend=smoothstep(0.,130.,anim.y);",10
    BYTE "            P=mix(p0,P,blend); N=mix(n0,N,blend);",10
    BYTE "        }",10
    BYTE "        mat2 turn=mat2(actor.w,-actor.z,actor.z,actor.w);",10
    BYTE "        P.xz=turn*P.xz+actor.xy;",10
    BYTE "        N.xz=turn*N.xz;",10
    BYTE "        // Conform the soles to the slope and taper the adjustment below the hips.",10
    BYTE "        float follow=1.-smoothstep(.10,.85,P.y);",10
    BYTE "        P.y+=contact.x+follow*(grassHeight(P.xz)-contact.y);",10
    BYTE "    }",10
    BYTE "    if(mode==0){ gl_Position=vec4(shadowSpace(P),1.); return; }",10
    BYTE "    vec2 a=radians(vec2(camera.w,screen.z));",10
    BYTE "    vec2 c=cos(a), s=sin(a);",10
    BYTE "    vec3 p=P-eye();",10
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
    BYTE "layout(location=7) uniform vec3 contact; // model offset, ground, camera distance",10
    BYTE "layout(location=5) uniform vec4 actor; // x,z,heading.x,heading.z",10
    BYTE "layout(location=6) uniform vec4 anim;  // clip,elapsed ms,previous clip,previous ms",10
    BYTE "vec3 eye(){",10
    BYTE "    vec2 a=radians(vec2(camera.w,screen.z));",10
    BYTE "    vec3 dir=vec3(sin(a.x)*cos(a.y),-sin(a.y),-cos(a.x)*cos(a.y));",10
    BYTE "    return vec3(actor.x,contact.y+1.08,actor.y)-contact.z*dir;",10
    BYTE "}",10
    shadowProjection
    BYTE "// Fade only the nearby perimeter, using the player as the reference.",10
    BYTE "float boundaryFade(vec2 p){",10
    BYTE "    float extent=max(abs(p.x),abs(p.y));",10
    BYTE "    if(extent<camera.x-4.) return 0.;",10
    BYTE "    vec2 nearest=clamp(p,-camera.x,camera.x);",10
    BYTE "    if(abs(p.x)>abs(p.y)) nearest.x=sign(p.x)*camera.x;",10
    BYTE "    else nearest.y=sign(p.y)*camera.x;",10
    BYTE "    return 1.-smoothstep(2.,10.,length(nearest-actor.xy));",10
    BYTE "}",10
    BYTE "layout(binding=3) uniform sampler2D terrain;",10
    BYTE "const float amplitude=.022; // grass heights span [-amplitude,+amplitude]",10
    BYTE "layout(binding=0) uniform sampler2DShadow depthMap;",10
    BYTE "layout(binding=4) uniform sampler2D skyMap;",10
    BYTE "layout(binding=1) uniform sampler2D grassMap;",10
    BYTE "layout(binding=2) uniform sampler2D characterMap;",10
    BYTE "in vec3 P,N;",10
    BYTE "in vec2 texCoord;",10
    BYTE "in vec2 pixel;",10
    BYTE "out vec4 color;",10
    BYTE "// Blend four overlapping patches with different source offsets.",10
    BYTE "// All samples stay inside the JPEG, so its edges need not match.",10
    BYTE "vec3 grassPatch(vec2 cell,vec2 local){",10
    BYTE "    vec2 h=fract(sin(mat2(127.1,311.7,269.5,183.3)*cell)*43758.54);",10
    BYTE "    return textureGrad(grassMap,.5+.38*local+.2*(h-.5),dFdx(P.xz)/6.,dFdy(P.xz)/6.).rgb;",10
    BYTE "}",10
    BYTE "vec3 grassFloor(vec2 p){",10
    BYTE "    vec2 cell=floor(p), f=fract(p);",10
    BYTE "    vec2 w=smoothstep(.32,.68,f);",10
    BYTE "    vec2 x=vec2(1,0), y=vec2(0,1);",10
    BYTE "    vec3 a=mix(grassPatch(cell,f),grassPatch(cell+x,f-x),w.x);",10
    BYTE "    vec3 b=mix(grassPatch(cell+y,f-y),grassPatch(cell+1.,f-1.),w.x);",10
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
    BYTE "    float fade=(1.-smoothstep(2.,4.,lod))*smoothstep(.06,.22,dot(v,n));",10
    BYTE "    // Limit offsets at the mesh boundary and at grazing angles.",10
    BYTE "    fade*=smoothstep(0.,.45,camera.y-max(abs(P.x),abs(P.z)));",10
    BYTE "    if(fade>0.){",10
    BYTE "        vec2 ray=v.xz/max(dot(v,n),.18);",10
    BYTE "        int steps=int(mix(24.,8.,clamp(v.y,0.,1.)));",10
    BYTE "        vec2 top=uv+ray*(amplitude/32.);",10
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
    BYTE "        hit=P+v*(amplitude*(1.-2.*t)*fade/max(dot(v,n),.18));",10
    BYTE "    }",10
    BYTE "    // Central differences give a world-space normal with Y pointing up.",10
    BYTE "    float d=1.5*exp2(lod)/float(textureSize(terrain,0).x);",10
    BYTE "    vec2 x=vec2(d,0.),z=x.yx;",10
    BYTE "    float sx=textureLod(terrain,uv-x,lod).a-textureLod(terrain,uv+x,lod).a;",10
    BYTE "    float sz=textureLod(terrain,uv-z,lod).a-textureLod(terrain,uv+z,lod).a;",10
    BYTE "    n=normalize(n+vec3(amplitude*sx,0,amplitude*sz)/(32.*d));",10
    BYTE "    return textureGrad(terrain,uv,dx,dy);",10
    BYTE "}",10
    BYTE "float visibility(float nl,vec3 hit){",10
    BYTE "    vec3 q=.5*shadowSpace(hit)+.5;",10
    BYTE "    if(any(lessThan(q,vec3(0))) || any(greaterThan(q,vec3(1)))) return 1.;",10
    BYTE "    vec2 texel=1./vec2(textureSize(depthMap,0));",10
    BYTE "    float z=q.z-max(.00008,.00042*(1.-nl));",10
    BYTE "    float sum=0.;",10
    BYTE "    for(int y=-1;y<=1;++y)",10
    BYTE "        for(int x=-1;x<=1;++x)",10
    BYTE "            sum+=texture(depthMap,vec3(q.xy+vec2(x,y)*texel,z));",10
    BYTE "    return sum/9.;",10
    BYTE "}",10
    BYTE "// Use the same world direction for sky pixels and distant terrain.",10
    BYTE "vec3 panorama(vec3 ray){",10
    BYTE "    float u=fract(.71+atan(ray.x,-ray.z)/6.2831853);",10
    BYTE "    float t=.562-atan(ray.y*2.4)*.43;",10
    BYTE "    vec3 sky=textureLod(skyMap,vec2(u,clamp(t,.001,.999)),0.).rgb;",10
    BYTE "    // Feather the two ends of the panorama at the longitude seam.",10
    BYTE "    float seam=min(u,1.-u);",10
    BYTE "    vec3 other=textureLod(skyMap,vec2(1.-u,clamp(t,.001,.999)),0.).rgb;",10
    BYTE "    sky=mix(sky,other,.5*(1.-smoothstep(0.,.012,seam)));",10
    BYTE "    return sky;",10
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
    BYTE "        // Smooth only the baked height. Keep the original grass colors sharp.",10
    BYTE "        vec2 uv=P.xz/(6.*.38);",10
    BYTE "        vec2 stepUV=dFdx(uv)+dFdy(uv);",10
    BYTE "        vec3 grass=grassFloor(uv);",10
    BYTE "        const float w[5]=float[](1.,4.,6.,4.,1.);",10
    BYTE "        float height=0.;",10
    BYTE "        for(int j=-2;j<=2;++j) for(int i=-2;i<=2;++i){",10
    BYTE "            vec3 c=grassFloor(uv+vec2(i,j)*stepUV*1.5);",10
    BYTE "            float h=smoothstep(.035,.38,dot(c,vec3(.2126,.7152,.0722)));",10
    BYTE "            height+=w[i+2]*w[j+2]*h;",10
    BYTE "        }",10
    BYTE "        color=vec4(grass,height/256.);",10
    BYTE "        return;",10
    BYTE "    }",10
    BYTE "    if(mode==4){ color=vec4(hud(),1); return; }",10
    BYTE "    if(mode==3){",10
    BYTE "        // Undo the orbit camera rotation for an equirectangular panorama.",10
    BYTE "        vec3 ray=vec3(pixel*vec2(screen.x/screen.y,1.)*tan(radians(32.5)),-1.);",10
    BYTE "        vec2 a=radians(vec2(camera.w,screen.z)), c=cos(a), s=sin(a);",10
    BYTE "        ray.yz=mat2(c.y,-s.y,s.y,c.y)*ray.yz;",10
    BYTE "        ray.xz=mat2(c.x,s.x,-s.x,c.x)*ray.xz;",10
    BYTE "        ray=normalize(ray);",10
    BYTE "        color=vec4(pow(panorama(ray),vec3(1./2.2)),1.);",10
    BYTE "        return;",10
    BYTE "    }",10
    BYTE "    vec3 n=normalize(N), v=normalize(eye()-P), hit=P;",10
    BYTE "    vec3 base;",10
    BYTE "    if(mode==2){",10
    BYTE "        vec4 grass=ground(v,n,hit);",10
    BYTE "        base=grass.rgb*vec3(1.05,1.,1.18);",10
    BYTE "        base*=.91+.09*sin(P.x*1.6+sin(P.z))+.06*cos(P.z*2.7-P.x);",10
    BYTE "    }else if(mode==6){",10
    BYTE "        base=mix(vec3(.026,.085,.012),vec3(.17,.37,.036),texCoord.x)*(.68+.48*texCoord.y);",10
    BYTE "    }else{ base=texture(characterMap,texCoord).rgb; }",10
    BYTE "    vec3 l=normalize(light);",10
    BYTE "    float nl=max(dot(n,l),0.);",10
    BYTE "    float lit=visibility(nl,hit);",10
    BYTE "    float fill=max(dot(n,normalize(vec3(-.6,.8,.5))),0.);",10
    BYTE "    vec3 ambient=vec3(.26,.29,.34)+fill*vec3(.14,.19,.26);",10
    BYTE "    float spec=pow(max(dot(n,normalize(l+v)),0.),mode==2?28.:66.);",10
    BYTE "    vec3 direct=vec3(1.,.84,.49)*lit*nl*(base+spec*(mode==1?.085:.008));",10
    BYTE "    vec3 rgb=base*ambient+direct;",10
    BYTE "    if(mode==2 || mode==6){",10
    BYTE "        float distanceToEye=length(P-eye());",10
    BYTE "        float edge=smoothstep(camera.y+24.,camera.y+150.,max(abs(P.x),abs(P.z)));",10
    BYTE "        rgb=mix(rgb,vec3(.34,.52,.21),smoothstep(9.,45.,distanceToEye)*.35);",10
    BYTE "        float haze=max(edge,smoothstep(55.,152.,distanceToEye));",10
    BYTE "        if(haze>0.) rgb=mix(rgb,panorama(-v),haze);",10
    BYTE "        // Signed distance to the same square used by the movement clamp.",10
    BYTE "        float d=camera.x-max(abs(P.x),abs(P.z));",10
    BYTE "        float aa=clamp(fwidth(d),.008,2.);",10
    BYTE "        float nearEdge=1.-smoothstep(0.,6.,camera.x-max(abs(actor.x),abs(actor.y)));",10
    BYTE "        vec3 paint=mix(vec3(1.,.72,.085),vec3(1.,.145,.018),nearEdge);",10
    BYTE "        float width=max(.145,.65*aa);",10
    BYTE "        float line=1.-smoothstep(width-.5*aa,width+.5*aa,abs(d));",10
    BYTE "        float guide=1.-smoothstep(.035,.035+aa,abs(d-.52));",10
    BYTE "        float along=abs(P.x)>abs(P.z)?P.z:P.x;",10
    BYTE "        guide*=step(.45,fract(along*.5))*(1.-smoothstep(.05,.4,aa));",10
    BYTE "        vec3 unmarked=rgb;",10
    BYTE "        rgb*=1.-.52*smoothstep(-.1,.3,-d)*(1.-edge);",10
    BYTE "        rgb+=paint*nearEdge*.32*exp(-abs(d)*3.);",10
    BYTE "        rgb=mix(unmarked,mix(rgb,paint,max(line,guide)),boundaryFade(P.xz));",10
    BYTE "    }",10
    BYTE "    color=vec4(pow(rgb,vec3(1./2.2)),1.);",10
    BYTE "}",10
    BYTE 0
bg REAL4 0.045,0.065,0.105
offsetScale REAL4 1.4
.data?
ALIGN 8
pGenVertexArrays QWORD ?
pBindBufferBase QWORD ?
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
vbo DWORD ?
fbo DWORD ?
depthTexture DWORD ?
programID DWORD ?
sampleStart QWORD ?
frameCount DWORD ?
fps REAL4 ?


.code
; The temporary Windows context only resolves the core context factory.
include terrain_physics.inc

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

    ; Both render passes index the same immutable pose buffer using gl_VertexID.
    mov ecx, 1
    lea rdx, emptyVAO
    call pGenVertexArrays
    mov ecx, emptyVAO
    call pBindVertexArray
    mov ecx, 1
    lea rdx, vbo
    call pGenBuffers
    mov ecx, 90D2h             ; GL_SHADER_STORAGE_BUFFER
    mov edx, vbo
    call pBindBuffer
    mov ecx, 90D2h
    mov edx, CACHE_BYTES
    lea r8, poseCache
    mov r9d, 88E4h
    call pBufferData
    mov ecx, 90D2h
    xor edx, edx
    mov r8d, vbo
    call pBindBufferBase

    ; Share the CPU height samples with both the field and the grass.
    call buildHeights
    mov ecx, 1
    lea rdx, heightBuffer
    call pGenBuffers
    mov ecx, 90D2h
    mov edx, heightBuffer
    call pBindBuffer
    mov ecx, 90D2h
    mov edx, SIZEOF heights
    lea r8, heights
    mov r9d, 88E4h
    call pBufferData
    mov ecx, 90D2h
    mov edx, 1
    mov r8d, heightBuffer
    call pBindBufferBase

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
; Decode color maps using the same executable-relative directory as the pose cache.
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
skyName BYTE "data\alpine_sky.png",0
skyError BYTE "Could not load data\alpine_sky.png.",0
grassName BYTE "data\grass.png",0
characterName BYTE "data\Character\Textures\main_texture.png",0
characterError BYTE "Could not load or upload data\Character\Textures\main_texture.png beside the executable.",0
bakeError BYTE "Could not create the grass height field.",0
grassError BYTE "Could not load or upload data\grass.png beside the executable.",0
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

    ; Units 1 and 2 hold grass and character. Unit 0 holds the shadow map.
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
    ; Resolve the asset relative to third_person_terrain.exe, independent of CMD's directory.
    xor ecx, ecx
    lea rdx, filePath
    mov r8d, SIZEOF filePath - SIZEOF characterName
    call GetModuleFileNameA
    cmp eax, SIZEOF filePath - SIZEOF characterName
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
    lea rcx, poseCache
    mov edx, CACHE_BYTES
    mov r8d, 1
    mov r9, rax
    call fread
    mov [rsp+32], eax
    mov rcx, streamPtr
    call fclose
    cmp DWORD PTR [rsp+32], 1
    jne noFile
    cmp DWORD PTR poseCache, CORNERS
    jne noFile
    cmp DWORD PTR poseCache[4], POINTS
    jne noFile
    cmp DWORD PTR poseCache[8], FRAMES
    jne noFile
    mov eax, 1
    jmp loadDone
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
    call resolveContacts
    mov ecx, 7
    movss xmm1, modelY
    movss xmm2, floorY
    movss xmm3, boomLength
    call pUniform3f
    mov ecx, 5
    movss xmm1, playerX
    movss xmm2, playerZ
    movss xmm3, faceX
    mov eax, DWORD PTR faceZ
    mov [rsp+32], eax
    call pUniform4f
    mov ecx, 6
    cvtsi2ss xmm1, clipID
    cvtsi2ss xmm2, clipAge
    cvtsi2ss xmm3, oldClip
    cvtsi2ss xmm0, oldAge
    movss DWORD PTR [rsp+32], xmm0
    call pUniform4f
    mov ecx, 2
    movss xmm1, sunDirection
    movss xmm2, sunDirection[4]
    movss xmm3, sunDirection[8]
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
    movss xmm1, limitHigh     ; camera.x is the playable half width
    movss xmm2, fieldExtent   ; camera.y is the ground half width
    xorps xmm3, xmm3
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
; Bake the original four-patch grass blend once. Unit 3 stores linear RGB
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
    mov r9d, FIELD_SIZE
    mov DWORD PTR [rsp+32], FIELD_SIZE
    mov DWORD PTR [rsp+40], 0
    mov DWORD PTR [rsp+48], 1908h
    mov DWORD PTR [rsp+56], 1401h
    mov QWORD PTR [rsp+64], 0
    call glTexImage2D
    mov ecx, 0DE1h
    mov edx, 2802h
    mov r8d, 8370h              ; GL_MIRRORED_REPEAT keeps the 32-unit grass scale
    call glTexParameteri
    mov ecx, 0DE1h
    mov edx, 2803h
    mov r8d, 8370h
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
    mov r8d, FIELD_SIZE
    mov r9d, FIELD_SIZE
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
    ; Light pass: only the character casts shadows. Avoid texture feedback.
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
    mov ecx, emptyVAO
    call pBindVertexArray
    renderBatch 0, 4, CORNERS
    mov ecx, 8037h
    call glDisable

    ; Camera pass: sample the completed map for both the character and floor.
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
    renderBatch 1, 4, CORNERS
    mov ecx, emptyVAO
    call pBindVertexArray
    mov ecx, 4
    mov edx, reliefOn
    call pUniform1i
    renderBatch 2, 5, <1284 * 640> ; one connected strip across the grid
    renderBatch 6, 4, 360000     ; 200 x 200 clumps, 3 blades each
    renderBatch 3, 5, 4          ; panoramic sky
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
    movss destination, xmm0
ENDM

updatePlayer PROC
    sub rsp, 40
    call milliseconds
    mov rcx, rax
    sub rax, lastTick
    mov lastTick, rcx
    cmp rax, 100
    jbe elapsed
    mov eax, 100
elapsed:
    mov deltaMS, eax
    add clipAge, eax
    add oldAge, eax
    cmp captured, 0
    je stationary
    readAxis 'W', 'S', ahead
    readAxis 'D', 'A', sideways
    mov ecx, 10h                 ; VK_SHIFT
    call GetAsyncKeyState
    movss xmm0, ahead
    movss xmm1, sideways
    mulss xmm0, xmm0
    mulss xmm1, xmm1
    addss xmm0, xmm1
    xorps xmm1, xmm1
    comiss xmm0, xmm1
    je stationary
    sqrtss xmm0, xmm0
    ; Rotate the normalized input by the orbit yaw. Pitch never affects travel.
    fld yaw
    fmul radians
    fsincos
    fstp DWORD PTR [rsp+32]
    fstp DWORD PTR [rsp+36]
    movss xmm1, DWORD PTR [rsp+36]
    mulss xmm1, ahead
    movss xmm2, DWORD PTR [rsp+32]
    mulss xmm2, sideways
    addss xmm1, xmm2
    divss xmm1, xmm0
    movss faceX, xmm1
    movss xmm2, DWORD PTR [rsp+36]
    mulss xmm2, sideways
    movss xmm3, DWORD PTR [rsp+32]
    mulss xmm3, ahead
    subss xmm2, xmm3
    divss xmm2, xmm0
    movss faceZ, xmm2
    mov ecx, 1
    cvtsi2ss xmm0, deltaMS
    mulss xmm0, speed
    test ax, 8000h
    jz advance
    mov ecx, 2
    mulss xmm0, runScale
advance:
    mulss xmm1, xmm0
    mulss xmm2, xmm0
    addss xmm1, playerX
    addss xmm2, playerZ
    minss xmm1, limitHigh
    maxss xmm1, limitLow
    minss xmm2, limitHigh
    maxss xmm2, limitLow
    movss playerX, xmm1
    movss playerZ, xmm2
    jmp selectClip
stationary:
    xor ecx, ecx
selectClip:
    ; Finish the landing pose before resuming the locomotion cycle.
    mov eax, jumpRequest
    mov jumpRequest, 0
    cmp clipID, 3
    jne canJump
    cmp airborne, 0
    jne playerDone
    cmp clipAge, 1140
    jb playerDone
    jmp switchClip
canJump:
    test eax, eax
    jz switchClip
    mov ecx, 3
switchClip:
    cmp ecx, clipID
    je playerDone
    mov eax, clipID
    mov oldClip, eax
    mov eax, clipAge
    mov oldAge, eax
    mov clipID, ecx
    mov clipAge, 0
playerDone:
    add rsp, 40
    ret
updatePlayer ENDP

windowProc PROC
    cmp edx, 0FFh              ; WM_INPUT
    je mouseMotion
    cmp edx, 201h              ; left click resumes
    je grab
    cmp edx, 8                 ; WM_KILLFOCUS
    je releaseMouse
    cmp edx, 100h              ; WM_KEYDOWN
    jne checkPaint
    cmp r8d, 32
    jne checkRelief
    test r9d, 40000000h
    jnz toggleDone
    cmp captured, 0
    je toggleDone
    mov jumpRequest, 1
    jmp toggleDone
checkRelief:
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
    lea rcx, skyName
    mov edx, 84C4h
    call loadColorMap
    test eax, eax
    jnz skyReady
    lea rdx, skyError
    jmp mapFailed
skyReady:
    lea rcx, grassName
    mov edx, 84C1h
    call loadColorMap
    test eax, eax
    jz grassFailed
    lea rcx, characterName
    mov edx, 84C2h
    call loadColorMap
    test eax, eax
    jnz textureReady
    lea rdx, characterError
    jmp mapFailed
grassFailed:
    lea rdx, grassError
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
    call updatePlayer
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
