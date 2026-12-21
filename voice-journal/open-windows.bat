@echo off
rem Opens the journal as its own app window (no tabs, no address bar).
set "F=%~dp0index.html"
set "F=%F:\=/%"
where chrome >nul 2>nul && (start "" chrome --app="file:///%F%" --window-size=1280,860 & exit /b)
if exist "%ProgramFiles%\Google\Chrome\Application\chrome.exe" (start "" "%ProgramFiles%\Google\Chrome\Application\chrome.exe" --app="file:///%F%" --window-size=1280,860 & exit /b)
start "" msedge --app="file:///%F%" --window-size=1280,860
