@echo off
rem Abre o Trama Biblica com dois cliques. Na primeira vez instala o que faltar.
setlocal
title Trama
cd /d "%~dp0"
if not exist "main.py" goto :nofolder
set "LIBS=import PySide6.QtWidgets, numpy, scipy, matplotlib, networkx"

rem 1) ambiente criado numa abertura anterior e ainda em dia com o requirements.txt
set "PY=.venv\Scripts\python.exe"
if not exist "%PY%" goto :search
fc /b requirements.txt .venv\requirements.txt >nul 2>nul
if "%errorlevel%"=="0" goto :open

:search
rem 2) Python do computador, se ja tiver as bibliotecas
echo Abrindo...
set "BASE="
set "READY="
call :try py -3
call :try python
if not defined BASE goto :nopython
if defined READY goto :system

rem 3) primeira abertura: cria a pasta .venv e instala as bibliotecas nela
echo.
echo Primeira abertura: instalando as bibliotecas. Pode levar alguns minutos.
echo Nas outras vezes o programa abre direto.
echo.
%BASE% -m venv --clear .venv
if not "%errorlevel%"=="0" goto :fail
"%PY%" -m pip install --disable-pip-version-check -r requirements.txt
if not "%errorlevel%"=="0" goto :fail
"%PY%" -c "%LIBS%"
if not "%errorlevel%"=="0" goto :fail
copy /y requirements.txt .venv\requirements.txt >nul
goto :open

:system
for /f "delims=" %%I in ('%BASE% -c "import sys; print(sys.executable)"') do set "PY=%%I"

:open
rem pythonw abre so a interface, sem a janela preta
set "PYW=%PY:python.exe=pythonw.exe%"
if not exist "%PYW%" set "PYW=%PY%"
start "" "%PYW%" main.py
exit /b 0

:try
if defined READY exit /b 0
%* -c "import sys; sys.exit(sys.version_info < (3, 10))" >nul 2>nul
if not "%errorlevel%"=="0" exit /b 0
if not defined BASE set "BASE=%*"
%* -c "%LIBS%" >nul 2>nul
if not "%errorlevel%"=="0" exit /b 0
set "BASE=%*"
set "READY=1"
exit /b 0

:nofolder
echo.
echo Este arquivo precisa ficar na mesma pasta do main.py.
echo Se abriu de dentro do .zip, extraia tudo antes: clique com o
echo lado direito no arquivo .zip e escolha "Extrair tudo".
goto :stop

:nopython
echo.
echo Falta instalar o Python 3.10 ou mais novo:
echo     https://www.python.org/downloads/
echo Ao instalar, marque a caixa "Add python.exe to PATH".
echo Depois, clique de novo neste arquivo.
goto :stop

:fail
echo.
echo Algo falhou ao instalar. Verifique a internet e tente de novo.
echo Se continuar, envie uma foto desta tela.

:stop
echo.
pause
exit /b 1
