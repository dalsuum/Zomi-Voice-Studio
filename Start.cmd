@echo off
setlocal
cd /d "%~dp0"
if exist ".reader\Scripts\python.exe" goto install
py -3.12 -m venv .reader || python -m venv .reader || goto fail
:install
set "PY=.reader\Scripts\python.exe"
if exist ".reader\ready-studio2" goto run
echo Installing dependencies for the local CPU reader...
"%PY%" -m pip install --upgrade pip || goto fail
"%PY%" -m pip install torch==2.8.0 --index-url https://download.pytorch.org/whl/cpu || goto fail
"%PY%" -m pip install -r requirements.txt || goto fail
echo ready > ".reader\ready-studio2"
:run
"%PY%" -u app.py
if errorlevel 1 goto fail
exit /b 0
:fail
echo Check the error above. Use 64-bit Python 3.12 and an internet connection.
pause
exit /b 1
