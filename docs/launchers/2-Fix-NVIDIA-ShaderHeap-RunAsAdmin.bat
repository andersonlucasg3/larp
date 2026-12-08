@echo off
setlocal
title Larp - Step 2: Fix NVIDIA Shader Heap (Run as Administrator)
set "LARP_ROOT=%~dp0"
if "%LARP_ROOT:~-1%"=="\" set "LARP_ROOT=%LARP_ROOT:~0,-1%"

net session >nul 2>&1
if errorlevel 1 (
    echo Requesting Administrator privileges...
    PowerShell -NoProfile -Command "Start-Process -Verb RunAs -FilePath '%~f0'"
    exit /b
)

echo ====================================================================
echo  STEP 2: Set NVIDIA Driver Shader Heap for larp.exe (prevents 0x887A0005)
echo ====================================================================
echo.
echo  The heap is sized from the GPU VRAM:
echo    2048 MiB - 12 GB+ VRAM (RTX 3060 12GB, 4070/4080/4090, 5070/5080/5090)
echo    1024 MiB -  8-10 GB VRAM (RTX 3070, 3080 10GB, 4060/4060 Ti 8GB)
echo.
echo Applying NVIDIA profile to "%LARP_ROOT%\bin\larp.exe"...
"%LARP_ROOT%\bin\larp.exe" nv-profile --auto
echo.
echo Verifying current status:
"%LARP_ROOT%\bin\larp.exe" nv-profile
echo.
echo Done! Now launch one of the Play .bat files normally (NOT as administrator).
echo.
pause