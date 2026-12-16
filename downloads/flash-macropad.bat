@echo off
setlocal
title Flash De-socko MacroPad
rem Flashes a FULL image at 0x0. Drag a .bin onto this file, or put it in the same folder:
rem   MacroPad-v*-classic-full.bin for the classic ESP32, MacroPad-v*-s3-full.bin for the ESP32-S3.
rem The chip is detected automatically; flashing the other board's file is refused by esptool.
set "BIN="
if not "%~1"=="" set "BIN=%~f1"
if "%BIN%"=="" for %%F in ("%~dp0MacroPad-*-full.bin") do set "BIN=%%~fF"
echo.
echo  Flashing: %BIN%
echo  Plug the board into this PC by USB (on an ESP32-S3 use the COM/UART port).
echo  If it can't connect, hold BOOT on the board.
echo.
if "%BIN%"=="" ( echo  ERROR: no MacroPad-*-full.bin found. Drag the firmware file onto this script. & goto end )
if not exist "%BIN%" ( echo  ERROR: firmware file not found. & goto end )

set "PIO_PY=%USERPROFILE%\.platformio\penv\Scripts\python.exe"
set "PIO_ESPTOOL=%USERPROFILE%\.platformio\packages\tool-esptoolpy\esptool.py"

if exist "%PIO_ESPTOOL%" if exist "%PIO_PY%" goto use_pio
"%PIO_PY%" -m esptool version >nul 2>nul && goto use_pio_module
py -m esptool version >nul 2>nul && goto use_py
python -m esptool version >nul 2>nul && goto use_python
if exist "%PIO_PY%" (
  echo  Installing esptool into PlatformIO's Python...
  "%PIO_PY%" -m pip install -q esptool && goto use_pio_module
)
echo  ERROR: esptool not found. Install Python, then run: py -m pip install esptool
goto end

:use_pio
"%PIO_PY%" "%PIO_ESPTOOL%" --chip auto --baud 460800 write_flash 0x0 "%BIN%"
goto result
:use_pio_module
"%PIO_PY%" -m esptool --chip auto --baud 460800 write_flash 0x0 "%BIN%"
goto result
:use_py
py -m esptool --chip auto --baud 460800 write_flash 0x0 "%BIN%"
goto result
:use_python
python -m esptool --chip auto --baud 460800 write_flash 0x0 "%BIN%"
goto result

:result
if errorlevel 1 (
  echo.
  echo  FLASH FAILED. Check the USB cable carries data, close any serial monitor,
  echo  then hold BOOT on the ESP32 and run this again.
) else (
  echo.
  echo  DONE. The MacroPad has restarted with the new firmware.
)
:end
echo.
pause
