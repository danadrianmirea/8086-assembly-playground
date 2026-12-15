@echo off
setlocal
if /i "%VSCMD_ARG_TGT_ARCH%"=="x64" goto build

set "vswhere=%ProgramFiles(x86)%\Microsoft Visual Studio\Installer\vswhere.exe"
for /f "usebackq delims=" %%i in (`"%vswhere%" -latest -products * -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath`) do set "vsroot=%%i"
if not defined vsroot (
    echo Visual Studio C++ x64 Build Tools not found.
    exit /b 1
)
call "%vsroot%\VC\Auxiliary\Build\vcvars64.bat" || exit /b 1

:build
cd /d "%~dp0" || exit /b 1
if /i "%~1"=="rebake" goto bake
if exist "data\character_poses.bin" goto assemble
:bake
set "blender=%ProgramFiles%\Blender Foundation\Blender 4.2\blender.exe"
if not exist "%blender%" set "blender=blender.exe"
"%blender%" -b --factory-startup --disable-autoexec --python-exit-code 1 -P bake_character.py || exit /b 1
:assemble
ml64 /c third_person_terrain.asm || exit /b 1
link third_person_terrain.obj /subsystem:windows /entry:main || exit /b 1
