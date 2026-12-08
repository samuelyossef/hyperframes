@echo off
rem Starts HyperFrames Studio on Windows. Needs bun on PATH.
rem Uses the installed Chrome for renders, when there is one.
if not defined HYPERFRAMES_BROWSER_PATH if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" set "HYPERFRAMES_BROWSER_PATH=%ProgramFiles%\Google\Chrome\Application\chrome.exe"
where ffmpeg >nul 2>nul ||echo FFmpeg not found on PATH: export will fail.
bun run --cwd "%~dp0." studio
