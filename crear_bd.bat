@echo off
REM Crea la base de datos premium_erp_moda en MySQL localhost:3306 (usuario root)
set SQLFILE=%~dp0database\01_crear_bd.sql
where mysql >nul 2>nul
if errorlevel 1 (
  echo No se encontro mysql en PATH. Ejecuta database\01_crear_bd.sql desde HeidiSQL/Workbench/phpMyAdmin.
  pause & exit /b 1
)
mysql -h localhost -P 3306 -u root -p < "%SQLFILE%"
if errorlevel 1 (echo ERROR al crear la base de datos) else (echo Base de datos premium_erp_moda lista)
pause
