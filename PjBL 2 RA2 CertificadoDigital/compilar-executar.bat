@echo off
REM ─────────────────────────────────────────────────────────────────────────────
REM compilar-executar.bat
REM Compila ServidorHTTPS.java e inicia o servidor HTTPS.
REM
REM Uso: duplo clique ou rodar no CMD dentro da pasta do projeto
REM ─────────────────────────────────────────────────────────────────────────────

echo.
echo ===============================================
echo    Compilando ServidorHTTPS.java
echo ===============================================
echo.

IF NOT EXIST keystore.jks (
  echo ERRO: keystore.jks nao encontrado!
  echo Execute primeiro: gerar-certificado.bat
  pause
  exit /b 1
)

IF NOT EXIST index.html (
  echo ERRO: index.html nao encontrado!
  echo Verifique se todos os arquivos estao na mesma pasta.
  pause
  exit /b 1
)

javac ServidorHTTPS.java

IF ERRORLEVEL 1 (
  echo.
  echo ERRO na compilacao. Verifique o codigo Java.
  pause
  exit /b 1
)

echo Compilacao concluida com sucesso.
echo.

echo ===============================================
echo    Iniciando servidor HTTPS...
echo ===============================================
echo.

java ServidorHTTPS

pause
