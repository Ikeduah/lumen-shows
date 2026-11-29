@echo off
REM Backup option. Lumen's own Library converter does the same job.
REM Turns every MP4 in this folder and its subfolders into HAP Q,
REM saved next to the MP4 as <name>.mov (the name the show file expects).
REM Needs ffmpeg on your PATH (winget install ffmpeg).
cd /d "%~dp0"
for /r %%F in (*.mp4) do (
  if not exist "%%~dpnF.mov" (
    echo Converting %%~nxF ...
    ffmpeg -y -v error -i "%%F" -c:v hap -format hap_q -chunks 4 "%%~dpnF.mov"
  )
)
echo Done. Open show.lumen in Lumen.
pause
