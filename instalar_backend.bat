@echo off
REM Requiere PHP 8.2+ y Composer. Instala Laravel en .\backend y lo conecta a premium_erp_moda
cd /d "%~dp0"
where composer >nul 2>nul || (echo Composer no esta instalado: getcomposer.org & pause & exit /b 1)
if exist backend\artisan (echo backend ya existe & pause & exit /b 0)
if exist backend\.env.example move backend\.env.example .env.example.moda >nul
rmdir backend 2>nul
composer create-project laravel/laravel backend
cd backend
powershell -Command "(Get-Content .env) -replace '^DB_CONNECTION=.*','DB_CONNECTION=mysql' -replace '^#? ?DB_HOST=.*','DB_HOST=127.0.0.1' -replace '^#? ?DB_PORT=.*','DB_PORT=3306' -replace '^#? ?DB_DATABASE=.*','DB_DATABASE=premium_erp_moda' -replace '^#? ?DB_USERNAME=.*','DB_USERNAME=root' -replace '^#? ?DB_PASSWORD=.*','DB_PASSWORD=' | Set-Content .env"
php artisan migrate
echo Listo.
pause
