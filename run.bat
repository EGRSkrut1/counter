@echo off
chcp 65001 >nul
title React + Angular Launcher
setlocal

set "ROOT=%~dp0"
set "ROOT=%ROOT:~0,-1%"

echo  React + Angular Launcher
echo.

REM проверки
where node >nul 2>nul
if errorlevel 1 ( echo [ERR] Node.js not found. & pause & exit /b 1 )
where npm >nul 2>nul
if errorlevel 1 ( echo [ERR] npm not found. & pause & exit /b 1 )
where ng >nul 2>nul
if errorlevel 1 ( echo [ERR] Angular CLI not found. Run: npm i -g @angular/cli & pause & exit /b 1 )

REM убить старые node, чтобы освободить порты
taskkill /f /im node.exe >nul 2>&1

REM запуск React
echo [i] starting React on 127.0.0.1:5173...
start "React-5173" cmd /k "cd /d "%ROOT%\hello-react" && npm run dev"

timeout /t 2 /nobreak >nul

REM запуск Angular
echo [i] starting Angular on 127.0.0.1:4200...
start "Angular-4200" cmd /k "cd /d "%ROOT%\hello-angular" && ng serve --host 127.0.0.1 --port 4200"

echo.
echo  ГОТОВО
echo   React:   http://127.0.0.1:5173
echo   Angular: http://127.0.0.1:4200
echo.
pause