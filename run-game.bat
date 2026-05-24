@echo off
REM Dive — Spiel starten (Doppelklick oder CMD, keine PowerShell-Policy nötig)
REM Editor: run-game.bat -Editor

setlocal
set "GODOT_DIR=C:\Program Files\Godot_v4.6.3"
set "GODOT_EXE=%GODOT_DIR%\Godot_v4.6.3-stable_win64.exe"
if not exist "%GODOT_EXE%" set "GODOT_EXE=%GODOT_DIR%\Godot.exe"
if not exist "%GODOT_EXE%" (
	echo Godot nicht gefunden unter "%GODOT_DIR%"
	exit /b 1
)

cd /d "%~dp0"

if /I "%~1"=="-Editor" (
	echo Starte Dive-Editor ...
	"%GODOT_EXE%" --editor --path "%CD%"
) else (
	echo Starte Dive ...
	"%GODOT_EXE%" --path "%CD%"
)

endlocal
