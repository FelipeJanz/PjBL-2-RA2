@echo off
REM ─────────────────────────────────────────────────────────────────────────────
REM gerar-certificado.bat
REM Gera o certificado autoassinado necessário para o servidor HTTPS.
REM Execute UMA VEZ antes de rodar o servidor.
REM
REM Uso: duplo clique ou rodar no CMD dentro da pasta do projeto
REM ─────────────────────────────────────────────────────────────────────────────

set KEYSTORE=keystore.jks
set SENHA=senha123

echo.
echo ===============================================
echo    Gerando certificado digital (keytool)
echo ===============================================
echo.

IF EXIST %KEYSTORE% (
  echo AVISO: keystore.jks ja existe. Removendo para recriar...
  del %KEYSTORE%
)

keytool -genkeypair ^
  -alias      meuservidor ^
  -keyalg     RSA ^
  -keysize    2048 ^
  -validity   365 ^
  -keystore   %KEYSTORE% ^
  -dname      "CN=localhost, O=MinhaFaculdade, C=BR" ^
  -storepass  %SENHA% ^
  -keypass    %SENHA%

IF ERRORLEVEL 1 (
  echo.
  echo ERRO ao gerar certificado.
  echo Verifique se o Java esta instalado: java -version
  pause
  exit /b 1
)

echo.
echo Certificado gerado com sucesso: %KEYSTORE%
echo.
echo -----------------------------------------------
echo    Detalhes do certificado:
echo -----------------------------------------------

keytool -list -v -keystore %KEYSTORE% -storepass %SENHA%

echo.
echo Agora execute: compilar-executar.bat
echo.
pause
