@echo off
setlocal
cd /d "%~dp0"
call build.bat /portable || exit /b 1
if not exist Release mkdir Release
set "ZIP=Release\ONLYSN-STUDIO-portable.zip"
if exist "%ZIP%" del "%ZIP%"
copy /y LICENSE "dist\ONLYSN-STUDIO\LICENSE" >nul
copy /y README.md "dist\ONLYSN-STUDIO\README.md" >nul
powershell -NoProfile -Command "Compress-Archive -Path 'dist\ONLYSN-STUDIO\*' -DestinationPath '%ZIP%' -Force" || exit /b 1
echo === Da tao %ZIP% ===
