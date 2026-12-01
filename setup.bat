@echo off
setlocal EnableDelayedExpansion
cd /d "%~dp0"
echo === ONLYSN STUDIO: setup ===
ver | findstr /i "10\.0\." >nul || (echo [LOI] Can Windows 10/11 x64. & exit /b 1)
set "PY="
where py >nul 2>&1 && set "PY=py -3"
if not defined PY where python >nul 2>&1 && set "PY=python"
if not defined PY (
  echo [THIEU] Python 3.10+.
  call :offer Python.Python.3.12 || exit /b 1
  echo Hay dong cua so nay, mo lai CMD moi va chay lai setup.bat. & exit /b 2
)
%PY% -c "import sys;sys.exit(0 if sys.version_info>=(3,10) else 1)" || (echo [LOI] Can Python >= 3.10 & exit /b 1)
where dotnet >nul 2>&1 || (
  echo [THIEU] .NET SDK 10.
  call :offer Microsoft.DotNet.SDK.10 || exit /b 1
  echo Dong CMD, mo lai va chay lai setup.bat. & exit /b 2
)
for /f %%v in ('dotnet --version') do set "DN=%%v"
echo .NET SDK: !DN!
where cargo >nul 2>&1 || (
  echo [THIEU] Rust/Cargo.
  call :offer Rustlang.Rustup || exit /b 1
  echo Dong CMD, mo lai, chay "rustup default stable" roi chay lai setup.bat. & exit /b 2
)
if not exist .venv ( %PY% -m venv .venv || exit /b 1 )
.venv\Scripts\python -m pip install --disable-pip-version-check -q -r requirements.txt || (echo [LOI] pip install that bai & exit /b 1)
echo === setup OK. Tiep theo: build.bat ===
exit /b 0

:offer
where winget >nul 2>&1 || (echo Khong co winget. Hay cai thu cong %1 roi chay lai. & exit /b 1)
set /p A="Cai %1 bang winget? (y/N) "
if /i not "!A!"=="y" exit /b 1
winget install --id %1 -e --accept-package-agreements --accept-source-agreements
exit /b %errorlevel%
