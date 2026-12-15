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
ml64 /c textured_shadowing.asm || exit /b 1
link textured_shadowing.obj /subsystem:windows /entry:main || exit /b 1
