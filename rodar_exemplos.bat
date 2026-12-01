@echo off
rem ======================================================================
rem  rodar_exemplos.bat - abre a demonstracao guiada no GAP (Windows)
rem  Basta dar dois cliques neste arquivo. Requisito: GAP instalado pelo
rem  instalador oficial (pasta "C:\Program Files\GAP-...").
rem  Uso para testes automaticos:  rodar_exemplos.bat --teste
rem ======================================================================
setlocal

set "GAPDIR="
for /d %%D in ("C:\Program Files\GAP-*") do set "GAPDIR=%%D"
if not defined GAPDIR goto semgap
for /d %%V in ("%GAPDIR%\runtime\opt\gap-*") do set "GAPVER=%%~nxV"
set "PASTA=%~dp0"
set "IRPARA=cd \"$(cygpath -u '%PASTA%')\""
cd /d "%GAPDIR%\runtime\bin"
if /i "%~1"=="--teste" goto teste

start "" mintty.exe -s 110,45 --icon ..\..\gapicon.ico --Title "Condicao de Buchweitz - demonstracao" .\bash --login -c "%IRPARA% && /opt/%GAPVER%/gap -l /opt/%GAPVER% exemplos/exemplos.g"
goto fim

:teste
.\bash --login -c "%IRPARA% && { echo 'EXEMPLOS_SEM_PAUSA := true;;'; cat exemplos/exemplos.g; echo 'QUIT;'; } | /opt/%GAPVER%/gap -l /opt/%GAPVER% -q"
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
