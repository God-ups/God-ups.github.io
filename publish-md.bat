@echo off
cd /d C:\Users\SM\myblog
echo ===== Visibility =====
echo   [P] Public  - everyone can read
echo   [R] Private - only you (requires Cloudflare Access on /private/*)
set /p vis=Choose [P/R]:
if /I "%vis%"=="P" (
  set "dest=content\posts"
  set "imgdir=static\images"
  set "prefix=/images"
) else if /I "%vis%"=="R" (
  set "dest=content\private"
  set "imgdir=static\images\private"
  set "prefix=/images/private"
) else (
  echo Invalid choice. Nothing copied.
  pause
  exit /b
)
set /p slug=Article slug (english lowercase, e.g. can-basic):
set /p src=Source .md path (quoted if spaces):
if not exist "%dest%" mkdir "%dest%"
if not exist "%imgdir%\%slug%" mkdir "%imgdir%\%slug%"
copy /Y "%src%" "%dest%\%slug%.md" >nul 2>&1
if errorlevel 1 (
  echo COPY FAILED. Use an ASCII source path or Git Bash cp.
  pause
  exit /b 1
)
echo.
echo Copied to : %dest%\%slug%.md
echo Img folder: %imgdir%\%slug%
echo Link prefix: %prefix%/%slug%/
echo.
echo Next: add front matter (title/date/draft:false/tags), paste image links, then run push.bat
pause
