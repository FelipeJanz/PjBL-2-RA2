#!/bin/bash
# ─────────────────────────────────────────────────────────────────────────────
# gerar-certificado.sh
# Gera o certificado autoassinado necessário para o servidor HTTPS.
# Execute UMA VEZ antes de rodar o servidor.
#
# Uso:
#   chmod +x gerar-certificado.sh
#   ./gerar-certificado.sh
# ─────────────────────────────────────────────────────────────────────────────

set -e  # Para ao primeiro erro

KEYSTORE="keystore.jks"
SENHA="senha123"

echo ""
echo "═══════════════════════════════════════════"
echo "   Gerando certificado digital (keytool)   "
echo "═══════════════════════════════════════════"
echo ""

# Remove keystore antigo, se existir
if [ -f "$KEYSTORE" ]; then
  echo "⚠️  keystore.jks já existe. Removendo para recriar..."
  rm "$KEYSTORE"
fi

keytool -genkeypair \
  -alias      meuservidor \
  -keyalg     RSA \
  -keysize    2048 \
  -validity   365 \
  -keystore   "$KEYSTORE" \
  -dname      "CN=localhost, O=MinhaFaculdade, C=BR" \
  -storepass  "$SENHA" \
  -keypass    "$SENHA"

echo ""
echo "✅ Certificado gerado com sucesso: $KEYSTORE"
echo ""
echo "───────────────────────────────────────────"
echo "   Detalhes do certificado:"
echo "───────────────────────────────────────────"

keytool -list -v -keystore "$KEYSTORE" -storepass "$SENHA" \
  | grep -E "Proprietário|Owner|Emissor|Issuer|Válido|Valid|Tipo|Entry"

echo ""
echo "Agora execute: ./compilar-executar.sh"
echo ""
