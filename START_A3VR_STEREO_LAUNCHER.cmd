@echo off
title A3VR Stereo (side by side) - Arma 3 Launcher
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\launch-a3vr.ps1" -Stereo -UseArmaLauncher
if errorlevel 1 pause
