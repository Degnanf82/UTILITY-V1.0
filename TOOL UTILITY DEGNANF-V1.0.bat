??&cls
@setlocal DisableDelayedExpansion
@echo off & pushd "%CD%" & CD /D "%~dp0"
TITLE TOOL UTILITY BY DEGNANF V1.2
MODE con:cols=85 lines=35
chcp 65001
color 02
set current_dir=%cd%
call :loadconfig
call :toolcheck


:inicio
cls
call :c 05 "                                   BIENVENID@: %USERNAME%  "
echo.
call :estado
call :c 0E "                    DISPOSITIVO CONECTADO: "
if /I "%DEVSTATE%"=="ADB" call :c 0A "ADB"
if /I "%DEVSTATE%"=="FASTBOOT" call :c 0B "FASTBOOT"
if /I "%DEVSTATE%"=="NINGUNO" call :c 0C "NINGUNO"
echo.
echo  █████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗
echo  ╚════╝╚════╝╚════╝╚════╝╚═══
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░[1: Visual C all-in-one]░░░░░░░░░░░░[8: WEB FRP/TOOLS]░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░[2: ENABLE UNSIGNED DRIVERS]░░░░░░░░[9: FIRMWARE SAMSUNG (DIRECT)]░░░░░░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░[3: ACTIVADOR IDM]░░░░░░░░░░░░░░░░░░[10: CONTACTO]░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░[4: ACTIVADOR MICROSOFT]░░░░░░░░░░░░[11: OTA UPDATES (MULTI-MARCA) (ADB)]██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░[5: WINDOWS DEFENDER REMOVE]░░░░░░░░[12: ENABLE ADB SAMSUNG (MTP)(old)]░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░[6: DRIVERS FOR ANDROID (ALL)]░░░░░░[13: ACTIVAR PUERTO DIAG (MI)(ROOT)]░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░[7: SCREEN MIRROR ANDROID(ADB)]░░░░░[14: HERRAMIENTAS ADB/FASTBOOT]░░░░░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ╚═╝░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░╚═╝
echo  █████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗
echo  ╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝
echo   ║
SET /p var= ^> ╚════════════════════════►  SELECCIONE UNA OPCION [ESCRIBE EL NUMERO]: 

if "%var%"=="1" goto op1
if "%var%"=="2" goto op2
if "%var%"=="3" goto op3
if "%var%"=="4" goto op4
if "%var%"=="5" goto menu
if "%var%"=="6" goto op6
if "%var%"=="7" goto op7
if "%var%"=="8" goto op8
if "%var%"=="9" goto op9
if "%var%"=="10" goto op10
if "%var%"=="11" goto op11
if "%var%"=="12" goto op12
if "%var%"=="13" goto op13
if "%var%"=="14" goto op14

echo. El numero "%var%" no es una opcion valida, por favor intente de nuevo.
echo.
pause
echo.
goto:inicio

:op1
echo.
echo.
call :c 0E " ══════════► DIRIGIENDO A LA DESCARGA:     "
start "" "%CFG_VISUALC%"
call :c D2 "LISTO"
echo.
echo.
call :c 04 "[PRECIONE CUALQUIER TECLA PARA REGRESAR]"
pause >nul
goto:inicio


:op2
echo.
	call :c 0E " ══════════► PROCESO : "
	call :c 5 "DESACTIVANDO USO OBLIGATORIO DE CONTROLADORES FIRMADOS"
	echo.
	bcdedit.exe -set loadoptions DDISABLE_INTEGRITY_CHECKS >nul 2>&1
	echo.
	call :c 03 " ══════════► ESTADO  : "
	bcdedit.exe -set TESTSIGNING ON >nul 2>&1
	call :c 03 "LISTO"
  echo.	
  echo.
	call :c 27 "  REINICIAR PC PARA COMPLETAR LOS CAMBIOS"
	echo.
	pause >nul 2>&1
	goto:inicio

:op3
echo.
  echo.
	echo.
	call :c 0E " ══════════► ABRIENDO	: " 
	powershell wget https://github.com/joseph-nc/IDM_ACTIVADOR/releases/download/V1.0/idm_activador.bat -OutFile C:\idm_activador.bat >nul 2>&1
	start "" C:\idm_activador.bat & exit >nul 2>&1
  echo.

:op4
echo.
  echo.
	echo.
	call :c 0E " ══════════► ABRIENDO	: " 
	powershell wget https://github.com/joseph-nc/KSM-WINDOWS-OFFICE-ACTIVADOR/releases/download/2.0/actwin.bat -OutFile "" C:\actwin.bat >nul 2>&1
	start "" C:\actwin.bat & exit >nul 2>&1
	echo.

:op6
color 1
cls
echo.
echo.
echo  █████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗
echo  ╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░[1: DRIVERS QUALCOMM]░░░░░░░░░░░░[7: DRIVERS HUAWEI/HONOR]░░░░░░░░░░░░░░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░[2: DRIVERS MEDIATEK]░░░░░░░░░░░░[8: DRIVERS XIAOMI]░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░[3: DRIVERS SPECTRUM]░░░░░░░░░░░░[9: DRIVERS LIBUSB]░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░[4: DRIVERS SAMSUNG]░░░░░░░░░░░░░[A: ALL DRIVERS (PACK)]░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░[5: DRIVERS OPPO]░░░░░░░░░░░░░░░░[B: INICIO]░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░[6: DRIVERS MOTOROLA]░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ╚═╝░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░╚═╝
echo  █████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗
echo  ╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝
call :c 03 "  ║ "
echo.
call :c 03 "  ╚════════════════════════►  SELECCIONE UNA OPCION [ESCRIBE EL NUMERO]:"
choice /C 123456789AB /N
::choice /C 123456789A /M "  ╚══════════════════════►  SELECCIONE UNA OPCION "
goto option-%errorlevel%
:option-1 QCM
goto:QCM
:option-2 MTK
goto:MTK
:option-3 SPD
goto:SPD
:option-4 SAMS
goto:SAMS
:option-5 OPPO
goto:OPPO
:option-6 MOTO
goto:MOTO
:option-7 HUA
goto:HUA
:option-8 XIA
goto:XIA
:option-9 LIB
goto:LIB
:option-10 ALL
goto:All
:option-11 ATRAS
goto:ATRAS

:ATRAS
echo.
goto:inicio
echo.

:QCM
echo.
    start "" "%CFG_DRV_QCM%"
    echo.
goto:op6

:MTK
echo.
    start "" "%CFG_DRV_MTK%"
    echo.
goto:op6

:SPD
echo.
    start "" "%CFG_DRV_SPD%"
    echo.
goto:op6

:SAMS
echo.
    start "" "%CFG_DRV_SAMS%"
    echo.
goto:op6

:MOTO
echo.
    start "" "%CFG_DRV_MOTO%"
    echo.
goto:op6

:OPPO
echo.
    start "" "%CFG_DRV_OPPO%"
    echo.
goto:op6

:HUA
echo.
    start "" "%CFG_DRV_HUA%"
    echo.
goto:op6

:XIA
echo.
    start "" "%CFG_DRV_XIA%"
    echo.
goto:op6

:LIB
echo.
    start "" "%CFG_DRV_LIB%"
    echo.
goto:op6

:ALL
echo.
    start "" "%CFG_DRV_ALL%"
    echo.
goto:op6

::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::

:op7
:scrcpymenu
cls
echo.
call :c 05 "        SCRCPY  -  ESPEJO / GRABACION DE PANTALLA  (v2.1.1)"
echo.
echo.
call :c 0E "   [1] "&call :c 06 "ESPEJO NORMAL"
echo.
call :c 0E "   [2] "&call :c 06 "ESPEJO OPTIMIZADO (pantalla del tel. apagada + despierto)"
echo.
call :c 0E "   [3] "&call :c 06 "GRABAR PANTALLA CON AUDIO (a archivo .mp4)"
echo.
call :c 0E "   [4] "&call :c 06 "ESPEJO BAJA RESOLUCION (equipos lentos)"
echo.
call :c 0E "   [0] "&call :c 06 "VOLVER AL INICIO"
echo.
echo.
call :c 0E "   Requiere depuracion USB activada. Cierra la ventana de scrcpy para terminar."
echo.
echo.
set "sc="
set /p "sc=  ╚═════►  SELECCIONE UNA OPCION: "
if "%sc%"=="1" start "" "%~dp0scrcpy\scrcpy.exe"
if "%sc%"=="2" start "" "%~dp0scrcpy\scrcpy.exe" --turn-screen-off --stay-awake
if "%sc%"=="4" start "" "%~dp0scrcpy\scrcpy.exe" --max-size 800 --video-bit-rate 4M
if "%sc%"=="3" goto scrcpyrec
if "%sc%"=="0" goto inicio
goto scrcpymenu

:scrcpyrec
set "TS=%date:~-4%-%date:~3,2%-%date:~0,2%_%time:~0,2%%time:~3,2%"
set "TS=%TS: =0%"
set "GRDIR=%~dp0GRABACIONES"
mkdir "%GRDIR%" 2>nul
echo.
call :c 0E "  Grabando (video + audio). Cierra la ventana de scrcpy para detener."
echo.
call :c 0E "  Se guardara en: "&echo %GRDIR%\scrcpy_%TS%.mp4
echo.
start "" "%~dp0scrcpy\scrcpy.exe" --record "%GRDIR%\scrcpy_%TS%.mp4"
pause
goto scrcpymenu

:op8
echo.
    start "" https://joseph-nc.github.io/gsmtools.github.io/
    echo.
goto:inicio

:op9
echo.
	SET /p modelo= ^> ══════════► ESCRIBA EL MODELO (EJ: A325M): 
	start "" "%CFG_URL_SAMFW%%modelo%"
  echo.
goto:inicio

:op10
color 05
cls
echo  █████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗
echo  ╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝
echo  ██║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓██║
echo  ██║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓[ A     : TELEGRAM]▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓██║
echo  ██║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓██║
echo  ██║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓██║
echo  ██║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓[ B     : WHATSAPP]▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓██║
echo  ██║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓██║
echo  ██║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓██║
echo  ██║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓[ C     : FACEBOOK]▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓██║
echo  ██║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓██║
echo  ██║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓██║
echo  ██║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓[ D     : DONAR :)]▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓██║
echo  ██║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓██║
echo  ██║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓║▓▓▓[CUALQUIER SUGERENCIA ES BIENVENIDA]▓▓▓▓▓▓▓██║
echo  ██║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓██║
echo  ██║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓██║
echo  ██║▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓╚{ 0:  INICIO}▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓▓██║
echo  ██║░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░░██║
echo  ╚═╝▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌▐░▌╚═╝
echo  █████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗█████╗
echo  ╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝╚════╝
echo   ║
echo   ║
SET /p var= ^> ╚════════════════════════►  SELECCIONE UNA OPCION [ESCRIBE EL NUMERO]: 

if "%var%"=="A" goto opA
if "%var%"=="B" goto opB
if "%var%"=="C" goto opC
if "%var%"=="D" goto opD
if "%var%"=="a" goto opA
if "%var%"=="b" goto opB
if "%var%"=="c" goto opC
if "%var%"=="d" goto opD
if "%var%"=="0" goto op0

echo. El numero "%var%" no es una opcion valida, por favor intente de nuevo.
echo.
pause
echo.
goto:op10

:op0

echo.
goto:inicio
echo.

:opA

echo.
echo.
	start "" https://t.me/degnansolution
echo.
goto:op10

:opB

echo.
start "" https://wa.me/447535257683
echo.
goto:op10

:opC

echo.
start "" https://www.facebook.com/degnanf
echo.
goto:op10

:opD

echo.
start "" https://www.buymeacoffee.com/degnanf
echo.
goto:op10


:op11
echo.
	call :c 0E " ══════════► PROCESO		: "
    call :c 0C "DISABLE UPDATES (MULTI-MARCA)"
	echo.
	echo.
		call :adbreadinfo
			if /I "%brand%"=="samsung" goto up1
			if /I "%brand%"=="OPPO" goto up2
			if /I "%brand%"=="Xiaomi" goto up3
			if /I "%brand%"=="Redmi" goto up3
			if /I "%brand%"=="POCO" goto up3
			if /I "%brand%"=="vivo" goto up4
			if /I "%brand%"=="iQOO" goto up4
			if /I "%brand%"=="realme" goto up5
			if /I "%brand%"=="OnePlus" goto up6
			if /I "%brand%"=="TECNO" goto up7
			if /I "%brand%"=="Infinix" goto up7
			if /I "%brand%"=="itel" goto up7
			goto up0
		:up1
		echo.
		call :c 0E " ══════════► DESACTIVANDO UPDATES	: "
		adb shell pm disable-user --user 0 com.wssyncmldm >nul 2>&1
		adb shell pm disable-user --user 0 com.sec.android.soagent >nul 2>&1
		call :c 0A "LISTO"
    echo.
	echo.
    pause
    goto:inicio

		:up2
		echo.
		call :c 0E " ══════════► DESACTIVANDO UPDATES	: "
		adb shell pm uninstall -k --user 0 com.oppo.ota >NUL
		adb shell pm uninstall -k --user 0 com.oppo.otaui >NUL
		call :c 0A "LISTO"
    echo.
	echo.
	echo.
    pause
goto:inicio	
	
		:up3
		echo.
		call :c 0E " ══════════► DESACTIVANDO UPDATES	: "
		adb shell pm uninstall -k --user 0 com.android.updater >NUL
		call :c 0A "LISTO"
    echo.
	echo.
	echo.
    pause
goto:inicio

		:up4
		echo.
		call :c 0E " ══════════► VIVO / iQOO - DESACTIVANDO OTA :"
		echo.
		for %%p in (com.vivo.upgrade com.bbk.updater com.vivo.updater com.vivo.fulldownload) do call :otatry %%p
		echo.
		call :c 0A "LISTO (los paquetes que no existan se omiten)"
    echo.
    pause
goto:inicio

		:up5
		echo.
		call :c 0E " ══════════► REALME - DESACTIVANDO OTA :"
		echo.
		for %%p in (com.oppo.ota com.coloros.ota com.oplus.ota) do call :otatry %%p
		echo.
		call :c 0A "LISTO (los paquetes que no existan se omiten)"
    echo.
    pause
goto:inicio

		:up6
		echo.
		call :c 0E " ══════════► ONEPLUS - DESACTIVANDO OTA :"
		echo.
		for %%p in (com.oneplus.ota com.oplus.ota) do call :otatry %%p
		echo.
		call :c 0A "LISTO (los paquetes que no existan se omiten)"
    echo.
    pause
goto:inicio

		:up7
		echo.
		call :c 0E " ══════════► TRANSSION (TECNO/INFINIX/ITEL) - DESACTIVANDO OTA :"
		echo.
		for %%p in (com.transsion.systemupdate com.transsion.updater com.gold.fota com.fota.wirelessupdate) do call :otatry %%p
		echo.
		call :c 0A "LISTO (los paquetes que no existan se omiten)"
    echo.
    pause
goto:inicio

        :up0
		echo.
		call :c 0E " ══════════► DESACTIVANDO		: "
		adb shell pm disable-user --user 0 com.wssyncmldm >NUL
		adb shell pm disable-user --user 0 com.sec.android.soagent >NUL
		call :c 0A "LISTO"
    echo.
	echo.
	echo.
    pause
goto:inicio

:otatry
set "P=%~1"
set "R="
for /f "delims=" %%r in ('adb shell pm disable-user --user 0 %P% 2^>^&1') do set "R=%%r"
echo %R% | find /i "disabled" >nul
if errorlevel 1 (echo    %P% : no aplicable) else (call :c 0A "    %P% : desactivado" & echo.)
exit /b


:op12
echo.
		start main.exe
	echo.
	call :c 0E " ══════════►           SI NO SE ACTIVA ADB VOLVER A INTENTAR. "
	echo.
	call :c 0E "                     [PRECIONA CUALQUIER TECLA PARA CONTINUAR] "
	echo.
pause >nul
goto:inicio
:op13
echo.
	call :c 0E " ══════════► PROCESO		: "
    call :c 0C "ACTIVAR PUERTO DIAG"
	echo.
	echo.
	call :c 0E " ══════════► PIDIENDO PERMISOS ROOT	: "	
	for /f "delims=" %%a in ('adb shell "su -c whoami"') do set "rootstatus=%%a"
			if "%rootstatus%"=="root" (goto:puertodiag) else (goto:noroot)
goto:inicio			
		:puertodiag
		call :c 0C "LISTO"
		echo.
		echo.
		call :adbreadinfo
		echo.
		call :c 0E " ACTIVANDO PUERTO DIAG	: "
		@adb shell "su -c setprop sys.usb.config diag,adb" >NUL 2>&1
		call :c 0A "LISTO"
		echo.	
		echo.
		echo.
    pause
goto:inicio

:op14
:toolsadb
cls
echo.
call :c 05 "        HERRAMIENTAS ADB / FASTBOOT  "
echo.
call :estado
call :c 0E "        DISPOSITIVO CONECTADO: "
if /I "%DEVSTATE%"=="ADB" call :c 0A "ADB"
if /I "%DEVSTATE%"=="FASTBOOT" call :c 0B "FASTBOOT"
if /I "%DEVSTATE%"=="NINGUNO" call :c 0C "NINGUNO"
echo.
echo.
call :c 0E "   [1] "&call :c 06 "INSTALAR APK (arrastra el archivo)"
echo.
call :c 0E "   [2] "&call :c 06 "REINICIAR A MODO (recovery/bootloader/edl...)"
echo.
call :c 0E "   [3] "&call :c 06 "REPORTE DEL DISPOSITIVO A .TXT"
echo.
call :c 0E "   [4] "&call :c 06 "ESTADO DE RED Y DESBLOQUEO OFICIAL"
echo.
call :c 0E "   [5] "&call :c 06 "BACKUP ANTI-BRICK (EFS / PERSIST / APPS)"
echo.
call :c 0E "   [6] "&call :c 06 "DEBLOAT SEGURO (paquetes recomendados)"
echo.
call :c 0E "   [7] "&call :c 06 "RECUPERACION DE EQUIPO (fastboot, firmware oficial)"
echo.
call :c 0E "   [8] "&call :c 06 "FIRMWARE SAMSUNG (descarga oficial - samloader)"
echo.
call :c 0E "   [9] "&call :c 06 "CUENTA / FRP - PROCESO OFICIAL (guia)"
echo.
call :c 0E "   [B] "&call :c 06 "DIAGNOSTICO DE BATERIA (salud / ciclos / temp)"
echo.
call :c 0E "   [C] "&call :c 06 "CODIGOS DE PRUEBA / DIAGNOSTICO (por marca)"
echo.
call :c 0E "   [D] "&call :c 06 "COMBINACIONES DE BOTONES (recovery/download/fastboot)"
echo.
call :c 0E "   [E] "&call :c 06 "UTILIDADES RAPIDAS (ADB WiFi / captura)"
echo.
call :c 0E "   [F] "&call :c 06 "AI BOX / CARPLAY ANDROID 15 (apps, DPI, guia)"
echo.
call :c 0E "   [0] "&call :c 06 "VOLVER AL INICIO"
echo.
echo.
set "t="
set /p "t=  ╚═════►  SELECCIONE UNA OPCION: "
if "%t%"=="1" goto apkinstall
if "%t%"=="2" goto rebootmenu
if "%t%"=="3" goto reportinfo
if "%t%"=="4" goto netunlock
if "%t%"=="5" goto backupmenu
if "%t%"=="6" goto debloatmenu
if "%t%"=="7" goto brickmenu
if "%t%"=="8" goto samfwmenu
if "%t%"=="9" goto frpoficial
if /I "%t%"=="B" goto battdiag
if /I "%t%"=="C" goto codesmenu
if /I "%t%"=="D" goto btncombos
if /I "%t%"=="E" goto utilmenu
if /I "%t%"=="F" goto aiboxmenu
if "%t%"=="0" goto inicio
goto toolsadb

:backupmenu
cls
echo.
call :c 05 "     BACKUP ANTI-BRICK  (requiere ROOT / su)     "
echo.
echo.
call :c 0E "   [1] "&call :c 06 "RESPALDAR PARTICIONES CRITICAS (efs, persist, modemst, nvram)"
echo.
call :c 0E "   [2] "&call :c 06 "RESTAURAR UNA PARTICION DESDE UN RESPALDO TUYO"
echo.
call :c 0E "   [3] "&call :c 06 "RESPALDAR APPS Y DATOS (adb backup)"
echo.
call :c 0E "   [4] "&call :c 06 "RESPALDAR FOTOS/DATOS DEL CLIENTE AL PC (sin root)"
echo.
call :c 0E "   [0] "&call :c 06 "VOLVER"
echo.
echo.
set "b="
set /p "b=  ╚═════►  SELECCIONE UNA OPCION: "
if "%b%"=="1" goto bkpdump
if "%b%"=="2" goto bkprestore
if "%b%"=="3" goto bkpapps
if "%b%"=="4" goto bkpdata
if "%b%"=="0" goto toolsadb
goto backupmenu

:bkpdata
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
set "TS=%date:~-4%-%date:~3,2%-%date:~0,2%_%time:~0,2%%time:~3,2%"
set "TS=%TS: =0%"
set "DDIR=%~dp0BACKUPS\DATOS_%SERIAL%_%TS%"
mkdir "%DDIR%" 2>nul
echo.
call :c 0E "  Desbloquea el telefono y acepta el acceso a archivos si lo pide."
echo.
call :c 0E "  Copiando a: "&echo %DDIR%
echo.
for %%d in (DCIM Pictures Movies Music Download Documents Recordings) do call :pulldir /sdcard/%%d
call :pulldir /sdcard/WhatsApp
call :pulldir /sdcard/Android/media/com.whatsapp/WhatsApp
echo.
call :c 0A "  RESPALDO DE DATOS TERMINADO."
echo.
call :c 0E "  Revisa la carpeta; las que no existan en el equipo se omiten."
echo.
pause
goto backupmenu

:pulldir
set "SRC=%~1"
echo    %SRC% ...
adb %ADBSEL% pull -a "%SRC%" "%DDIR%" >nul 2>&1
exit /b

:bkpdump
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
call :checkroot
if not "%ROOTOK%"=="1" goto bkproot
set "TS=%date:~-4%-%date:~3,2%-%date:~0,2%_%time:~0,2%%time:~3,2%"
set "TS=%TS: =0%"
set "BKDIR=%~dp0BACKUPS\%SERIAL%_%TS%"
mkdir "%BKDIR%" 2>nul
echo.
call :c 0E "  Guardando en: "&echo %BKDIR%
echo.
for %%P in (efs persist modemst1 modemst2 nvram fsc fsg) do call :dumpone %%P
echo.
call :c 0A "  RESPALDO TERMINADO. Guarda esta carpeta a salvo (no la pierdas)."
echo.
pause
goto backupmenu

:dumpone
set "PART=%~1"
adb %ADBSEL% shell "su -c 'test -e /dev/block/by-name/%PART% && echo OK'" 2>nul | find "OK" >nul
if errorlevel 1 (
	echo   %PART%: no existe en este equipo, se omite
	exit /b
)
echo   Respaldando %PART% ...
adb %ADBSEL% exec-out "su -c 'dd if=/dev/block/by-name/%PART% bs=1M 2>/dev/null'" > "%BKDIR%\%PART%.img"
exit /b

:bkprestore
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
call :checkroot
if not "%ROOTOK%"=="1" goto bkproot
echo.
call :c 0E "  Arrastra aqui el .img de TU respaldo (efs/persist/modemst/nvram) y ENTER:"
echo.
set "RF="
set /p "RF=  IMG: "
set "RF=%RF:"=%"
if not exist "%RF%" (
	echo.
	call :c 0C "  Archivo no encontrado."
	echo.
	pause
	goto backupmenu
)
for %%F in ("%RF%") do set "PART=%%~nF"
echo.
call :c 0C "  ADVERTENCIA: esto SOBRESCRIBE la particion '%PART%' del equipo."
echo.
call :c 0C "  Solo restaura respaldos de ESTE mismo equipo. Un error puede dejarlo sin red o sin arrancar."
echo.
set "OK="
set /p "OK=  Escribe SI en mayusculas para continuar: "
if not "%OK%"=="SI" goto backupmenu
set "ALLOWED=0"
for %%P in (efs persist modemst1 modemst2 nvram fsc fsg) do if /I "%PART%"=="%%P" set "ALLOWED=1"
if not "%ALLOWED%"=="1" (
	call :c 0C "  Nombre de particion no permitido: %PART%"
	echo.
	pause
	goto backupmenu
)
adb %ADBSEL% push "%RF%" /data/local/tmp/restore.img
adb %ADBSEL% shell "su -c 'dd if=/data/local/tmp/restore.img of=/dev/block/by-name/%PART% bs=1M && rm -f /data/local/tmp/restore.img'"
echo.
call :c 0A "  RESTAURACION TERMINADA. Reinicia el equipo."
echo.
pause
goto backupmenu

:bkpapps
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
set "TS=%date:~-4%-%date:~3,2%-%date:~0,2%_%time:~0,2%%time:~3,2%"
set "TS=%TS: =0%"
set "BKDIR=%~dp0BACKUPS\%SERIAL%_%TS%"
mkdir "%BKDIR%" 2>nul
echo.
call :c 0E "  Desbloquea el telefono y CONFIRMA el respaldo en la pantalla."
echo.
adb %ADBSEL% backup -apk -shared -all -f "%BKDIR%\apps.ab"
echo.
call :c 0A "  RESPALDO DE APPS TERMINADO: %BKDIR%"
echo.
pause
goto backupmenu

:checkroot
set "ROOTOK=0"
for /f "delims=" %%r in ('adb %ADBSEL% shell "su -c id -u" 2^>nul') do set "RID=%%r"
if "%RID%"=="0" set "ROOTOK=1"
set "RID="
exit /b

:bkproot
echo.
call :c 0C "  Se requiere ROOT (su) en el equipo para esta funcion."
echo.
pause
goto backupmenu

:apkinstall
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
echo.
call :c 0E "  Arrastra el archivo .APK a esta ventana y presiona ENTER:"
echo.
set "APKFILE="
set /p "APKFILE=  APK: "
set "APKFILE=%APKFILE:"=%"
if not exist "%APKFILE%" (
	echo.
	call :c 0C "  Archivo no encontrado."
	echo.
	pause
	goto toolsadb
)
echo.
call :c 0E "  INSTALANDO... "
echo.
adb %ADBSEL% install -r "%APKFILE%"
echo.
call :c 0A "  PROCESO FINALIZADO"
echo.
pause
goto toolsadb

:rebootmenu
cls
echo.
call :c 05 "        REINICIAR DISPOSITIVO A:  "
echo.
echo.
call :c 0E "   [1] "&call :c 06 "RECOVERY"
echo.
call :c 0E "   [2] "&call :c 06 "BOOTLOADER (FASTBOOT)"
echo.
call :c 0E "   [3] "&call :c 06 "FASTBOOTD (userspace)"
echo.
call :c 0E "   [4] "&call :c 06 "DOWNLOAD / ODIN (Samsung)"
echo.
call :c 0E "   [5] "&call :c 06 "EDL 9008 (Qualcomm)"
echo.
call :c 0E "   [6] "&call :c 06 "SISTEMA (reinicio normal)"
echo.
call :c 0E "   [0] "&call :c 06 "VOLVER"
echo.
echo.
set "r="
set /p "r=  ╚═════►  SELECCIONE UNA OPCION: "
if "%r%"=="0" goto toolsadb
call :pickdevice
if errorlevel 1 goto nodevadb
if "%r%"=="1" adb %ADBSEL% reboot recovery
if "%r%"=="2" adb %ADBSEL% reboot bootloader
if "%r%"=="3" adb %ADBSEL% reboot fastboot
if "%r%"=="4" adb %ADBSEL% reboot download
if "%r%"=="5" adb %ADBSEL% reboot edl
if "%r%"=="6" adb %ADBSEL% reboot
echo.
call :c 0A "  COMANDO ENVIADO"
echo.
pause
goto toolsadb

:reportinfo
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
set "RPT=%~dp0REPORTE_%SERIAL%.txt"
echo.
call :c 0E "  GENERANDO REPORTE... "
echo.
(
echo ================= REPORTE DISPOSITIVO =================
echo Fecha        : %date% %time%
echo Serial       : %SERIAL%
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop ro.product.manufacturer') do echo Marca        : %%a
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop ro.product.model') do echo Modelo       : %%a
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop ro.product.name') do echo Nombre       : %%a
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop ro.build.version.release') do echo Android      : %%a
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop ro.build.version.security_patch') do echo Parche Seg.  : %%a
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop ro.build.version.incremental') do echo Compilacion  : %%a
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop ro.hardware.chipname') do echo Chipset      : %%a
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop gsm.version.baseband') do echo Modem        : %%a
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop gsm.sim.state') do echo Estado SIM   : %%a
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop ro.csc.omcnw_code') do echo CSC          : %%a
for /f "delims=" %%a in ('adb %ADBSEL% shell "service call iphonesubinfo 1 ^| cut -c 52-66 ^| tr -d '.[:space:]'"') do echo IMEI         : %%a
echo ======================================================
) > "%RPT%"
type "%RPT%"
echo.
call :c 0A "  GUARDADO EN: "
echo  %RPT%
echo.
pause
goto toolsadb

:netunlock
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
set "nu_marca= "
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop ro.product.manufacturer') do set "nu_marca=%%a"
set "nu_modelo= "
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop ro.product.model') do set "nu_modelo=%%a"
set "nu_oper= "
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop gsm.sim.operator.alpha') do set "nu_oper=%%a"
set "nu_opernum= "
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop gsm.sim.operator.numeric') do set "nu_opernum=%%a"
set "nu_net= "
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop gsm.operator.alpha') do set "nu_net=%%a"
set "nu_sim= "
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop gsm.sim.state') do set "nu_sim=%%a"
set "nu_carrier= "
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop ro.boot.carrierid') do set "nu_carrier=%%a"
set "nu_csc= "
for /f "delims=" %%a in ('adb %ADBSEL% shell getprop ro.csc.omcnw_code') do set "nu_csc=%%a"
set "nu_imei= "
for /f "delims=" %%a in ('adb %ADBSEL% shell "service call iphonesubinfo 1 ^| cut -c 52-66 ^| tr -d '.[:space:]'"') do set "nu_imei=%%a"
cls
echo.
call :c 05 "        ESTADO DE RED  (solo lectura)  "
echo.
echo.
call :c 0E " MARCA / MODELO     : "&call :c 06 "%nu_marca% %nu_modelo%"
echo.
call :c 0E " IMEI               : "&call :c 06 "%nu_imei%"
echo.
call :c 0E " OPERADOR SIM       : "&call :c 06 "%nu_oper% (%nu_opernum%)"
echo.
call :c 0E " RED REGISTRADA     : "&call :c 06 "%nu_net%"
echo.
call :c 0E " ESTADO SIM         : "&call :c 06 "%nu_sim%"
echo.
call :c 0E " CSC / CARRIER ID   : "&call :c 06 "%nu_csc% / %nu_carrier%"
echo.
echo.
call :c 0E " Para ver el ESTADO DE BLOQUEO en Samsung, marca en el telefono: "
echo.
call :c 06 "   *#7465625#   "&call :c 0E "(muestra Network Lock ON/OFF)"
echo.
echo.
call :c 05 " ===============  DESBLOQUEO OFICIAL  =============== "
echo.
call :c 06 "  - Operador: si el equipo ya esta pagado / fuera de contrato,"
echo.
call :c 06 "    el OPERADOR entrega el codigo o lo libera por OTA (tu derecho)."
echo.
call :c 06 "  - Fabricante: Samsung y otras marcas liberan via servicio oficial."
echo.
call :c 06 "  - Si YA tienes el codigo oficial, el telefono lo pedira al insertar"
echo.
call :c 06 "    una SIM de otra red; ingresalo ahi."
echo.
echo.
pause
goto toolsadb

:debloatmenu
cls
echo.
call :c 05 "     DEBLOAT SEGURO  (paquetes 'Recommended' de UAD-ng)     "
echo.
echo.
call :c 0E "   [1] "&call :c 06 "QUITAR PAQUETES SEGUROS (reversible, sin root)"
echo.
call :c 0E "   [2] "&call :c 06 "RESTAURAR UN PAQUETE QUITADO"
echo.
call :c 0E "   [3] "&call :c 06 "LISTAR APPS INSTALADAS (ver nombre del paquete)"
echo.
call :c 0E "   [4] "&call :c 06 "QUITAR UNA APP POR NOMBRE (manual, reversible)"
echo.
call :c 0E "   [0] "&call :c 06 "VOLVER"
echo.
echo.
call :c 0E "   Fuente lista segura: debloat\uad_recommended.txt (GPL-3.0, ver debloat\NOTICE.txt)"
echo.
echo.
set "d="
set /p "d=  ╚═════►  SELECCIONE UNA OPCION: "
if "%d%"=="1" goto debloatrun
if "%d%"=="2" goto debloatrestore
if "%d%"=="3" goto debloatlist
if "%d%"=="4" goto debloatone
if "%d%"=="0" goto toolsadb
goto debloatmenu

:debloatlist
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
echo.
call :c 0E "  [1] Solo apps de terceros (instaladas por el usuario)"
echo.
call :c 0E "  [2] Todas (incluye apps del sistema / precargadas)"
echo.
set "lf="
set /p "lf=  Opcion (1/2): "
set "LPO=-3"
if "%lf%"=="2" set "LPO="
set "LST=%~dp0debloat\apps_%SERIAL%.txt"
adb %ADBSEL% shell pm list packages %LPO% > "%LST%"
echo.
call :c 0A "  Guardado en: "&echo %LST%
echo.
call :c 0E "  Se abrira para que copies el nombre (ej: com.facebook.katana)."
echo.
pause
start "" notepad "%LST%"
goto debloatmenu

:debloatone
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
echo.
call :c 0E "  Escribe el nombre del paquete a quitar (ej: com.facebook.katana):"
echo.
set "PK="
set /p "PK=  Paquete: "
if not defined PK goto debloatmenu
echo.
call :c 0C "  Se quitara '%PK%' para el usuario 0. Es reversible con la opcion [2]."
echo.
set "OK="
set /p "OK=  Escribe SI en mayusculas para continuar: "
if not "%OK%"=="SI" goto debloatmenu
set "LOG=%~dp0debloat\log_%SERIAL%.txt"
echo. >> "%LOG%"
echo ==== %date% %time% (manual) ==== >> "%LOG%"
set "RES="
for /f "delims=" %%r in ('adb %ADBSEL% shell pm uninstall -k --user 0 %PK% 2^>^&1') do set "RES=%%r"
echo %RES% | find /i "Success" >nul
if errorlevel 1 (
	call :c 0C "  No se pudo quitar: %RES%"
) else (
	echo %PK%>>"%LOG%"
	call :c 0A "  Hecho: %PK%"
)
echo.
pause
goto debloatmenu

:debloatrun
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
echo.
call :c 0C "  Se quitaran los paquetes marcados como SEGUROS para el usuario 0."
echo.
call :c 0E "  Es reversible con la opcion [2]. Se guarda un registro en debloat\log_<serial>.txt"
echo.
set "OK="
set /p "OK=  Escribe SI en mayusculas para continuar: "
if not "%OK%"=="SI" goto debloatmenu
set "LOG=%~dp0debloat\log_%SERIAL%.txt"
echo. >> "%LOG%"
echo ==== %date% %time% ==== >> "%LOG%"
setlocal EnableDelayedExpansion
set "OKN=0"
set "FAILN=0"
for /f "usebackq eol=# tokens=*" %%p in ("%~dp0debloat\uad_recommended.txt") do (
	set "RES="
	for /f "delims=" %%r in ('adb %ADBSEL% shell pm uninstall -k --user 0 %%p 2^>^&1') do set "RES=%%r"
	echo !RES! | find /i "Success" >nul
	if errorlevel 1 (
		set /a FAILN+=1
	) else (
		set /a OKN+=1
		echo %%p>>"!LOG!"
	)
)
echo.
call :c 0A "  Listo. Quitados: !OKN!   No aplicables o fallidos: !FAILN!"
echo.
call :c 0E "  Los que no existen en este equipo fallan sin problema."
echo.
endlocal
pause
goto debloatmenu

:debloatrestore
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
echo.
set "PK="
set /p "PK=  Nombre del paquete a restaurar (ej: com.android.chrome): "
if not defined PK goto debloatmenu
adb %ADBSEL% shell cmd package install-existing --user 0 %PK%
echo.
call :c 0A "  Hecho."
echo.
pause
goto debloatmenu

:brickmenu
cls
echo.
call :c 05 "     RECUPERACION DE EQUIPO  (solo firmware OFICIAL)     "
echo.
echo.
call :c 0E "   [1] "&call :c 06 "DIAGNOSTICO FASTBOOT (marca, bootloader, slot)"
echo.
call :c 0E "   [2] "&call :c 06 "EJECUTAR SCRIPT OFICIAL DE FLASHEO (carpeta descargada)"
echo.
call :c 0E "   [3] "&call :c 06 "GUIA: EDL / BROM / DOWNLOAD (servicio oficial)"
echo.
call :c 0E "   [0] "&call :c 06 "VOLVER"
echo.
echo.
set "bk="
set /p "bk=  ╚═════►  SELECCIONE UNA OPCION: "
if "%bk%"=="1" goto brickdiag
if "%bk%"=="2" goto brickscript
if "%bk%"=="3" goto brickguide
if "%bk%"=="0" goto toolsadb
goto brickmenu

:brickdiag
cls
fastboot devices 2>nul | find /i "fastboot" >nul
if errorlevel 1 goto brick_nofb
echo.
for %%v in (product unlocked current-slot slot-count) do (
	for /f "tokens=1,* delims=:" %%a in ('fastboot getvar %%v 2^>^&1 ^| findstr /i /b "%%v"') do call :c 0E "  %%v : " & call :c 06 "%%b"
	echo.
)
echo.
call :c 0E "  Si 'unlocked' es 'no', el equipo NO aceptara imagenes sin firmar (Pixel, Xiaomi, Motorola, etc.)."
echo.
pause
goto brickmenu

:brickscript
cls
fastboot devices 2>nul | find /i "fastboot" >nul
if errorlevel 1 goto brick_nofb
echo.
call :c 0E "  Arrastra aqui la CARPETA del firmware OFICIAL descargado (la que trae flash-all.bat, flash_all.bat o flashfile):"
echo.
set "FWDIR="
set /p "FWDIR=  CARPETA: "
set "FWDIR=%FWDIR:"=%"
if not exist "%FWDIR%\" (
	call :c 0C "  Carpeta no encontrada."
	echo.
	pause
	goto brickmenu
)
set "FWSCRIPT="
for %%s in (flash-all.bat flash_all.bat flashall.bat flash_all_except_storage.bat flash_all_except_data_storage.bat) do if exist "%FWDIR%\%%s" if not defined FWSCRIPT set "FWSCRIPT=%%s"
if not defined FWSCRIPT (
	call :c 0C "  No encontre un script de flasheo oficial en esa carpeta. Se cancela."
	echo.
	pause
	goto brickmenu
)
echo.
call :c 0E "  Script encontrado: "&call :c 06 "%FWSCRIPT%"
echo.
call :c 0C "  ADVERTENCIA: flash-all borra los datos del telefono (salvo flash_all_except_storage)."
echo.
call :c 0C "  Haz primero el respaldo de Fase 2 (opcion 5) si necesitas efs/persist. No sirve con el bootloader bloqueado."
echo.
set "OK="
set /p "OK=  Escribe SI en mayusculas para continuar: "
if not "%OK%"=="SI" goto brickmenu
pushd "%FWDIR%"
call "%FWSCRIPT%"
popd
echo.
call :c 0A "  Script terminado. Revisa la salida: si dice FAILED, no reinicies; consulta al servicio oficial."
echo.
pause
goto brickmenu

:brickguide
cls
echo.
call :c 05 "   GUIA DE RECUPERACION QUE NO AUTOMATIZO"
echo.
echo.
call :c 06 "  EDL (Qualcomm 9008) y BROM (MediaTek): requieren autorizacion del fabricante"
echo.
call :c 06 "  o un programador firmado. Lleva el equipo a servicio oficial o centro autorizado."
echo.
call :c 06 "  Samsung: si entra en Download, usa su firmware oficial (la opcion se agrega con Heimdall)."
echo.
call :c 06 "  Huawei/Honor: eRecovery o HiSuite oficial. Nokia/HMD: Nokia Software Updater."
echo.
echo.
pause
goto brickmenu

:brick_nofb
echo.
call :c 0C "  No hay equipo en modo FASTBOOT. Apagalo y entra con Vol- + USB (o el comando de tu marca)."
echo.
pause
goto brickmenu

:samfwmenu
cls
set "SLEXE=%~dp0samloader\samloader-x64.exe"
if /I "%PROCESSOR_ARCHITECTURE%"=="ARM64" set "SLEXE=%~dp0samloader\samloader-arm64.exe"
if /I "%PROCESSOR_ARCHITEW6432%"=="ARM64" set "SLEXE=%~dp0samloader\samloader-arm64.exe"
if not exist "%SLEXE%" (
	call :c 0C "  Falta el binario de samloader (ver samloader\NOTICE.txt)."
	echo.
	pause
	goto toolsadb
)
echo.
call :c 05 "     FIRMWARE SAMSUNG  (descarga oficial via samloader)     "
echo.
echo.
call :c 0E "   [1] "&call :c 06 "VER ULTIMA VERSION DISPONIBLE"
echo.
call :c 0E "   [2] "&call :c 06 "DESCARGAR FIRMWARE OFICIAL"
echo.
call :c 0E "   [3] "&call :c 06 "FLASHEAR FIRMWARE DESCARGADO (modo Download)"
echo.
call :c 0E "   [4] "&call :c 06 "FRIJA - ALTERNATIVA GRAFICA (abre fuente oficial)"
echo.
call :c 0E "   [0] "&call :c 06 "VOLVER"
echo.
echo.
call :c 0E "   [1] y [2] no requieren conectar el equipo. Necesitas MODELO (ej: SM-A325M) y CSC/REGION (ej: COO, UNE, XAA)."
echo.
echo.
set "sf="
set /p "sf=  ╚═════►  SELECCIONE UNA OPCION: "
if "%sf%"=="1" goto samfwcheck
if "%sf%"=="2" goto samfwdl
if "%sf%"=="3" goto samfwflash
if "%sf%"=="4" goto samfwfrija
if "%sf%"=="0" goto toolsadb
goto samfwmenu

:samfwfrija
cls
echo.
call :c 05 "   FRIJA  -  DESCARGADOR GRAFICO DE FIRMWARE SAMSUNG"
echo.
echo.
call :c 06 "  Frija es una herramienta GRAFICA de terceros (freeware) para descargar"
echo.
call :c 06 "  firmware oficial de Samsung. No viene incluida: se abre su fuente oficial"
echo.
call :c 06 "  (hilo de XDA del autor) para que la descargues tu desde ahi."
echo.
echo.
call :c 0E "  Nota: este tool ya descarga y flashea firmware con samloader (opciones"
echo.
call :c 0E "  1 a 3). Frija es solo una alternativa grafica para la descarga."
echo.
echo.
start "" "%CFG_FRIJA%"
call :c 0A "  Abriendo la fuente oficial de Frija en el navegador..."
echo.
echo.
pause
goto samfwmenu

:samfwcheck
cls
echo.
set "SFM="
set /p "SFM=  MODELO (ej: SM-A325M): "
if not defined SFM goto samfwmenu
set "SFR="
set /p "SFR=  CSC / REGION (ej: COO): "
if not defined SFR goto samfwmenu
echo.
call :c 0E "  Consultando servidores de Samsung... "
echo.
"%SLEXE%" check-update -m %SFM% -r %SFR% -a
echo.
pause
goto samfwmenu

:samfwdl
cls
echo.
set "SFM="
set /p "SFM=  MODELO (ej: SM-A325M): "
if not defined SFM goto samfwmenu
set "SFR="
set /p "SFR=  CSC / REGION (ej: COO): "
if not defined SFR goto samfwmenu
set "SFO=%~dp0FIRMWARE\%SFM%_%SFR%"
mkdir "%SFO%" 2>nul
echo.
call :c 0E "  Descargando la ultima version oficial a:"
echo  %SFO%
echo.
call :c 0E "  Esto puede tardar (son varios GB). No cierres la ventana."
echo.
"%SLEXE%" download -m %SFM% -r %SFR% -d "%SFO%"
echo.
call :c 0A "  PROCESO TERMINADO. Revisa la carpeta y la salida de arriba."
echo.
pause
goto samfwmenu

:samfwflash
cls
echo.
call :c 05 "   FLASHEAR FIRMWARE SAMSUNG OFICIAL  (modo Download)"
echo.
echo.
call :c 0C "  ADVERTENCIA: si se interrumpe el proceso el equipo puede quedar sin"
echo.
call :c 0C "  arrancar. Haz antes el BACKUP ANTI-BRICK (menu Herramientas, opcion 5)."
echo.
call :c 0E "  Necesitas el driver USB Samsung (menu 6) y el equipo en modo DOWNLOAD."
echo.
echo.
set "FWDIR="
set /p "FWDIR=  Carpeta del firmware descargado (FIRMWARE\MODELO_REGION): "
set "FWDIR=%FWDIR:"=%"
if not exist "%FWDIR%\" (
	call :c 0C "  Carpeta no encontrada."
	echo.
	pause
	goto samfwmenu
)
set "HASTAR="
for %%f in ("%FWDIR%\*.tar.md5") do set "HASTAR=1"
if not defined HASTAR (
	for %%z in ("%FWDIR%\*.zip") do (
		call :c 0E "  Extrayendo firmware con 7za, espera... "
		echo.
		"%~dp07za.exe" x "%%z" -o"%FWDIR%" -y >nul
	)
)
set "FBL=" & for %%f in ("%FWDIR%\BL_*.tar.md5") do set "FBL=%%~nxf"
set "FAP=" & for %%f in ("%FWDIR%\AP_*.tar.md5") do set "FAP=%%~nxf"
set "FCP=" & for %%f in ("%FWDIR%\CP_*.tar.md5") do set "FCP=%%~nxf"
set "FCSC=" & for %%f in ("%FWDIR%\HOME_CSC_*.tar.md5") do set "FCSC=%%~nxf"
set "CSCWIPE=0"
if not defined FCSC (
	for %%f in ("%FWDIR%\CSC_*.tar.md5") do set "FCSC=%%~nxf"
	if defined FCSC set "CSCWIPE=1"
)
if not defined FAP (
	call :c 0C "  No encontre AP_*.tar.md5 en esa carpeta. Descarga primero (opcion 2)."
	echo.
	pause
	goto samfwmenu
)
echo.
call :c 0E "  Archivos detectados:"
echo.
echo    BL  : %FBL%
echo    AP  : %FAP%
echo    CP  : %FCP%
echo    CSC : %FCSC%
echo.
if "%CSCWIPE%"=="1" call :c 0C "  Aviso: solo hay CSC (no HOME_CSC). Esto BORRA los datos del equipo."
echo.
set "ARGS=flash --wait"
if defined FBL set "ARGS=%ARGS% --BL %FBL%"
if defined FAP set "ARGS=%ARGS% --AP %FAP%"
if defined FCP set "ARGS=%ARGS% --CP %FCP%"
if defined FCSC set "ARGS=%ARGS% --CSC %FCSC%"
echo.
call :c 0C "  Vas a flashear firmware OFICIAL en este equipo."
echo.
set "OK="
set /p "OK=  Escribe FLASHEAR en mayusculas para continuar: "
if not "%OK%"=="FLASHEAR" goto samfwmenu
echo.
call :c 0E "  Pon el equipo en modo DOWNLOAD (apagado: Vol- + Vol+ y conecta USB)."
echo.
call :c 0E "  samloader esperara a que conectes (--wait). No desconectes durante el proceso."
echo.
pushd "%FWDIR%"
"%SLEXE%" %ARGS%
popd
echo.
call :c 0A "  PROCESO TERMINADO. Revisa la salida: si dice error, NO reinicies a la"
echo.
call :c 0A "  fuerza; vuelve a intentar o consulta el servicio oficial."
echo.
pause
goto samfwmenu

:frpoficial
cls
echo.
call :c 05 "     CUENTA GOOGLE / FRP  -  PROCESO OFICIAL     "
echo.
echo.
call :c 0C "  Esta herramienta NO salta el FRP ni la cuenta Google."
echo.
call :c 0C "  El FRP protege contra robo: saltarlo sin ser el dueno es ilegal"
echo.
call :c 0C "  y pone en riesgo tu taller. Aqui esta el camino correcto y cobrable."
echo.
echo.
call :c 0E "  1) PIDE PRUEBA DE PROPIEDAD AL CLIENTE:"
echo.
call :c 06 "     factura o ticket de compra, o caja con el IMEI que coincide."
echo.
call :c 06 "     Si no puede probar que es suyo, no continues: puede ser robado."
echo.
echo.
call :c 0E "  2) RECUPERAR LA CUENTA (lo hace el cliente, con su prueba):"
echo.
call :c 06 "     - Google: google.com/accounts/recovery"
echo.
call :c 06 "     - Samsung: account.samsung.com (Buscar mi movil / reset remoto)"
echo.
call :c 06 "     - Xiaomi: account.xiaomi.com   Mi/Redmi account"
echo.
call :c 06 "     - Huawei: id.huawei.com"
echo.
echo.
call :c 0E "  3) SI ES EQUIPO DE OPERADOR CON CANDADO DE RED:"
echo.
call :c 06 "     el operador entrega el codigo/libera cuando el equipo esta pagado."
echo.
echo.
call :c 0E "  4) ALTERNATIVA LIMPIA QUE SI PUEDES OFRECER:"
echo.
call :c 06 "     reinstalar firmware OFICIAL (opcion 7 u 8). No quita el FRP, pero"
echo.
call :c 06 "     revive el equipo y es un servicio cobrable y legitimo."
echo.
echo.
call :c 04 "  Documenta siempre la prueba de propiedad: te protege a ti."
echo.
echo.
pause
goto toolsadb

:battdiag
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
set "bl=" & for /f "tokens=2 delims=:" %%a in ('adb %ADBSEL% shell dumpsys battery ^| findstr /i /c:"level:"') do set "bl=%%a"
set "bs=" & for /f "tokens=2 delims=:" %%a in ('adb %ADBSEL% shell dumpsys battery ^| findstr /i /c:"status:"') do set "bs=%%a"
set "bh=" & for /f "tokens=2 delims=:" %%a in ('adb %ADBSEL% shell dumpsys battery ^| findstr /i /c:"health:"') do set "bh=%%a"
set "bt=" & for /f "tokens=2 delims=:" %%a in ('adb %ADBSEL% shell dumpsys battery ^| findstr /i /c:"temperature:"') do set "bt=%%a"
set "bv=" & for /f "tokens=2 delims=:" %%a in ('adb %ADBSEL% shell dumpsys battery ^| findstr /i /c:"voltage:"') do set "bv=%%a"
set "btec=" & for /f "tokens=2 delims=:" %%a in ('adb %ADBSEL% shell dumpsys battery ^| findstr /i /c:"technology:"') do set "btec=%%a"
set "cfd=" & for /f "delims=" %%a in ('adb %ADBSEL% shell "cat /sys/class/power_supply/battery/charge_full_design 2^>/dev/null"') do set "cfd=%%a"
set "cf=" & for /f "delims=" %%a in ('adb %ADBSEL% shell "cat /sys/class/power_supply/battery/charge_full 2^>/dev/null"') do set "cf=%%a"
set "cyc=" & for /f "delims=" %%a in ('adb %ADBSEL% shell "cat /sys/class/power_supply/battery/cycle_count 2^>/dev/null"') do set "cyc=%%a"
rem limpiar espacios de cada variable capturada
for %%v in (bl bs bh bt bv btec cfd cf cyc) do call :stripvar %%v
rem traducir codigos
set "bstxt=%bs%"
if "%bs%"=="2" set "bstxt=Cargando"
if "%bs%"=="3" set "bstxt=Descargando"
if "%bs%"=="4" set "bstxt=No carga"
if "%bs%"=="5" set "bstxt=Llena"
set "bhtxt=%bh%"
if "%bh%"=="2" set "bhtxt=BUENA"
if "%bh%"=="3" set "bhtxt=SOBRECALENTADA"
if "%bh%"=="4" set "bhtxt=MUERTA"
if "%bh%"=="5" set "bhtxt=SOBREVOLTAJE"
if "%bh%"=="6" set "bhtxt=FALLA"
if "%bh%"=="7" set "bhtxt=FRIA"
set "tempc=?"
set /a "tent=bt/10" >nul 2>&1
set /a "tdec=bt-tent*10" >nul 2>&1
if defined bt set "tempc=%tent%.%tdec% C"
set "salud=?"
if defined cfd if defined cf if not "%cfd%"=="0" set /a "salud=cf*100/cfd" >nul 2>&1
set "RPT=%~dp0BATERIA_%SERIAL%.txt"
(
echo ============== DIAGNOSTICO DE BATERIA ==============
echo Fecha        : %date% %time%
echo Serial       : %SERIAL%
echo Nivel actual : %bl%%%
echo Estado       : %bstxt%
echo Salud [SO]   : %bhtxt%
echo Temperatura  : %tempc%
echo Voltaje      : %bv% mV
echo Tecnologia   : %btec%
echo Cap. diseno  : %cfd% uAh
echo Cap. actual  : %cf% uAh
echo Salud estim. : %salud%%% [actual/diseno]
echo Ciclos       : %cyc%
echo ===================================================
echo Nota: la salud estimada y los ciclos dependen del equipo; algunos no
echo los exponen sin root y apareceran vacios.
) > "%RPT%"
type "%RPT%"
echo.
if not "%salud%"=="?" if %salud% LSS 80 call :c 0C "  Salud por debajo de 80%%: considera cambio de bateria."
echo.
call :c 0A "  GUARDADO EN: "&echo %RPT%
echo.
pause
goto toolsadb

:codesmenu
cls
echo.
call :c 05 "     CODIGOS DE PRUEBA / DIAGNOSTICO  (se marcan en el telefono)"
echo.
echo.
call :c 0E "   [1] "&call :c 06 "UNIVERSAL (casi todos)"
echo.
call :c 0E "   [2] "&call :c 06 "SAMSUNG"
echo.
call :c 0E "   [3] "&call :c 06 "XIAOMI / REDMI / POCO"
echo.
call :c 0E "   [4] "&call :c 06 "MOTOROLA"
echo.
call :c 0E "   [5] "&call :c 06 "HUAWEI / HONOR"
echo.
call :c 0E "   [6] "&call :c 06 "OPPO / REALME / ONEPLUS"
echo.
call :c 0E "   [7] "&call :c 06 "VIVO / iQOO"
echo.
call :c 0E "   [8] "&call :c 06 "MEDIATEK (Tecno/Infinix/itel y genericos)"
echo.
call :c 0E "   [9] "&call :c 06 "LG"
echo.
call :c 0E "   [0] "&call :c 06 "VOLVER"
echo.
echo.
call :c 0E "   Los codigos varian por modelo y version; algunos pueden no funcionar."
echo.
echo.
set "cc="
set /p "cc=  ╚═════►  SELECCIONE UNA MARCA: "
if "%cc%"=="1" goto codesuni
if "%cc%"=="2" goto codessam
if "%cc%"=="3" goto codesxia
if "%cc%"=="4" goto codesmoto
if "%cc%"=="5" goto codeshua
if "%cc%"=="6" goto codesoppo
if "%cc%"=="7" goto codesvivo
if "%cc%"=="8" goto codesmtk
if "%cc%"=="9" goto codeslg
if "%cc%"=="0" goto toolsadb
goto codesmenu

:codesuni
cls
call :c 05 "   CODIGOS UNIVERSALES (la mayoria de Android)"
echo.
echo.
call :prc "*#06#" "IMEI / numero(s) de serie"
call :prc "*#*#4636#*#*" "Info de telefono, bateria, uso y WiFi"
call :prc "*#*#7780#*#*" "Reset de fabrica - BORRA DATOS (conserva apps del sistema)"
call :prc "*2767*3855#" "Wipe total de fabrica - BORRA TODO, sin confirmar"
echo.
call :c 0C "  OJO: los dos ultimos BORRAN datos. No los marques por error."
echo.
pause
goto codesmenu

:codessam
cls
call :c 05 "   CODIGOS SAMSUNG"
echo.
echo.
call :prc "*#0*#" "Test de hardware (pantalla, sensores, camara, altavoz)"
call :prc "*#06#" "IMEI / serie"
call :prc "*#1234#" "Version de firmware (AP / CP / CSC)"
call :prc "*#12580*369#" "Info de hardware y software"
call :prc "*#0228#" "Estado de bateria (ADC, voltaje)"
call :prc "*#0011#" "Service mode (red / RF)"
call :prc "*#34971539#" "Info de camara"
call :prc "*#0808#" "Ajustes de puerto USB"
echo.
pause
goto codesmenu

:codesxia
cls
call :c 05 "   CODIGOS XIAOMI / REDMI / POCO"
echo.
echo.
call :prc "*#06#" "IMEI / serie"
call :prc "*#*#6484#*#*" "CIT - Test de hardware"
call :prc "*#*#64663#*#*" "CIT - Test de hardware (alternativo)"
call :prc "*#*#4636#*#*" "Info y uso"
call :prc "*#*#284#*#*" "Genera un bug report (log)"
echo.
pause
goto codesmenu

:codesmoto
cls
call :c 05 "   CODIGOS MOTOROLA"
echo.
echo.
call :prc "*#06#" "IMEI / serie"
call :prc "*#*#4636#*#*" "Info de telefono"
call :prc "*#*#2486#*#*" "Modo ingenieria / test"
call :prc "*#*#372733#*#*" "Test de servicio (segun modelo)"
echo.
pause
goto codesmenu

:codeshua
cls
call :c 05 "   CODIGOS HUAWEI / HONOR"
echo.
echo.
call :prc "*#06#" "IMEI / serie"
call :prc "*#*#2846579#*#*" "Menu de proyecto / test de hardware"
call :prc "*#*#4636#*#*" "Info y uso"
call :prc "*#*#14789632#*#*" "Info de proyecto (segun modelo)"
echo.
pause
goto codesmenu

:codesoppo
cls
call :c 05 "   CODIGOS OPPO / REALME / ONEPLUS"
echo.
echo.
call :prc "*#06#" "IMEI / serie"
call :prc "*#808#" "Modo ingenieria / test (Oppo/Realme/OnePlus)"
call :prc "*#899#" "Test de hardware (Oppo)"
call :prc "*#36446337#" "ENGMODE (OnePlus)"
call :prc "*#*#4636#*#*" "Info y uso"
echo.
pause
goto codesmenu

:codesvivo
cls
call :c 05 "   CODIGOS VIVO / iQOO"
echo.
echo.
call :prc "*#06#" "IMEI / serie"
call :prc "*#558#" "Modo de prueba / hardware"
call :prc "*#*#4636#*#*" "Info y uso"
call :prc "*#2222#" "Test (segun modelo)"
echo.
pause
goto codesmenu

:codesmtk
cls
call :c 05 "   CODIGOS MEDIATEK (Tecno / Infinix / itel y genericos MTK)"
echo.
echo.
call :prc "*#06#" "IMEI / serie"
call :prc "*#*#3646633#*#*" "EngineerMode (modo ingenieria MTK)"
call :prc "*#*#54298#*#*" "EngineerMode (alternativo)"
call :prc "*#*#4636#*#*" "Info y uso"
echo.
pause
goto codesmenu

:codeslg
cls
call :c 05 "   CODIGOS LG"
echo.
echo.
call :prc "*#06#" "IMEI / serie"
call :prc "3845#*MODELO#" "Menu de servicio oculto (pon el modelo, ej: 3845#*930#)"
call :prc "*#546368#*MODELO#" "Menu oculto (segun modelo)"
call :prc "277634#*#" "Menu de test (segun modelo)"
echo.
pause
goto codesmenu

:prc
call :c 0A "   %~1"
call :c 0E "   = %~2"
echo.
exit /b

:btncombos
cls
echo.
call :c 05 "   COMBINACIONES DE BOTONES  (equipo APAGADO salvo que se indique)"
echo.
echo.
call :c 0E "   [1] "&call :c 06 "SAMSUNG"
echo.
call :c 0E "   [2] "&call :c 06 "XIAOMI / REDMI / POCO"
echo.
call :c 0E "   [3] "&call :c 06 "MOTOROLA"
echo.
call :c 0E "   [4] "&call :c 06 "HUAWEI / HONOR"
echo.
call :c 0E "   [5] "&call :c 06 "OPPO / REALME / ONEPLUS"
echo.
call :c 0E "   [6] "&call :c 06 "VIVO / iQOO"
echo.
call :c 0E "   [7] "&call :c 06 "MEDIATEK (Tecno/Infinix/itel)"
echo.
call :c 0E "   [8] "&call :c 06 "GOOGLE PIXEL / LG"
echo.
call :c 0E "   [0] "&call :c 06 "VOLVER"
echo.
echo.
call :c 0E "   Varia por modelo. Manten los botones hasta que aparezca el modo."
echo.
echo.
set "bc="
set /p "bc=  ╚═════►  SELECCIONE UNA MARCA: "
if "%bc%"=="1" goto cmbsam
if "%bc%"=="2" goto cmbxia
if "%bc%"=="3" goto cmbmoto
if "%bc%"=="4" goto cmbhua
if "%bc%"=="5" goto cmboppo
if "%bc%"=="6" goto cmbvivo
if "%bc%"=="7" goto cmbmtk
if "%bc%"=="8" goto cmbpix
if "%bc%"=="0" goto toolsadb
goto btncombos

:cmbsam
cls
call :c 05 "   SAMSUNG"
echo.
echo.
call :prc "DOWNLOAD (Odin)" "Vol+ y Vol- juntos, luego conecta el USB al PC"
call :prc "RECOVERY" "Vol+ + Power (modelos con boton lateral: Vol+ + Bixby + Power)"
call :prc "APAGADO FORZADO" "Vol- + Power ~10 seg"
echo.
pause
goto btncombos

:cmbxia
cls
call :c 05 "   XIAOMI / REDMI / POCO"
echo.
echo.
call :prc "RECOVERY" "Vol+ + Power"
call :prc "FASTBOOT" "Vol- + Power"
call :prc "APAGADO FORZADO" "Power ~10 seg"
echo.
pause
goto btncombos

:cmbmoto
cls
call :c 05 "   MOTOROLA"
echo.
echo.
call :prc "FASTBOOT/BOOTLOADER" "Vol- + Power"
call :prc "RECOVERY" "entra a Fastboot y navega con Vol a Recovery, confirma con Power"
call :prc "APAGADO FORZADO" "Vol+ + Power ~10 seg"
echo.
pause
goto btncombos

:cmbhua
cls
call :c 05 "   HUAWEI / HONOR"
echo.
echo.
call :prc "FASTBOOT" "Vol- y conecta el USB al PC"
call :prc "RECOVERY / eRecovery" "Vol+ + Power (para eRecovery, conectado al cargador)"
call :prc "APAGADO FORZADO" "Power ~10-15 seg"
echo.
pause
goto btncombos

:cmboppo
cls
call :c 05 "   OPPO / REALME / ONEPLUS"
echo.
echo.
call :prc "RECOVERY (Oppo/Realme)" "Vol+ + Power (algunos: Vol-)"
call :prc "RECOVERY (OnePlus)" "Vol- + Power"
call :prc "FASTBOOT (OnePlus)" "Vol+ + Vol- + Power"
call :prc "APAGADO FORZADO" "Power ~10 seg"
echo.
pause
goto btncombos

:cmbvivo
cls
call :c 05 "   VIVO / iQOO"
echo.
echo.
call :prc "RECOVERY" "Vol+ + Power"
call :prc "FASTBOOT" "Vol- + Power (segun modelo)"
call :prc "APAGADO FORZADO" "Power ~12 seg"
echo.
pause
goto btncombos

:cmbmtk
cls
call :c 05 "   MEDIATEK (Tecno / Infinix / itel)"
echo.
echo.
call :prc "RECOVERY" "Vol+ + Power"
call :prc "MODO BROM (flasheo)" "equipo apagado: manten Vol- (o Vol+) y conecta el USB"
call :prc "APAGADO FORZADO" "Power ~10 seg"
echo.
pause
goto btncombos

:cmbpix
cls
call :c 05 "   GOOGLE PIXEL  /  LG"
echo.
echo.
call :prc "PIXEL - FASTBOOT" "Vol- + Power"
call :prc "PIXEL - RECOVERY" "entra a Fastboot y selecciona Recovery con Vol/Power"
call :prc "LG - RECOVERY" "Vol- + Power; al logo suelta Power y vuelve a presionarlo"
call :prc "LG - DOWNLOAD" "Vol+ y conecta el USB al PC"
echo.
pause
goto btncombos

:aiboxmenu
cls
echo.
call :c 05 "     AI BOX / CARPLAY ANDROID 15  (Netflix, YouTube, tienda de apps)"
echo.
echo.
call :c 0E "   [1] "&call :c 06 "INSTALAR TODAS LAS APK DE LA CARPETA AIBOX_APPS"
echo.
call :c 0E "   [2] "&call :c 06 "LISTAR APPS INSTALADAS POR EL USUARIO"
echo.
call :c 0E "   [3] "&call :c 06 "INFO DEL BOX (Android, modelo, pantalla, DPI)"
echo.
call :c 0E "   [4] "&call :c 06 "CAMBIAR DPI (tamano de interfaz) / RESTAURAR"
echo.
call :c 0E "   [5] "&call :c 06 "GUIA: Netflix, YouTube, tienda de apps, CarPlay inalambrico"
echo.
call :c 0E "   [6] "&call :c 06 "DIAGNOSTICO DE INTEGRACION (chip, root, particiones) A .TXT"
echo.
call :c 0E "   [0] "&call :c 06 "VOLVER"
echo.
echo.
set "ab="
set /p "ab=  ╚═════►  SELECCIONE UNA OPCION: "
if "%ab%"=="1" goto aiboxinstall
if "%ab%"=="2" goto aiboxlist
if "%ab%"=="3" goto aiboxinfo
if "%ab%"=="4" goto aiboxdpi
if "%ab%"=="5" goto aiboxguide
if "%ab%"=="6" goto aiboxdiag
if "%ab%"=="0" goto toolsadb
goto aiboxmenu

:aiboxinstall
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
set "APPDIR=%~dp0AIBOX_APPS"
if not exist "%APPDIR%\*.apk" (
	mkdir "%APPDIR%" 2>nul
	echo.
	call :c 0C "  No hay APK en: %APPDIR%"
	echo.
	call :c 0E "  Copia ahi tus APK (Netflix, YouTube, tienda de apps, etc.) y reintenta."
	echo.
	pause
	goto aiboxmenu
)
for %%f in ("%APPDIR%\*.apk") do (
	echo.
	call :c 0E "  Instalando: %%~nxf"
	echo.
	adb %ADBSEL% install -r "%%f"
)
echo.
call :c 0A "  LISTO. Revisa arriba el resultado (Success / Failure) de cada APK."
echo.
pause
goto aiboxmenu

:aiboxlist
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
echo.
adb %ADBSEL% shell pm list packages -3
echo.
pause
goto aiboxmenu

:aiboxinfo
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
echo.
for %%p in (ro.product.model ro.build.version.release ro.build.version.sdk ro.product.cpu.abi) do (
	call :c 0E "  %%p: "
	adb %ADBSEL% shell getprop %%p
)
adb %ADBSEL% shell wm size
adb %ADBSEL% shell wm density
echo.
pause
goto aiboxmenu

:aiboxdpi
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
echo.
adb %ADBSEL% shell wm density
echo.
call :c 0E "  Escribe un DPI (ej. 160, 213, 240) o R para restaurar el original:"
echo.
set "DPI="
set /p "DPI=  DPI: "
if /I "%DPI%"=="R" (
	adb %ADBSEL% shell wm density reset
) else (
	echo %DPI%| findstr /R "^[0-9][0-9][0-9]*$" >nul || (echo   Valor no valido. & pause & goto aiboxmenu)
	adb %ADBSEL% shell wm density %DPI%
)
echo.
call :c 0A "  COMANDO ENVIADO (si la pantalla queda mal, usa R para restaurar)"
echo.
pause
goto aiboxmenu

:aiboxdiag
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
set "TS=%date:~-4%-%date:~3,2%-%date:~0,2%_%time:~0,2%%time:~3,2%"
set "TS=%TS: =0%"
set "DF=%~dp0AIBOX_INFO_%TS%.txt"
echo.
call :c 0E "  Recolectando datos del box..."
echo.
echo === AI BOX DIAGNOSTICO === > "%DF%"
for %%p in (ro.product.manufacturer ro.product.model ro.product.device ro.board.platform ro.hardware ro.soc.model ro.soc.manufacturer ro.build.version.release ro.build.version.sdk ro.build.type ro.build.tags ro.build.fingerprint ro.product.cpu.abi ro.debuggable ro.secure ro.boot.verifiedbootstate ro.boot.flash.locked ro.boot.dynamic_partitions ro.product.first_api_level ro.boot.slot_suffix) do (
	echo %%p = >> "%DF%"
	adb %ADBSEL% shell getprop %%p >> "%DF%"
)
echo --- id --- >> "%DF%"
adb %ADBSEL% shell id >> "%DF%"
echo --- su --- >> "%DF%"
adb %ADBSEL% shell "which su; su -c id" >> "%DF%" 2>&1
echo --- priv-app --- >> "%DF%"
adb %ADBSEL% shell "ls -ld /product/priv-app /system/priv-app /system_ext/priv-app" >> "%DF%" 2>&1
echo --- mounts --- >> "%DF%"
adb %ADBSEL% shell "mount | grep -E ' /(system|product|vendor|system_ext) '" >> "%DF%" 2>&1
echo --- apps relacionadas --- >> "%DF%"
adb %ADBSEL% shell "pm list packages | grep -iE 'carplay|gearhead|zlink|autokit|carlink|launcher'" >> "%DF%" 2>&1
echo.
call :c 0A "  GUARDADO EN: "&echo %DF%
echo.
call :c 0E "  Pasame el contenido de ese archivo para ajustar la integracion."
echo.
pause
goto aiboxmenu

:aiboxguide
cls
echo.
call :c 05 "     GUIA AI BOX / CARPLAY ANDROID 15"
echo.
echo.
echo   * El box corre Android 15 y crea CarPlay/Android Auto inalambrico hacia el
echo     coche; Netflix, YouTube y otras apps corren en el Android del box.
echo   * TIENDA DE APPS: usa la tienda del box (Google Play si viene certificado)
echo     o una tienda alternativa. Descarga el APK de la fuente OFICIAL de cada
echo     app/tienda, copialo a AIBOX_APPS y usa la opcion [1].
echo   * NETFLIX: HD/4K depende de la certificacion Widevine L1 del box. Con L3
echo     suele verse en baja calidad. Instala solo desde fuentes oficiales.
echo   * YOUTUBE: se instala igual; si falla, actualiza Android System WebView.
echo   * Para activar ADB en el box: Ajustes - Acerca de - tocar 7 veces
echo     "Numero de compilacion" - Opciones de desarrollador - Depuracion USB.
echo   * Si no hay puerto de datos, usa ADB inalambrico (opcion E de este menu).
echo   * Respeta la ley de trafico: no veas video mientras conduces.
echo.
pause
goto aiboxmenu

:utilmenu
cls
echo.
call :c 05 "     UTILIDADES RAPIDAS ADB"
echo.
echo.
call :c 0E "   [1] "&call :c 06 "ACTIVAR ADB INALAMBRICO (WiFi)"
echo.
call :c 0E "   [2] "&call :c 06 "CAPTURA DE PANTALLA AL PC"
echo.
call :c 0E "   [0] "&call :c 06 "VOLVER"
echo.
echo.
set "u="
set /p "u=  ╚═════►  SELECCIONE UNA OPCION: "
if "%u%"=="1" goto adbwifi
if "%u%"=="2" goto scrshot
if "%u%"=="0" goto toolsadb
goto utilmenu

:adbwifi
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
echo.
call :c 0E "  Buscando la IP del equipo en WiFi (debe estar en la misma red que el PC)..."
echo.
set "DIP="
for /f "tokens=9" %%a in ('adb %ADBSEL% shell ip route 2^>nul ^| findstr wlan0') do set "DIP=%%a"
if not defined DIP (
	call :c 0C "  No pude leer la IP WiFi. Conecta el equipo a WiFi y reintenta,"
	echo.
	call :c 0C "  o mira la IP en Ajustes - Acerca del telefono - Estado."
	echo.
	pause
	goto utilmenu
)
call :c 0E "  IP detectada: "&call :c 06 "%DIP%"
echo.
adb %ADBSEL% tcpip 5555 >nul 2>&1
echo.
call :c 0E "  Conectando por WiFi..."
echo.
adb connect %DIP%:5555
echo.
call :c 0A "  Si dice 'connected', ya puedes DESCONECTAR el cable USB."
echo.
pause
goto utilmenu

:scrshot
cls
call :estado
if /I not "%DEVSTATE%"=="ADB" goto nodevadb
call :pickdevice
if errorlevel 1 goto nodevadb
set "TS=%date:~-4%-%date:~3,2%-%date:~0,2%_%time:~0,2%%time:~3,2%"
set "TS=%TS: =0%"
set "CAPDIR=%~dp0CAPTURAS"
mkdir "%CAPDIR%" 2>nul
set "SF=%CAPDIR%\shot_%SERIAL%_%TS%.png"
echo.
call :c 0E "  Tomando captura..."
echo.
adb %ADBSEL% exec-out screencap -p > "%SF%"
echo.
call :c 0A "  GUARDADA EN: "&echo %SF%
echo.
start "" "%SF%"
pause
goto utilmenu

:nodevadb
echo.
call :c 0C "  CONECTA EL DISPOSITIVO EN MODO ADB (Depuracion USB activada)"
echo.
echo.
pause
goto toolsadb


::::::::::::::DEFENDER REMOVE


:--------------------------------------
:: Arguments Section
IF "%1"== NUL GOTO :menu
IF "%1"== "/y" GOTO :removedef
IF "%1"== "/Y" GOTO :removedef
IF "%1"== "/N" GOTO :tweaksdef
IF "%1"== "/n" GOTO :tweaksdef
IF "%1"== "/e" GOTO :enabledefanti
IF "%1"== "/E" GOTO :enabledefanti
IF "%1"== "/M" GOTO :tweaksdefanti
IF "%1"== "/m" GOTO :tweaksdefanti
IF "%1"== "/R" GOTO :enabledef
IF "%1"== "/r" GOTO :enabledef
:--------------------------------------

:--------------------------------------
:menu
cls
echo --------------------------Defender Remover Script------------------------------------
echo #####################################################################################
call :c 04 "              IMPORTANTE: " &call :c 05 " DAR PERMISOS DE ADMINISTRADOR CUANDO"
echo.
call :c 05 " SE SOLICITE LAS VECES QUE PIDA, YA QUE CASA PERMISO HACE UN PROCESO DISTINTO"
echo.
echo #####################################################################################
echo.
echo Select an option:
echo.
echo Press (Y) for removing Defender and Security Components 
echo (old method, breaking Windows Updates/UWP in some version of Windows, 
echo removes files and unregisters classes)
echo.
echo Press (N) for disabling Defender and Security Components (safe)
echo Press (M) for disabling Defender Antivirus only (safe)
echo Press (E) for enabling Defender (restore actions where M is pressed)
echo Press (R) for enabling Defender and Security Components (restore actions where N is pressed)
echo.
set /P c=Select one of the options to continue: 

:: Check if the input is one of the valid keys
if /I "%c%" EQU "Y" goto :removedef
if /I "%c%" EQU "N" goto :tweaksdef
if /I "%c%" EQU "E" goto :enabledefanti
if /I "%c%" EQU "M" goto :tweaksdefanti
if /I "%c%" EQU "R" goto :enabledef

:: If none of the valid keys are pressed, do nothing
goto :eof
:--------------------------------------
:--------------------------------------
:removedef
cls
echo Killing Tasks...
for /f "delims=" %%i in (Remover\TKL.txt) do (taskkill.exe /f /im "%%i") >nul
cls
echo Removing Windows Security UWP...
for /d %%f in ("C:\Program Files\WindowsApps\Microsoft.SecHealthUI*") do (PowerRun.exe cmd.exe /c rmdir /s /q "%%f") >nul
cls
echo Applying Registry Files...
for /r %%k in (Remover\REGS\*.reg) do (PowerRun.exe regedit.exe /s "%%k") >nul
cls
echo Removing Windows Defender/Security Components Files...
for /f "delims=" %%i in (Remover\FDL.txt) do (PowerRun.exe cmd.exe /c del /f /q "%%i") 1>nul
for /f "delims=" %%i in (Remover\DDL.txt) do (PowerRun.exe cmd.exe /c rmdir /s /q "%%i") >nul
timeout /t 5 /nobreak
shutdown /r /f /t 0
goto :eof
:--------------------------------------


:--------------------------------------
:image
start /wait ISOCreator.cmd
goto :eof
:--------------------------------------

:--------------------------------------

:tweaksdef
CLS & echo Disable Defender and Security Components...
:: Disable Defender's Scheduled Tasks
PowerRun cmd.exe /k "schtasks /Change /TN "Microsoft\Windows\Windows Defender\Windows Defender Cache Maintenance" /Disable & schtasks /Change /TN "Microsoft\Windows\Windows Defender\Windows Defender Cleanup" /Disable & schtasks /Change /TN "Microsoft\Windows\Windows Defender\Windows Defender Scheduled Scan" /Disable & schtasks /Change /TN "Microsoft\Windows\Windows Defender\Windows Defender Verification" /Disable"
PowerRun.exe regedit.exe /s "DisablerS\Disable.reg" >nul
PowerRun cmd.exe /k "taskkill /f /im smartscreen.exe & taskkill /f /im MsMpEngCP.exe & taskkill /f /im MsMpEng.exe"
PowerRun.exe cmd.exe /c move /y "C:\ProgramData\Microsoft\Windows Defender" "C:\ProgramData\Microsoft\Windows Defender Ma"
PowerRun.exe cmd.exe /c move /y "C:\ProgramData\Microsoft\Windows Defender Advanced Threat Protection" "C:\ProgramData\Microsoft\Windows Defender Advanced Threat Protection Ma"
PowerRun.exe cmd.exe /c move /y "C:\Program Files\Windows Defender" "C:\Program Files\Windows Defender Ma"
PowerRun.exe cmd.exe /c move /y "C:\Program Files\Windows Defender Advanced Threat Protection" "C:\Program Files\Windows Defender Advanced Threat Protection Ma"
PowerRun.exe cmd.exe /c move /y "C:\Program Files (x86)\Windows Defender" "C:\Program Files (x86)\Windows Defender Ma"
PowerRun.exe cmd.exe /c move /y "C:\Windows\System32\smartscreen.exe" "C:\Windows\System32\smartscreen.plm"
cls & echo Antivirus and Security Components Disabled. A reboot is needed!
timeout /t 5 /nobreak
shutdown /r /f /t 0
goto :eof
:--------------------------------------

:--------------------------------------
:enabledef
CLS & echo Enable Defender and Security Components...
:: Enable Defender's Scheduled Tasks
PowerRun cmd.exe /k "schtasks /Change /TN "Microsoft\Windows\Windows Defender\Windows Defender Cache Maintenance" /Enable & schtasks /Change /TN "Microsoft\Windows\Windows Defender\Windows Defender Cleanup" /Enable & schtasks /Change /TN "Microsoft\Windows\Windows Defender\Windows Defender Scheduled Scan" /Enable & schtasks /Change /TN "Microsoft\Windows\Windows Defender\Windows Defender Verification" /Enable"
PowerRun.exe regedit.exe /s "DisablerS\Enable.reg"
PowerRun.exe cmd.exe /c move /y "C:\ProgramData\Microsoft\Windows Defender Ma" "C:\ProgramData\Microsoft\Windows Defender"
PowerRun.exe cmd.exe /c move /y "C:\ProgramData\Microsoft\Windows Defender Advanced Threat Protection Ma" "C:\ProgramData\Microsoft\Windows Defender Advanced Threat Protection"
PowerRun.exe cmd.exe /c move /y "C:\Program Files\Windows Defender Ma" "C:\Program Files\Windows Defender"
PowerRun.exe cmd.exe /c move /y "C:\Program Files\Windows Defender Advanced Threat Protection Ma" "C:\Program Files\Windows Defender Advanced Threat Protection"
PowerRun.exe cmd.exe /c move /y "C:\Program Files (x86)\Windows Defender Ma" "C:\Program Files (x86)\Windows Defender"
PowerRun.exe cmd.exe /c move /y "C:\Windows\System32\smartscreen.plm" "C:\Windows\System32\smartscreen.exe"
cls & echo Antivirus and Windows Security Components Enabled. A reboot is needed!
timeout /t 5 /nobreak
shutdown /r /f /t 0
goto :eof
:--------------------------------------

:tweaksdefanti
CLS & echo Disabling Defender...
:: Disable Defender's Scheduled Tasks
PowerRun cmd.exe /k "schtasks /Change /TN "Microsoft\Windows\Windows Defender\Windows Defender Cache Maintenance" /Disable & schtasks /Change /TN "Microsoft\Windows\Windows Defender\Windows Defender Cleanup" /Disable & schtasks /Change /TN "Microsoft\Windows\Windows Defender\Windows Defender Scheduled Scan" /Disable & schtasks /Change /TN "Microsoft\Windows\Windows Defender\Windows Defender Verification" /Disable"
PowerRun.exe regedit.exe /s "Disabler\Disable.reg" >nul
PowerRun cmd.exe /k "taskkill /f /im smartscreen.exe & taskkill /f /im MsMpEngCP.exe & taskkill /f /im MsMpEng.exe"
PowerRun.exe cmd.exe /c move /y "C:\ProgramData\Microsoft\Windows Defender" "C:\ProgramData\Microsoft\Windows Defender Ma"
PowerRun.exe cmd.exe /c move /y "C:\ProgramData\Microsoft\Windows Defender Advanced Threat Protection" "C:\ProgramData\Microsoft\Windows Defender Advanced Threat Protection Ma"
PowerRun.exe cmd.exe /c move /y "C:\Program Files\Windows Defender" "C:\Program Files\Windows Defender Ma"
PowerRun.exe cmd.exe /c move /y "C:\Program Files\Windows Defender Advanced Threat Protection" "C:\Program Files\Windows Defender Advanced Threat Protection Ma"
PowerRun.exe cmd.exe /c move /y "C:\Program Files (x86)\Windows Defender" "C:\Program Files (x86)\Windows Defender Ma"
PowerRun.exe cmd.exe /c move /y "C:\Windows\System32\smartscreen.exe" "C:\Windows\System32\smartscreen.plm"
cls & echo Antivirus disabled. A reboot is needed!
timeout /t 5 /nobreak
shutdown /r /f /t 2
goto :eof
:--------------------------------------

:--------------------------------------
:enabledefanti
CLS & echo Enable Defender...
:: Enable Defender's Scheduled Tasks
PowerRun cmd.exe /k "schtasks /Change /TN "Microsoft\Windows\Windows Defender\Windows Defender Cache Maintenance" /Enable & schtasks /Change /TN "Microsoft\Windows\Windows Defender\Windows Defender Cleanup" /Enable & schtasks /Change /TN "Microsoft\Windows\Windows Defender\Windows Defender Scheduled Scan" /Enable & schtasks /Change /TN "Microsoft\Windows\Windows Defender\Windows Defender Verification" /Enable"
PowerRun.exe regedit.exe /s "Disabler\Enable.reg"
PowerRun.exe cmd.exe /c move /y "C:\ProgramData\Microsoft\Windows Defender Ma" "C:\ProgramData\Microsoft\Windows Defender"
PowerRun.exe cmd.exe /c move /y "C:\ProgramData\Microsoft\Windows Defender Advanced Threat Protection Ma" "C:\ProgramData\Microsoft\Windows Defender Advanced Threat Protection"
PowerRun.exe cmd.exe /c move /y "C:\Program Files\Windows Defender Ma" "C:\Program Files\Windows Defender"
PowerRun.exe cmd.exe /c move /y "C:\Program Files\Windows Defender Advanced Threat Protection Ma" "C:\Program Files\Windows Defender Advanced Threat Protection"
PowerRun.exe cmd.exe /c move /y "C:\Program Files (x86)\Windows Defender Ma" "C:\Program Files (x86)\Windows Defender"
PowerRun.exe cmd.exe /c move /y "C:\Windows\System32\smartscreen.plm" "C:\Windows\System32\smartscreen.exe"
cls & echo Antivirus Enabled. A reboot is needed!
timeout /t 5 /nobreak
shutdown /r /f /t 0
:--------------------------------------

:--------------------------------------
:eof
:: End of script, do nothing
exit
:--------------------------------------


:soon
echo.
echo.
echo -------------------------------------------------------------------------------------
echo.
echo     ____  ___   __  __  ___  _   _   ____   ____    ___    ___   _   _ 
echo    / ___^|/ _ \ ^|  \/  ^|^|_ _^|^| \ ^| ^| / ___^| / ___^|  / _ \  / _ \ ^| \ ^| ^|
echo   ^| ^|   ^| ^| ^| ^|^| ^|\/^| ^| ^| ^| ^|  \^| ^|^| ^|  _  \___ \ ^| ^| ^| ^|^| ^| ^| ^|^|  \^| ^|
echo   ^| ^|___^| ^|_^| ^|^| ^|  ^| ^| ^| ^| ^| ^|\  ^|^| ^|_^| ^|  ___) ^|^| ^|_^| ^|^| ^|_^| ^|^| ^|\  ^|
echo    \____^|\___/ ^|_^|  ^|_^|^|___^|^|_^| \_^| \____^| ^|____/  \___/  \___/ ^|_^| \_^|
echo.
echo --------------------------------------------------------------------------------------
pause
goto:inicio
:noroot
		echo.
		call :c 0E "  ********************************************"
		echo.
		call :c 0E "  *    EL EQUIPO DEBE ESTAR ROOTEADO         *"
		echo.
		call :c 0E "  *    ROOTEE O ENTREGUE PERMISOS SHELL      *"
		echo.
		call :c 0E "  ********************************************"
		echo.
		echo.
		echo.
	pause
goto:inicio

:fastbootreadxiaomi
		fastboot devices -l | find "fastboot" >nul
		if errorlevel 1 (
			goto:fastbootreadnc
		) else (
			goto:fastbootreadmi1
		)
		:fastbootreadmi1
		call :c 0E " DECTECTANDO PROCESADOR	: "
		set "cpudetect= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar kernel 2^>^&1 ^| findstr kernel') do set "cpudetect=%%a" >nul
		if "%cpudetect%"=="lk" (
			goto:fastbootreadmimtk
		) else (
			goto:fastbootreadmiqcom
		)
		:fastbootreadmiqcom
		call :c 0C "QUALCOMM"
		echo. 
		set "codename= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar product 2^>^&1 ^| findstr product') do set "codename=%%a"
		set "serialno= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar serialno 2^>^&1 ^| findstr serialno') do set "serialno=%%a"
		set "memorytype= "
		for /f "tokens=2-3 delims=: " %%a in ('fastboot getvar variant 2^>^&1 ^| findstr variant') do set "memorytype=%%a %%b"
		set "bootloaderlock= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar unlocked 2^>^&1 ^| findstr unlocked') do set "bootloaderlock=%%a"
		if "%bootloaderlock%"=="no" (set "bootloaderlock=LOCKED") else (set "bootloaderlock=UNLOCKED")
		set "hwrev= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar hw-revision 2^>^&1 ^| findstr hw-revision') do set "hwrev=%%a"
		set "boardver= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar board_version 2^>^&1 ^| findstr board_version') do set "boardver=%%a"
		set "slotsim= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar slot-count 2^>^&1 ^| findstr slot-count') do set "slotsim=%%a"
		set "sistemab= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar current-slot 2^>^&1 ^| findstr current-slot') do set "sistemab=%%a"
		set "arb= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar anti 2^>^&1 ^| findstr anti') do set "arb=%%a"
		set "frpmi= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar frp 2^>^&1 ^| findstr frp') do set "frpmi=%%a"
		echo.
		call :c 0E " CODENAME		: "&call :c 06 "%codename%"
		echo.
		call :c 0E " SERIAL NUMBER		: "&call :c 06 "%serialno%"
		echo.
		call :c 0E " IP PUBLICA		: "&call :c 06 "%ippublica%"
		echo.
		call :c 0E " TIPO DE MEMORIA	: "&call :c 06 "%memorytype%"
		echo.
		call :c 0E " BOOTLOADER		: "&call :c 06 "%bootloaderlock%"
		echo.
		call :c 0E " BOARD VERSION		: "&call :c 06 "%boardver%"
		echo.
		call :c 0E " REV HARDWARE		: "&call :c 06 "%hwrev%"
		echo.
		call :c 0E " SLOT SIM		: "&call :c 06 "%slotsim%"
		echo.
		call :c 0E " ANTIROLLBACK		: "&call :c 06 "%arb%"
		echo.
		call :c 0E " FRP			: "&call :c 06 "%frpmi%"
		echo.
		exit/b
		
		:fastbootreadmimtk
		call :c 0C "MEDIATEK"
		echo. 
		set "codename= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar product 2^>^&1 ^| findstr product') do set "codename=%%a"
		set "serialno= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar serialno 2^>^&1 ^| findstr serialno') do set "serialno=%%a"
		set "frpmi= "
		for /f "tokens=1-3 delims=: " %%a in ('fastboot getvar has-slot:frp 2^>^&1 ^| findstr has-slot:frp') do set "frpmi=%%c"
		set "bootloaderlock= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar unlocked 2^>^&1 ^| findstr unlocked') do set "bootloaderlock=%%a"
		if "%bootloaderlock%"=="no" (set "bootloaderlock=LOCKED") else (set "bootloaderlock=UNLOCKED")
		set "hwrev= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar hw-revision 2^>^&1 ^| findstr hw-revision') do set "hwrev=%%a"
		set "slotsim= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar slot-count 2^>^&1 ^| findstr slot-count') do set "slotsim=%%a"
		set "arb= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar anti 2^>^&1 ^| findstr anti') do set "arb=%%a"
		set "sistemab= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar current-slot 2^>^&1 ^| findstr current-slot') do set "sistemab=%%a"
		echo.
		call :c 0E " CODENAME		: "&call :c 06 "%codename%"
		echo.
		call :c 0E " SERIAL NUMBER		: "&call :c 06 "%serialno%"
		echo.
		call :c 0E " IP PUBLICA		: "&call :c 06 "%ippublica%"
		echo.
		call :c 0E " SLOT SISTEMA		: "&call :c 06 "%sistemab%"
		echo.
		call :c 0E " BOOTLOADER		: "&call :c 06 "%bootloaderlock%"
		echo.
		call :c 0E " REV HARDWARE		: "&call :c 06 "%hwrev%"
		echo.
		call :c 0E " SLOT SIM		: "&call :c 06 "%slotsim%"
		echo.
		call :c 0E " ANTIROLLBACK		: "&call :c 06 "%arb%"
		echo.
		call :c 0E " FRP			: "&call :c 06 "%frpmi%"
		echo.
		exit/b
		
:fastbootreadmoto
		fastboot devices -l | find "fastboot" >nul
		if errorlevel 1 (
			goto:fastbootreadnc
		) else (
			goto:fastbootreadmoto1
		)
		:fastbootreadmoto1
		call :c 0E " DECTECTANDO PROCESADOR	: "
		set "cpudetect= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar kernel 2^>^&1 ^| findstr kernel') do set "cpudetect=%%a" >nul
		if "%cpudetect%"=="lk" (
			goto:fastbootreadmotomtk
		) else (
		set "cid= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar cid 2^>^&1 ^| findstr cid') do set "cid=%%a" >nul
		if not "cid"==" " (
			goto:fastbootreadmotoqcom
		) else (
			goto:fastbootreadmotospd
		)
		:fastbootreadmotoqcom
		call :c 0C "QUALCOMM"
		echo. 
		set "codename= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar product 2^>^&1 ^| findstr product') do set "codename=%%a"
		set "serialno= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar serialno 2^>^&1 ^| findstr serialno') do set "serialno=%%a"
		set "memorytype= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar storage-type 2^>^&1 ^| findstr storage-type') do set "memorytype=%%a"
		set "bootloaderlock= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar unlocked 2^>^&1 ^| findstr unlocked') do set "bootloaderlock=%%a"
		set "carrierid= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar ro.carrier 2^>^&1 ^| findstr ro.carrier') do set "carrierid=%%a"
		set "slotsim= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar slot-count 2^>^&1 ^| findstr slot-count') do set "slotsim=%%a"
		set "modelo= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar sku 2^>^&1 ^| findstr sku') do set "modelo=%%a"
		set "imeimoto= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar imei 2^>^&1 ^| findstr imei') do set "imeimoto=%%a"
		set "frpmoto= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar frp-state 2^>^&1 ^| findstr frp-state') do set "frpmoto=%%a"
		set "idbat= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar battid 2^>^&1 ^| findstr battid') do set "idbat=%%a"
		set "cidmoto= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar cid 2^>^&1 ^| findstr cid') do set "cidmoto=%%a"
		set "cpumoto= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar cpu 2^>^&1 ^| findstr cpu') do set "cpumoto=%%a"
		set "sistemab= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar current-slot 2^>^&1 ^| findstr current-slot') do set "sistemab=%%a"
		set "emmcmoto= "
		for /f "tokens=2-3 delims=: " %%a in ('fastboot getvar emmc 2^>^&1 ^| findstr emmc') do set "emmcmoto=%%a %%b"
		set "rammoto= "
		for /f "tokens=2-3 delims=: " %%a in ('fastboot getvar ram 2^>^&1 ^| findstr ram') do set "rammoto=%%a %%b"
		echo.
		call :c 0E " MODELO			: "&call :c 06 "%modelo%"
		echo.
		call :c 0E " SERIAL NUMBER		: "&call :c 06 "%serialno%"
		echo.
		call :c 0E " IMEI			: "&call :c 06 "%imeimoto%"
		echo.
		call :c 0E " IP PUBLICA		: "&call :c 06 "%ippublica%"
		echo.
		call :c 0E " TIPO DE MEMORIA	: "&call :c 06 "%memorytype%"
		echo.
		call :c 0E " ALMACENAMIENTO		: "&call :c 06 "%emmcmoto%"
		echo.
		call :c 0E " RAM			: "&call :c 06 "%rammoto%"
		echo.
		call :c 0E " CPU			: "&call :c 06 "%cpumoto%"
		echo.
		call :c 0E " CID			: "&call :c 06 "%cidmoto%"
		echo.
		call :c 0E " BOOTLOADER 		: "&call :c 06 "%bootloaderlock%"
		echo.
		call :c 0E " ID BATERIA		: "&call :c 06 "%idbat%"
		echo.
		call :c 0E " SLOT SIM		: "&call :c 06 "%slotsim%"
		echo.
		call :c 0E " CODENAME		: "&call :c 06 "%codename%"
		echo.
		call :c 0E " CARRIER ID		: "&call :c 06 "%carrierid%"
		echo.
		call :c 0E " FRP			: "&call :c 06 "%frpmoto%"
		echo.
		echo.
		echo.
		echo off | clip
		(
		echo IP PUB: %ippublica%
		echo SN: %serialno%
		echo MODELO: %modelo%
		echo IMEI: %imeimoto%
		)| clip
		call :c 0E " SE HA COPIADO IP, SN, MODELO E IMEI EN EL PORTAPAPELES"
		
		exit/b
		
		:fastbootreadmotomtk
		call :c 0C "MEDIATEK"
		echo. 
		set "codename= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar product 2^>^&1 ^| findstr product') do set "codename=%%a"
		set "serialno= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar serialno 2^>^&1 ^| findstr serialno') do set "serialno=%%a"
		set "memorytype= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar variant 2^>^&1 ^| findstr variant') do set "memorytype=%%a"
		set "bootloaderlock= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar unlocked 2^>^&1 ^| findstr unlocked') do set "bootloaderlock=%%a"
		if "%bootloaderlock%"=="no" (set "bootloaderlock=LOCKED") else (set "bootloaderlock=UNLOCKED")
		set "carrierid= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar ro.carrier.ontim 2^>^&1 ^| findstr ro.carrier.ontim') do set "carrierid=%%a"
		set "slotsim= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar slot-count 2^>^&1 ^| findstr slot-count') do set "slotsim=%%a"
		set "modelo= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar ro.boot.hardware.sku 2^>^&1 ^| findstr ro.boot.hardware.sku') do set "modelo=%%a"
		set "sistemab= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar current-slot 2^>^&1 ^| findstr current-slot') do set "sistemab=%%a"
		set "frpmoto= "
		for /f "tokens=1-3 delims=: " %%a in ('fastboot getvar has-slot:frp 2^>^&1 ^| findstr has-slot:frp') do set "frpmoto=%%c"
		echo.
		call :c 0E " MODELO			: "&call :c 06 "%modelo%"
		echo.
		call :c 0E " SERIAL NUMBER		: "&call :c 06 "%serialno%"
		echo.
		call :c 0E " IP PUBLICA		: "&call :c 06 "%ippublica%"
		echo.
		call :c 0E " BOOTLOADER 		: "&call :c 06 "%bootloaderlock%"
		echo.
		call :c 0E " SLOT SIM		: "&call :c 06 "%slotsim%"
		echo.
		call :c 0E " CODENAME		: "&call :c 06 "%codename%"
		echo.
		call :c 0E " CARRIER ID		: "&call :c 06 "%carrierid%"
		echo.
		call :c 0E " SLOT SISTEMA		: "&call :c 06 "%sistemab%"
		echo.
		call :c 0E " FRP			: "&call :c 06 "%frpmoto%"
		echo.
		echo.
		echo.
		echo off | clip
		(
		echo MODELO: %modelo%
		echo SN: %serialno%
		echo IP PUB: %ippublica%
		)| clip
		call :c 0E " SE HA COPIADO MODELO, SN, IP EN EL PORTAPAPELES"
		exit/b
		
		:fastbootreadmotospd
		call :c 0C "SPREADTRUM"
		echo. 
		set "codename= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar product 2^>^&1 ^| findstr product') do set "codename=%%a"
		set "carrierid= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar ro.carrier.ontim 2^>^&1 ^| findstr ro.carrier.ontim') do set "carrierid=%%a"
		set "modelo= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar sku 2^>^&1 ^| findstr sku') do set "modelo=%%a"
		set "imeimoto= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar imei 2^>^&1 ^| findstr imei') do set "imeimoto=%%a"
		set "slotsim= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar persist.radio.multisim.config 2^>^&1 ^| findstr persist.radio.multisim.config') do set "slotsim=%%a"
		echo.
		call :c 0E " MODELO			: "&call :c 06 "%modelo%"
		echo.
		call :c 0E " SERIAL NUMBER		: "&call :c 06 "%serialno%"
		echo.
		call :c 0E " IMEI			: "&call :c 06 "%imeimoto%"
		echo.
		call :c 0E " IP PUBLICA		: "&call :c 06 "%ippublica%"
		echo.
		call :c 0E " SLOT SIM		: "&call :c 06 "%slotsim%"
		echo.
		call :c 0E " CODENAME		: "&call :c 06 "%codename%"
		echo.
		echo.
		echo.
		echo off | clip
		(
		echo MODELO: %modelo%
		echo SN: %serialno%
		echo IMEI: %imeimoto%
		echo IP PUB: %ippublica%
		)| clip
		call :c 0E " SE HA COPIADO MODELO, SN, IMEI, IP EN EL PORTAPAPELES"
		exit/b
		
:fastbootreadnc
		call :c 0E "  *******************************************************************"
		echo.
		call :c 0E "  * DISPOSITIVO NO DETECTADO, FAVOR CONECTE EL EQUIPO EN FASTBOOT   *"
		echo.
		call :c 0E "  *******************************************************************"
		echo.
		echo.
		echo.
	pause
goto:inicio

		:fastbootreadhuawei
		echo. 
		set "build= "
		for /f "tokens=2-3 delims=: " %%a in ('fastboot oem get-build-number 2^>^&1 ^| findstr bootloader') do set "build=%%a %%b"
		set "serialno= "
		for /f "tokens=1 delims=	" %%a in ('fastboot devices 2^>^&1 ^| findstr fastboot') do set "serialno=%%a"
		set "keyversion= "
		for /f "tokens=2 delims=) " %%a in ('fastboot oem get_key_version 2^>^&1 ^| findstr bootloader') do set "keyversion=%%a"
		set "bootloaderlock= "
		for /f "tokens=2 delims=) " %%a in ('fastboot oem get-bootinfo 2^>^&1 ^| findstr bootloader') do set "bootloaderlock=%%a"
		set "modelo= "
		for /f "tokens=2 delims=) " %%a in ('fastboot oem get-product-model 2^>^&1 ^| findstr bootloader') do set "modelo=%%a"
		set "androidv= "
		for /f "tokens=2 delims=:" %%a in ('fastboot oem oeminforead-ANDROID_VERSION 2^>^&1 ^| findstr bootloader') do set "androidv=%%a"
		set "fblock= "
		for /f "tokens=2-4 delims=: " %%a in ('fastboot oem lock-state info 2^>^&1 ^| findstr FB') do set "fblock=%%c"
		set "userlock= "
		for /f "tokens=2-4 delims=: " %%a in ('fastboot oem lock-state info 2^>^&1 ^| findstr USER') do set "userlock=%%c"
		set "idbat= "
		for /f "tokens=2 delims=) " %%a in ('fastboot oem battery_present_check 2^>^&1 ^| findstr bootloader') do set "idbat=%%a"
		set "vendorcountry= "
		for /f "tokens=2 delims=: " %%a in ('fastboot getvar vendorcountry 2^>^&1 ^| findstr vendorcountry') do set "vendorcountry=%%a"
		set "baseversion= "
		for /f "tokens=2-3 delims=: " %%a in ('fastboot oem oeminforead-BASE_VERSION 2^>^&1 ^| findstr bootloader') do set "baseversion=%%a %%b"
		set "customversion= "
		for /f "tokens=2-3 delims=: " %%a in ('fastboot oem oeminforead-CUSTOM_VERSION 2^>^&1 ^| findstr bootloader') do set "customversion=%%a %%b"
		set "preloadversion= "
		for /f "tokens=2-3 delims=: " %%a in ('fastboot oem oeminforead-PRELOAD_VERSION 2^>^&1 ^| findstr bootloader') do set "preloadversion=%%a %%b"
		echo.
		call :c 0E " MODELO			: "&call :c 06 "%modelo%"
		echo.
		call :c 0E " SERIAL NUMBER		: "&call :c 06 "%serialno%"
		echo.
		call :c 0E " BUILD NUMBER		: "&call :c 06 "%build%"
		echo.
		call :c 0E " VENDOR/COUNTRY		: "&call :c 06 "%vendorcountry%"
		echo.
		call :c 0E " KEY VERSION		: "&call :c 06 "%keyversion%"
		echo.
		call :c 0E " BOOTLOADER 		: "&call :c 06 "%bootloaderlock%"
		echo.
		call :c 0E " ID BATERIA		: "&call :c 06 "%idbat%"
		echo.
		call :c 0E " ANDROID		: "&call :c 06 "%androidv%"
		echo.
		call :c 0E " FB LOCKSTATE		: "&call :c 06 "%fblock%"
		echo.
		call :c 0E " USER LOCKSTATE		: "&call :c 06 "%userlock%"		
		echo.
		call :c 0E " BASE VERSION		: "&call :c 06 "%baseversion%"
		echo.
		call :c 0E " CUSTOM VERSION		: "&call :c 06 "%customversion%"
		echo.
		call :c 0E " PRELOAD VERSION	: "&call :c 06 "%preloadversion%"
		echo.
		echo.
		
		exit/b


:adbreadinfo
		adb devices -l | find "device product:" >nul 2>&1
		if errorlevel 1 (
			goto:adbreadnc
		) else (
			goto:adbread
		)
		:adbread
		set "modelo= "
		for /f "delims=" %%a in ('adb shell getprop ro.product.model') do set "modelo=%%a"
		set "build= "
		for /f "delims=" %%a in ('adb shell getprop ro.build.version.incremental') do set "build=%%a"
		set "version= "
		for /f "delims=" %%a in ('adb shell getprop ro.build.version.release') do set "version=%%a"
		set "modem= "
		for /f "delims=" %%a in ('adb shell getprop gsm.version.baseband') do set "modem=%%a"
		set "knox= "
		for /f "delims=" %%a in ('adb shell getprop knox.kg.state') do set "knox=%%a"
		set "chip= "
		for /f "delims=" %%a in ('adb shell getprop ro.hardware.chipname') do set "chip=%%a"
		set "sn= "
		for /f "delims=" %%a in ('adb get-serialno') do set "sn=%%a"
		set "imei= "
		for /f "delims=" %%a in ('adb shell "service call iphonesubinfo 1 | cut -c 52-66 | tr -d '.[:space:]'"') do set "imei=%%a"
		set "security= "
		for /f "delims=" %%a in ('adb shell getprop ro.build.version.security_patch') do set "security=%%a"
		set "csc= "
		for /f "delims=" %%a in ('adb shell getprop ro.csc.omcnw_code') do set "csc=%%a"
		set "carrierid= "
		for /f "delims=" %%a in ('adb shell getprop ro.boot.carrierid') do set "carrierid=%%a"
		set "brand= "
		for /f "delims=" %%a in ('adb shell getprop ro.product.manufacturer') do set "brand=%%a"
		set "simstate= "
		for /f "delims=" %%a in ('adb shell getprop gsm.sim.state') do set "simstate=%%a"
	    set "manufactura= "
		for /f "delims=" %%a in ('adb shell getprop ro.product.system.manufacturer') do set "manufactura=%%a"
		call :c 0E " MARCA			: "&call :c 06 "%manufactura%"
		echo.
		call :c 0E " MODELO			: "&call :c 06 "%modelo%"		
		echo.
		call :c 0E " SERIAL NUMBER		: "&call :c 06 "%sn%"
		echo.
		call :c 0E " CHIP			: "&call :c 06 "%chip%"
		echo.
		call :c 0E " IMEI			: "&call :c 06 "%imei%"
		echo.
		call :c 0E " IP PUBLICA		: "&call :c 06 "%ippublica%"
		echo.
		call :c 0E " VERSION ANDROID	: "&call :c 06 "%version%"
		echo.
		call :c 0E " COMPILACION		: "&call :c 06 "%build%"
		echo.
		call :c 0E " VERSION MODEM		: "&call :c 06 "%modem%"
		echo.
		call :c 0E " CODIGO CSC ROM		: "&call :c 06 "%csc%"
		echo.
		call :c 0E " CARRIER_ID		: "&call :c 06 "%carrierid%"
		echo.
		call :c 0E " PARCHE SEGURIDAD	: "&call :c 06 "%security%"
		echo.
		call :c 0E " ESTADO SIM		: "&call :c 06 "%simstate%"
		echo.
		call :c 0E " KG STATUS		: "&call :c 06 "%knox%"
		echo.
		exit/b

:adbreadnc
call :c 0E "  *******************************************************************"
echo.
call :c 0E "  * DISPOSITIVO NO DETECTADO, FAVOR CONECTE O ENTREGUE PERMISOS ADB *"
echo.
call :c 0E "  *******************************************************************"
echo.
echo.
echo.
pause
goto:inicio

:loadconfig
if not exist "%~dp0config.ini" exit /b
for /f "usebackq eol=# tokens=1,* delims==" %%a in ("%~dp0config.ini") do set "%%a=%%b"
exit /b

:stripvar
setlocal EnableDelayedExpansion
set "val=!%~1!"
set "val=!val: =!"
endlocal & set "%~1=%val%"
exit /b

:toolcheck
setlocal EnableDelayedExpansion
set "MISS="
for %%f in ("adb.exe" "fastboot.exe" "7za.exe" "scrcpy\scrcpy.exe") do if not exist "%~dp0%%~f" set "MISS=!MISS! %%~f"
if defined MISS (
	color 0C
	echo.
	echo   ADVERTENCIA: faltan archivos del paquete:!MISS!
	echo   Algunas opciones no funcionaran. Descarga el paquete completo.
	echo.
	pause
)
endlocal
exit /b

:estado
set "DEVSTATE="
for /f "tokens=1" %%d in ('adb devices 2^>nul ^| findstr /r "device$"') do set "DEVSTATE=ADB"
if not defined DEVSTATE (
	for /f "tokens=2" %%d in ('fastboot devices 2^>nul ^| find /i "fastboot"') do set "DEVSTATE=FASTBOOT"
)
if not defined DEVSTATE set "DEVSTATE=NINGUNO"
exit /b

:pickdevice
set "SERIAL="
set "ADBSEL="
set "_n=0"
for /f "tokens=1" %%d in ('adb devices 2^>nul ^| findstr /r "device$"') do (set "SERIAL=%%d" & set /a _n+=1)
if "%_n%"=="0" exit /b 1
if %_n% GTR 1 goto pickmany
set "ADBSEL=-s %SERIAL%"
exit /b 0
:pickmany
echo.
call :c 0E "  Hay varios dispositivos conectados:"
echo.
adb devices
echo.
set "SERIAL="
set /p "SERIAL=  Escribe el SERIAL a usar: "
if not defined SERIAL exit /b 1
set "ADBSEL=-s %SERIAL%"
exit /b 0

:c
setlocal enableDelayedExpansion

:colorPrint Color  Str  [/n]
setlocal
set "s=%~2"
call :colorPrintVar %1 s %3
exit /b

:colorPrintVar  Color  StrVar  [/n]
if not defined DEL call :initColorPrint
setlocal enableDelayedExpansion
pushd .
':
cd \
set "s=!%~2!"
:: The single blank line within the following IN() clause is critical - DO NOT REMOVE
for %%n in (^"^

^") do (
  set "s=!s:\=%%~n\%%~n!"
  set "s=!s:/=%%~n/%%~n!"
  set "s=!s::=%%~n:%%~n!"
)
for /f delims^=^ eol^= %%s in ("!s!") do (
  if "!" equ "" setlocal disableDelayedExpansion
  if %%s==\ (
    findstr /a:%~1 "." "\'" nul
    <nul set /p "=%DEL%%DEL%%DEL%"
  ) else if %%s==/ (
    findstr /a:%~1 "." "/.\'" nul
    <nul set /p "=%DEL%%DEL%%DEL%%DEL%%DEL%"
  ) else (
    >colorPrint.txt (echo %%s\..\')
    findstr /a:%~1 /f:colorPrint.txt "."
    <nul set /p "=%DEL%%DEL%%DEL%%DEL%%DEL%%DEL%%DEL%"
  )
)
if /i "%~3"=="/n" echo(
popd
exit /b


:initColorPrint
for /f %%A in ('"prompt $H&for %%B in (1) do rem"') do set "DEL=%%A %%A"
<nul >"%temp%\'" set /p "=."
subst ': "%temp%" >nul
exit /b


:cleanupColorPrint
2>nul del "%temp%\'"
2>nul del "%temp%\colorPrint.txt"
>nul subst ': /d
exit /b

:salir
    @cls&exit