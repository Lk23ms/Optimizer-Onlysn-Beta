@echo off
setlocal
cd /d "%~dp0"
set "PYX=.venv\Scripts\python.exe"
if not exist %PYX% set "PYX=python"
set FAIL=0
echo [1/6] Cau truc project
%PYX% scripts\check_project.py || set FAIL=1
echo [2/6] Unit tests Python
pushd tests && %PYX% -W ignore -m unittest discover -p "test_*.py" && popd || (popd & set FAIL=1)
echo [3/6] Rust tests
cargo test --manifest-path backend\Rust\onlysn-net\Cargo.toml -q || set FAIL=1
echo [4/6] dotnet build (kiem tra bien dich)
dotnet build backend\CSharp\Onlysn.Backend\Onlysn.Backend.csproj -c Release --nologo -v q || set FAIL=1
echo [5/6] Cu phap Python
%PYX% -m compileall -q frontend scripts || set FAIL=1
echo [6/6] IPC smoke (can build.bat truoc)
%PYX% scripts\smoke_ipc.py || set FAIL=1
if %FAIL%==0 (echo === CHECK OK ===) else (echo === CHECK CO LOI ===)
exit /b %FAIL%
