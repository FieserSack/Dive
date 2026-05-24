# Dive — Godot per CLI starten
# Nutzung:
#   .\run-game.ps1           Spiel starten (Debug)
#   .\run-game.ps1 -Editor   Editor öffnen
#
# Falls „Ausführung von Skripts deaktiviert“: run-game.bat verwenden
# oder: powershell -ExecutionPolicy Bypass -File .\run-game.ps1

param(
	[switch]$Editor
)

$ErrorActionPreference = "Stop"

$GodotDir = "C:\Program Files\Godot_v4.6.3"
$ProjectRoot = $PSScriptRoot

$GodotExe = @(
	Join-Path $GodotDir "Godot_v4.6.3-stable_win64.exe"
	Join-Path $GodotDir "Godot.exe"
) | Where-Object { Test-Path $_ } | Select-Object -First 1

if (-not $GodotExe) {
	Write-Error "Godot nicht gefunden unter '$GodotDir'. Erwartet: Godot_v4.6.3-stable_win64.exe"
	exit 1
}

$args = @("--path", $ProjectRoot)
if ($Editor) {
	$args = @("--editor") + $args
}

Write-Host "Starte Dive mit: $GodotExe"
& $GodotExe @args
