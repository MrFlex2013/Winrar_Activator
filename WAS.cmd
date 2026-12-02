@echo off
setlocal

:: Elevate to Administrator if needed
net file >nul 2>&1 || (
    powershell -NoProfile -Command "Start-Process cmd -ArgumentList '/c \"\"%~f0\" %*\"' -Verb RunAs"
    exit /b
)
cd /d "%~dp0"

title WinRAR Activator
mode con: cols=76 lines=24
cls
echo WinRAR Activator
echo.

:: Locate WinRAR
set "rar_dir="
if exist "%ProgramFiles%\WinRAR\WinRAR.exe" set "rar_dir=%ProgramFiles%\WinRAR"
if not defined rar_dir if exist "%ProgramFiles(x86)%\WinRAR\WinRAR.exe" set "rar_dir=%ProgramFiles(x86)%\WinRAR"

if not defined rar_dir (
    echo [-] WinRAR was not found in default directories.
    pause
    exit /b 1
)
echo [+] Found WinRAR in "%rar_dir%"

:: Remove existing key if present
if exist "%rar_dir%\rarreg.key" del /f /q "%rar_dir%\rarreg.key" >nul

:: Write license key
(
    echo RAR registration data
    echo WinRAR
    echo Unlimited Company License
    echo UID=4b914fb772c8376bf571
    echo 6412212250f5711ad072cf351cfa39e2851192daf8a362681bbb1d
    echo cd48da1d14d995f0bbf960fce6cb5ffde62890079861be57638717
    echo 7131ced835ed65cc743d9777f2ea71a8e32c7e593cf66794343565
    echo b41bcf56929486b8bcdac33d50ecf773996052598f1f556defffbd
    echo 982fbe71e93df6b6346c37a3890f3c7edc65d7f5455470d13d1190
    echo 6e6fb824bcf25f155547b5fc41901ad58c0992f570be1cf5608ba9
    echo aef69d48c864bcd72d15163897773d314187f6a9af350808719796
) > "%rar_dir%\rarreg.key"

echo [+] Registration complete.
timeout /t 2 /nobreak >nul
exit /b 0