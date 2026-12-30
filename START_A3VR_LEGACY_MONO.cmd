@echo off
title A3VR comfort mono - Arma 3 2.12 legacy install
rem Fallback: one comfortable virtual screen instead of side-by-side stereo.
rem Runs the game from "D:\Arma 3\Arma 3" directly with -mod=<this folder>.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\launch-a3vr.ps1" -GameDirectory "D:\Arma 3\Arma 3"
if errorlevel 1 pause
