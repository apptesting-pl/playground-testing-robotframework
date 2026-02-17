@echo off
set PATH=C:\Program Files\nodejs;C:\Program Files\nodejs\;%PATH%
cd C:\TESTING_PROJECTS\Python\playground-testing-robotframework
call .venv\Scripts\activate.bat
rfbrowser init
pause
