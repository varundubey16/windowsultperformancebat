```bat
@echo off
title ultimate performance var
color 05
:: check admin
net session >nul 2>&1
if %errorlevel% neq 0 (
echo Run as admin first!!!!!!
pause
exit
)
echo.
echo adding in Ultimate performance plan............
echo.
powercfg -duplicatescheme e9a42b02-d5df-448d-aa00-03f14749eb61
echo.
::
echo Trying to activate it...
powercfg -setactive e9a42b02-d5df-448d-aa00-03f14749eb61
if %errorlevel% neq 0 (
    echo.
    echo Something went wrong, maybe your windows build doesnt support it.
    pause
    exit
)
echo.
echo Ultimate Performance activated!
echo check in power option in control panel!
echo.
pause
```