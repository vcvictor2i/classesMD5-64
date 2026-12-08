@echo off
cd /d "%~dp0backend"
php artisan config:clear
php artisan migrate --force
php artisan saas:superadmin
echo.
echo Super admin SaaS:  superadmin@premium.local   Clave: Demo1234!
echo Entra en http://127.0.0.1:8071/login
pause
