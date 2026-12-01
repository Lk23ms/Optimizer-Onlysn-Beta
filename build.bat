@echo off
setlocal
cd /d "%~dp0"
rem Usage: build.bat [/portable]   (/portable = them buoc dong goi PyInstaller vao dist\ONLYSN-STUDIO)
set "RT=build\runtime"
if not exist "%RT%\backend" mkdir "%RT%\backend"
echo [1/4] C# backend (Release, win-x64, single-file, self-contained)
dotnet publish backend\CSharp\Onlysn.Backend\Onlysn.Backend.csproj -c Release -r win-x64 --self-contained true -p:PublishSingleFile=true -p:DebugType=none -o "%RT%\backend" --nologo -v q || (echo [LOI] dotnet publish & exit /b 1)
echo [2/4] Rust onlysn-net (release)
cargo build --release --manifest-path backend\Rust\onlysn-net\Cargo.toml || (echo [LOI] cargo build & exit /b 1)
copy /y backend\Rust\onlysn-net\target\release\onlysn-net.exe "%RT%\backend\" >nul || exit /b 1
echo [3/4] Config
xcopy /y /i /q config "%RT%\config" >nul || exit /b 1
echo [4/4] Kiem tra ket qua
if not exist "%RT%\backend\Onlysn.Backend.exe" (echo [LOI] thieu Onlysn.Backend.exe & exit /b 1)
if not exist "%RT%\backend\onlysn-net.exe" (echo [LOI] thieu onlysn-net.exe & exit /b 1)
if /i "%~1"=="/portable" (
  echo [+] PyInstaller portable
  .venv\Scripts\pyinstaller --noconfirm --clean --windowed --name ONLYSN-STUDIO --paths frontend --distpath dist --workpath build\pyi --specpath build\pyi frontend\main.py || (echo [LOI] pyinstaller & exit /b 1)
  xcopy /y /i /q /e "%RT%\backend" "dist\ONLYSN-STUDIO\backend\" >nul
  xcopy /y /i /q /e "%RT%\config" "dist\ONLYSN-STUDIO\config\" >nul
  echo Portable: dist\ONLYSN-STUDIO\ONLYSN-STUDIO.exe
)
echo === build OK ===
