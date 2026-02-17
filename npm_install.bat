@echo off
set PATH=C:\Program Files\nodejs;C:\Program Files\nodejs\;%PATH%
cd C:\TESTING_PROJECTS\Python\playground-testing-robotframework\.venv\Lib\site-packages\Browser\wrapper
npm install
echo.
echo npm install completed with exit code: %errorlevel%
pause
