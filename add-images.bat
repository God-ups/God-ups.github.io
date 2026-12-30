@echo off
cd /d C:\Users\SM\myblog
set /p slug=Article slug (e.g. sent-crc): 
set /p src=Source image folder: 
mkdir "static\images\%slug%" 2>nul
copy /Y "%src%\*.png" "static\images\%slug%\" >nul 2>&1
copy /Y "%src%\*.jpg" "static\images\%slug%\" >nul 2>&1
copy /Y "%src%\*.jpeg" "static\images\%slug%\" >nul 2>&1
copy /Y "%src%\*.gif" "static\images\%slug%\" >nul 2>&1
copy /Y "%src%\*.webp" "static\images\%slug%\" >nul 2>&1
echo ===== Paste these into your article =====
type nul > image-links.txt
for %%f in ("static\images\%slug%\*.png") do echo ![%%~nxf](/images/%slug%/%%~nxf) >> image-links.txt
for %%f in ("static\images\%slug%\*.jpg") do echo ![%%~nxf](/images/%slug%/%%~nxf) >> image-links.txt
for %%f in ("static\images\%slug%\*.jpeg") do echo ![%%~nxf](/images/%slug%/%%~nxf) >> image-links.txt
for %%f in ("static\images\%slug%\*.gif") do echo ![%%~nxf](/images/%slug%/%%~nxf) >> image-links.txt
for %%f in ("static\images\%slug%\*.webp") do echo ![%%~nxf](/images/%slug%/%%~nxf) >> image-links.txt
type image-links.txt
echo.
echo Saved to: C:\Users\SM\myblog\image-links.txt
pause
