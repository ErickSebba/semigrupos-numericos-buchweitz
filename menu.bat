@echo off
rem ======================================================================
rem  menu.bat - menu interativo para testar as funcoes do projeto (Windows)
rem  Dois cliques abrem o menu: escolha a opcao, digite os valores e veja
rem  o resultado. Cada resultado e gravado em logs\menu (ou na pasta que
rem  voce escolher na opcao 8).
rem  Uso para testes automaticos:  menu.bat --teste arquivo_de_respostas.txt
rem ======================================================================
setlocal

set "GAPDIR="
for /d %%D in ("C:\Program Files\GAP-*") do set "GAPDIR=%%D"
if not defined GAPDIR goto semgap
for /d %%V in ("%GAPDIR%\runtime\opt\gap-*") do set "GAPVER=%%~nxV"
set "PASTA=%~dp0"
set "IRPARA=cd \"$(cygpath -u '%PASTA%')\""
set "INICIO=export MENU_INICIO=$(date +%%Y-%%m-%%d_%%H%%M%%S)"
cd /d "%GAPDIR%\runtime\bin"
if /i "%~1"=="--teste" goto teste

start "" mintty.exe -s 110,45 --icon ..\..\gapicon.ico --Title "Condicao de Buchweitz - menu" .\bash --login -c "%IRPARA% && %INICIO% && /opt/%GAPVER%/gap -l /opt/%GAPVER% -q exemplos/menu.g"
goto fim

:teste
set "RESP=%~f2"
.\bash --login -c "%IRPARA% && %INICIO% && { echo 'MENU_SEM_PAUSA := true;;'; cat exemplos/menu.g; } > /tmp/menu_teste.g && /opt/%GAPVER%/gap -l /opt/%GAPVER% -q /tmp/menu_teste.g < \"$(cygpath -u '%RESP%')\""
goto fim

:semgap
echo.
echo  Nao encontrei o GAP em "C:\Program Files\GAP-...".
echo  Instale o GAP seguindo o passo 1 de docs\como-rodar.md e tente de novo.
echo.
pause
exit /b 1

:fim
endlocal
