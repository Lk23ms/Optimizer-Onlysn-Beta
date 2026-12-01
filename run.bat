@echo off
cd /d "%~dp0"
if not exist .venv\Scripts\python.exe (echo Chay setup.bat truoc. & exit /b 1)
if not exist build\runtime\backend\Onlysn.Backend.exe (echo Chay build.bat truoc. & exit /b 1)
.venv\Scripts\python frontend\main.py
