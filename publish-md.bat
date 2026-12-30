@echo off
echo ===== Visibility =====
echo   [P] Public  - everyone can read    (God-ups.github.io)
echo   [R] Private - only you             (myblog-src + Cloudflare Access)
set /p vis=Choose [P/R]:
if /I "%vis%"=="P" (
  set "root=C:\Users\SM\myblog"
  set "dest=content\posts"
  set "imgdir=static\images"
  set "prefix=/images"
  set "pushbat=C:\Users\SM\myblog\push.bat"
) else if /I "%vis%"=="R" (
  set "root=C:\Users\SM\myblog-src"
  set "dest=content\private"
  set "imgdir=static\images\private"
  set "prefix=/images/private"
  set "pushbat=C:\Users\SM\myblog-src\push.bat"
) else (
  echo Invalid choice. Nothing copied.
  pause
  exit /b
)
set /p slug=Article slug (english lowercase, e.g. can-basic):
if "%slug%"=="" (
  echo Slug is required. Nothing copied.
  pause
  exit /b 1
)
set /p src=Source .md path (quoted if spaces):
if not exist "%root%\%dest%" mkdir "%root%\%dest%"
if not exist "%root%\%imgdir%\%slug%" mkdir "%root%\%imgdir%\%slug%"
copy /Y "%src%" "%root%\%dest%\%slug%.md" >nul 2>&1
if errorlevel 1 (
  echo COPY FAILED. Use an ASCII source path or Git Bash cp.
  pause
  exit /b 1
)
echo.
echo Copied to : %root%\%dest%\%slug%.md
echo Img folder: %root%\%imgdir%\%slug%
echo Link prefix: %prefix%/%slug%/
echo.
echo Next: add front matter (title/date/draft:false/tags), paste image links, then run:
echo   %pushbat%
pause
