@echo off
cd /d "%~dp0"
if not exist "Add-ons" (echo Add-ons folder missing. Unzip BOTH zips into this same folder first. & pause & exit /b 1)
git init
git add -A
git commit -m "add dbd images"
git branch -M main
git remote remove origin 2>nul
git remote add origin https://github.com/neziah151/dbd-assets.git
git push -u origin main
pause
