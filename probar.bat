@echo off
cd /d "%~dp0backend"
echo Ejecutando pruebas automaticas (usan una base temporal en memoria; no tocan tu base de datos)...
php artisan test
echo.
pause
