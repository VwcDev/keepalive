@echo off
setlocal EnableExtensions

:: keepalive.cmd "<program>" [args...]
:: Runs any program and starts it again whenever it exits or
:: crashes. Works for bots, game servers, node apps, anything.
:: Every start/stop is written to keepalive.log.
::
::   keepalive "C:\bots\mybot\start.bat"
::   keepalive node index.js
::   keepalive "C:\servers\mc\run.bat" nogui
::
:: env options:  set KA_DELAY=5   (seconds between restarts)

if "%~1"=="" (
    echo usage: %~n0 "<program>" [args...]
    exit /b 1
)
if not defined KA_DELAY set "KA_DELAY=5"
set "LOG=%~dp0keepalive.log"
set /a runs=0

title keepalive: %~nx1

:loop
set /a runs+=1
echo [%date% %time:~0,8%] start #%runs%: %*
>>"%LOG%" echo [%date% %time:~0,8%] start #%runs%: %*
call %*
set "rc=%errorlevel%"
echo [%date% %time:~0,8%] exited with %rc% - restarting in %KA_DELAY%s ^(ctrl+c to stop^)
>>"%LOG%" echo [%date% %time:~0,8%] exit %rc%
timeout /t %KA_DELAY% >nul
goto loop
