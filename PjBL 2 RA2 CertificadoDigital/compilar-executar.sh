#!/bin/bash
# ─────────────────────────────────────────────────────────────────────────────
# compilar-executar.sh
# Compila ServidorHTTPS.java e inicia o servidor HTTPS.
#
# Uso:
#   chmod +x compilar-executar.sh
#   ./compilar-executar.sh
# ─────────────────────────────────────────────────────────────────────────────

set -e

echo ""
echo "═══════════════════════════════════════════"
echo "   Compilando ServidorHTTPS.java           "
echo "═══════════════════════════════════════════"
echo ""

# Verifica se keystore existe
if [ ! -f "keystore.jks" ]; then
  echo "❌ ERRO: keystore.jks não encontrado!"
  echo "   Execute primeiro: ./gerar-certificado.sh"
  exit 1
fi

# Verifica se index.html existe
if [ ! -f "index.html" ]; then
  echo "❌ ERRO: index.html não encontrado!"
  echo "   Verifique se todos os arquivos estão na mesma pasta."
  exit 1
fi

# Compila
javac ServidorHTTPS.java
echo "✅ Compilação concluída."
echo ""

echo "═══════════════════════════════════════════"
echo "   Iniciando servidor HTTPS...             "
echo "═══════════════════════════════════════════"
echo ""

# Executa
java ServidorHTTPS
