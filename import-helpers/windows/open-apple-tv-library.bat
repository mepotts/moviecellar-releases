@echo off
rem MovieCellar Windows helper v2 (Sprint 042) — copies BOTH artwork.sqlite
rem and Library.tvdb out of the Apple TV library bundle into your Downloads
rem folder with timestamped filenames. Re-run any time to grab a fresh pair
rem (each run produces new timestamped files — no overwrite collisions).
rem
rem Library.tvdb is optional. If your Apple TV install is older and the
rem file isn't present, this script still copies artwork.sqlite and tells
rem you to keep going.
rem
rem Files NEVER leave your machine. This script only copies them locally.
rem You drag them into MovieCellar's upload zone manually.

setlocal
set "SRC=%USERPROFILE%\Videos\Apple TV\Apple TV Library.tvlibrary"
set "DST=%USERPROFILE%\Downloads"
for /f "delims=" %%I in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd-HHmmss"') do set "TS=%%I"

if not exist "%SRC%\artwork.sqlite" (
  echo Apple TV library not found at:
  echo   %SRC%\artwork.sqlite
  echo.
  echo Open the Apple TV app, sign in, wait for your purchases to sync,
  echo then run this script again.
  pause
  exit /b 1
)

copy /Y "%SRC%\artwork.sqlite" "%DST%\moviecellar-artwork-%TS%.sqlite"
if exist "%SRC%\Library.tvdb" (
  copy /Y "%SRC%\Library.tvdb" "%DST%\moviecellar-library-%TS%.tvdb"
) else (
  echo Library.tvdb not present in your library bundle — likely an older
  echo Apple TV install. Continuing with artwork.sqlite only.
)
explorer.exe "%DST%"
endlocal
