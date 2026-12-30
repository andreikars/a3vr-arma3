@echo off
title A3VR Stereo (side by side) - Arma 3 2.12 legacy install
rem Runs the game from "D:\Arma 3\Arma 3" directly with -mod=<this folder>.
rem For maximum sharpness add -StereoPreset Ultra to the powershell line below.
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\launch-a3vr.ps1" -Stereo -GameDirectory "D:\Arma 3\Arma 3"
if errorlevel 1 pause
