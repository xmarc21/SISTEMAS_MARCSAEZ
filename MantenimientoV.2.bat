@echo off
title Herramienta de Mantenimiento Marc Saez 1 DAM B
color 0B

:: Variables para el Log
set log="%userprofile%\Desktop\Registro_Mantenimiento.txt"

:menu
cls
echo ======================================================
echo           SISTEMA DE MANTENIMIENTO PROFESIONAL
echo                AUTOR: MARC SAEZ - 1 DAM B
echo ======================================================
echo  1. Ejecutar Scanner (Llama a Scanner.bat)
echo  2. Reparar Imagen de Windows (DISM)
echo  3. Ver Conexiones de Red (Netstat)
echo  4. Limpiar Archivos Temporales (Basura)
echo  5. Abrir Registro de Resultados (Log)
echo  6. Salir
echo ======================================================
set /p opt="Seleccione una opcion [1-6]: "

if %opt%==1 goto call_scanner
if %opt%==2 goto dism
if %opt%==3 goto netstat
if %opt%==4 goto limpieza
if %opt%==5 goto ver_log
if %opt%==6 exit
goto menu

:call_scanner
:: Comprobamos si el segundo archivo existe antes de llamarlo (Control de errores)
if exist Scanner.bat (
    call Scanner.bat
) else (
    echo [ERROR] No se encuentra el archivo Scanner.bat
    pause
)
goto menu

:dism
echo [%date% %time%] Ejecutando DISM... >> %log%
echo Reparando imagen de sistema (DISM)... Esto puede tardar.
dism /online /cleanup-image /restorehealth
echo Finalizado. >> %log%
pause
goto menu

:netstat
echo [%date% %time%] Consultando Netstat... >> %log%
echo Mostrando conexiones activas (ESTABLISHED):
netstat -an | findstr ESTABLISHED
pause
goto menu

:limpieza
echo [%date% %time%] Limpiando temporales... >> %log%
del /s /f /q %temp%\*.* >nul 2>&1
echo Limpieza de archivos temporales completada.
pause
goto menu

:ver_log
if exist %log% (
    start notepad %log%
) else (
    echo Aun no hay registros creados.
)
pause
goto menu