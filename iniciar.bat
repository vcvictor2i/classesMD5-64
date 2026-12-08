@echo off
title Fashion ERP - puerto 8071
cd /d "%~dp0backend"
echo Fashion ERP disponible en http://127.0.0.1:8071
start "" http://127.0.0.1:8071
php artisan serve --host=127.0.0.1 --port=8071
