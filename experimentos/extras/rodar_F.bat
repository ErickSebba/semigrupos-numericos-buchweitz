@echo off
rem ======================================================================
rem  Extra F: verificacao EXATA (todo n >= 2) de todos os semigrupos ate o
rem  genero G, com a tabela do maior salto. Padrao: G = 45 (~6 h com 16
rem  threads; previsao em docs/extras/E-plano.md).
rem  Uso: dois cliques (G = 45) ou  rodar_F.bat 30   (outro G, para testar)
rem  NAO feche esta janela: fecha-la interrompe o calculo.
rem  O programa pede ao Windows para nao suspender enquanto roda.
rem ======================================================================
setlocal
set "G=%~1"
if "%G%"=="" set "G=45"
cd /d "%~dp0..\.."
if not exist bin\buchweitz.exe goto semexe
set "BASH=C:\Program Files\Git\bin\bash.exe"
if not exist "%BASH%" goto sembash
set "BUCH_KAPPA=resultados/kappa_G%G%.txt"
set "BUCH_PROF=resultados/profundidade_G%G%.txt"
echo.
echo  Verificacao exata ate o genero %G%.
echo  Inicio: %date% %time%
echo  Log: logs\extras\exato_G%G%.log
echo  Tabelas: %BUCH_KAPPA% e %BUCH_PROF%
echo.
"%BASH%" scripts/rodar_c.sh logs/extras/exato_G%G%.log 36000 exato %G% 16
echo.
echo  Fim: %date% %time%
pause
exit /b 0

:semexe
echo  bin\buchweitz.exe nao encontrado. Compile antes com:  bash tests/rodar_testes.sh
pause
exit /b 1

:sembash
echo  Git Bash nao encontrado em "%BASH%".
pause
exit /b 1
