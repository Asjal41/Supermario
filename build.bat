@echo off
REM Is file ko DOSBox ke ANDAR mat chalayein. Windows mein double-click karein ya CMD mein chalayein.
setlocal
where nasm >nul 2>nul
if errorlevel 1 (
    echo NASM nahi mila. NASM install karein aur PATH mein add karein: https://www.nasm.us
    echo Ya phir ready-made supermario.com direct DOSBox mein chalayein.
    pause
    exit /b 1
)
nasm -f bin main.asm -o supermario.com
if errorlevel 1 (
    echo Build failed. Upar NASM ke errors check karein.
    pause
    exit /b 1
)
echo Build successful: supermario.com
pause
endlocal
