@echo off
title Modulo Scanner SFC - Marc Saez
echo ======================================================
echo           ANALIZANDO ARCHIVOS DE SISTEMA (SFC)
echo ======================================================
echo Este proceso verifica que Windows no tenga archivos rotos.
echo.
sfc /scannow
echo.
echo Analisis SFC finalizado el %date% a las %time% >> "%userprofile%\Desktop\Registro_Mantenimiento.txt"
echo Proceso terminado. Volviendo al menu principal...
timeout /t 3
exit /b