@echo off
title actividad

:menu
cls
echo.
echo 1. verificacion de bucle local
echo 2. obtener IP de la placa
echo 3. prueba de conectividad estandar
echo 4. monitoreo continuo
echo 5. definir cantidad de paquetes
echo 6. prueba de carga
echo 7. resolucion de nombres
echo 8. configuracion de red
echo 9. consulta DNS
echo 10. rastreo de Ruta
echo 11. salir
echo.

set /p opcion=seleccione opcion:

if %opcion%==1 goto loopback
if %opcion%==2 goto ip
if %opcion%==3 goto estandar
if %opcion%==4 goto continuo
if %opcion%==5 goto paquetes
if %opcion%==6 goto carga
if %opcion%==7 goto resolver
if %opcion%==8 goto configred
if %opcion%==9 goto nslookup
if %opcion%==10 goto tracert
if %opcion%==11 goto salir

echo error
pause
goto menu

:loopback
cls
ping 127.0.0.1
pause
goto menu

:ip
cls
ipconfig
pause
goto menu

:estandar
cls
set /p sitio=Ingrese una URL o IP:
ping %sitio%
pause
goto menu

:continuo
cls
set /p sitio=Ingrese una URL o IP:
ping -t %sitio%
pause
goto menu

:paquetes
cls
set /p sitio=Ingrese una URL o IP:
ping -n 10 %sitio%
pause
goto menu

:carga
cls
set /p sitio=Ingrese una URL o IP:
ping -l 1000 %sitio%
pause
goto menu

:resolver
cls
set /p ip=Ingrese una direccion IP:
ping -a %ip%
pause
goto menu

:configred
cls
echo Mostrando configuracion de red
ipconfig /all
pause
goto menu

:nslookup
cls
set /p dominio=Ingrese un dominio:
nslookup %dominio%
pause
goto menu

:tracert
cls
set /p destino=Ingrese una URL o IP:
tracert %destino%
pause
goto menu

:salir
echo Saliendo
exit
