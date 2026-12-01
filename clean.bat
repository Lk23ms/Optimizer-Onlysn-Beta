@echo off
cd /d "%~dp0"
rem Chi xoa build artifacts. Khong dong vao source, settings, backup (%ProgramData%\ONLYSN STUDIO).
for %%d in (build dist Release backend\Rust\onlysn-net\target backend\CSharp\Onlysn.Backend\bin backend\CSharp\Onlysn.Backend\obj) do if exist "%%d" rmdir /s /q "%%d"
for /d /r %%d in (__pycache__) do if exist "%%d" rmdir /s /q "%%d"
echo Da don build artifacts.
