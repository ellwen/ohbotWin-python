@echo off
REM ============================================================
REM  ohbotWin - Windows installation script
REM
REM  Installs the ohbotWin Python library and its dependencies
REM  (pyserial, comtypes, lxml) from this local repository.
REM
REM  Usage:
REM    Double-click this file, or run it from a Command Prompt:
REM        install.bat
REM ============================================================

setlocal enabledelayedexpansion

echo.
echo === ohbotWin installer ===
echo.

REM --- Locate a Python interpreter -----------------------------------------
set "PYTHON="
where py >nul 2>&1
if %errorlevel% equ 0 (
    set "PYTHON=py -3"
) else (
    where python >nul 2>&1
    if %errorlevel% equ 0 (
        set "PYTHON=python"
    )
)

if not defined PYTHON (
    echo [ERROR] Python was not found on your PATH.
    echo         Install Python 3 from https://www.python.org/downloads/
    echo         and tick "Add Python to PATH" during installation.
    echo.
    pause
    exit /b 1
)

echo Using Python: %PYTHON%
%PYTHON% --version
echo.

REM --- Make sure pip is available ------------------------------------------
%PYTHON% -m pip --version >nul 2>&1
if %errorlevel% neq 0 (
    echo pip not found, attempting to bootstrap it...
    %PYTHON% -m ensurepip --upgrade
    if !errorlevel! neq 0 (
        echo [ERROR] Could not set up pip. Please install pip and try again.
        pause
        exit /b 1
    )
)

REM --- Upgrade pip then install this package --------------------------------
echo Upgrading pip...
%PYTHON% -m pip install --upgrade pip

echo.
echo Installing ohbotWin and dependencies (pyserial, comtypes, lxml)...
%PYTHON% -m pip install --upgrade "%~dp0."
if %errorlevel% neq 0 (
    echo.
    echo [ERROR] Installation failed. See the messages above for details.
    pause
    exit /b 1
)

echo.
echo === Installation complete ===
echo You can now "import ohbotWin" in your Python programs.
echo See the examples folder to get started.
echo.
pause
endlocal
