@echo off
cd /d "%~dp0backend"
php artisan config:clear
php artisan migrate:fresh --seed
php artisan storage:link
echo.
echo Usuario: admin@premium.local   Clave: Demo1234!
echo Super admin SaaS: superadmin@premium.local   Clave: Demo1234!
pause
