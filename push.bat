@echo off
cd /d C:\Users\SM\myblog
echo ===== CHANGES =====
git status --short
echo.
set /p msg=Commit message (empty=timestamp): 
if "%msg%"=="" set msg=auto: %date% %time%
set /p ans=Upload these changes? [Y/N]: 
if /I not "%ans%"=="Y" goto cancel
git add -A
git commit -m "%msg%"
git push
echo Done.
pause
exit /b
:cancel
echo Cancelled. Nothing uploaded.
pause
