# 🔒 Servidor HTTPS com Certificado Autoassinado

Projeto PjBL — Segurança da Informação

---

## Estrutura do projeto
meu-projeto/
├── ServidorHTTPS.java       # Servidor HTTPS em Java
├── index.html               # Página web servida pelo servidor
├── gerar-certificado.sh     # Gera o keystore (Linux/macOS)
├── gerar-certificado.bat    # Gera o keystore (Windows)
├── compilar-executar.sh     # Compila e sobe o servidor (Linux/macOS)
├── compilar-executar.bat    # Compila e sobe o servidor (Windows)
└── README.md                # Este arquivo

> **Nota:** O arquivo `keystore.jks` não está no repositório — ele é gerado localmente.
> O `*.class` também não vai pro Git. Veja o `.gitignore`.

---

## Pré-requisito

- **Java JDK 11 ou superior** instalado
- Download: https://www.oracle.com/java/technologies/downloads/

---

## Como executar — passo a passo

> ⚠️ **Windows:** sempre use o **CMD clássico**, não o PowerShell.
> Se abrir o PowerShell, digite `cmd` e Enter antes de qualquer coisa.

---

### Passo 1 — Abrir o CMD na pasta do projeto

Navegue até a pasta `PjBL 2 RA2 CertificadoDigital` no Explorador de Arquivos,
clique na barra de endereço, digite `cmd` e pressione Enter.

---

### Passo 2 — Gerar o certificado (só na primeira vez)

**Windows:**
"C:\Program Files\Java\jdk-24\bin\keytool" -genkeypair -alias meuservidor -keyalg RSA -keysize 2048 -validity 365 -keystore keystore.jks -dname "CN=localhost, O=MinhaFaculdade, C=BR" -storepass senha123 -keypass senha123

> O `keytool` é apenas a ferramenta usada — o `keystore.jks` é criado na pasta onde o CMD está aberto, ou seja, dentro da pasta do projeto.

**Se o `keystore.jks` já existe na pasta, pule este passo.**

**Linux / macOS:**
```bash
chmod +x gerar-certificado.sh
./gerar-certificado.sh
```

---

### Passo 3 — Compilar o servidor

**Windows:**
"C:\Program Files\Java\jdk-24\bin\javac" ServidorHTTPS.java

**Linux / macOS:**
```bash
chmod +x compilar-executar.sh
./compilar-executar.sh
```

---

### Passo 4 — Rodar o servidor

**Windows:**
"C:\Program Files\Java\jdk-24\bin\java" ServidorHTTPS

O terminal vai travar — isso é normal, significa que o servidor está rodando:
╔══════════════════════════════════════╗
║       SERVIDOR HTTPS RODANDO!        ║
╠══════════════════════════════════════╣
║  Acesse: https://localhost:8443      ║
╚══════════════════════════════════════╝

---

### Passo 5 — Acessar no navegador

Abra o navegador e acesse:
https://localhost:8443

Vai aparecer um aviso de segurança — isso é **normal e esperado**:

| Navegador   | Como aceitar                                             |
|-------------|----------------------------------------------------------|
| Chrome/Edge | Clique em **Avançado** → **Ir para localhost**           |
| Firefox     | Clique em **Avançado** → **Aceitar o Risco e Continuar** |

> ⚠️ Só aceite certificados desconhecidos em `localhost`! Nunca faça isso em sites reais.

---

### Para parar o servidor

Pressione **Ctrl+C** no CMD.

---

### Na próxima vez que for executar

Se o `keystore.jks` já existe na pasta, pule o Passo 2 e comece direto pelo Passo 3.

---

## Respostas às questões do projeto

### O que significa `CN=localhost`?

`CN` é o **Common Name** (Nome Comum) do certificado — o domínio para o qual ele foi emitido. `CN=localhost` significa que esse certificado é válido apenas para o endereço `localhost` (sua própria máquina). Em sites reais, seria algo como `CN=www.meusite.com.br`.

### Por que a senha é importante?

A senha protege o arquivo `keystore.jks` contra uso não autorizado. Sem ela, ninguém consegue usar a chave privada do certificado para iniciar o servidor ou assinar dados. Em produção, senhas de keystore devem ser complexas e nunca hardcoded no código-fonte.

### Por que Proprietário = Emissor no certificado?

Porque o certificado é **autoassinado**: você mesmo criou e "assinou" o certificado, sem envolver uma Autoridade Certificadora (CA) externa como Let's Encrypt, DigiCert ou Comodo. Em sites reais, a CA é quem assina, garantindo ao navegador que o site é confiável — por isso o cadeado aparece verde automaticamente.

---

## Problemas comuns

| Problema | Solução |
|----------|---------|
| Comandos não funcionam no PowerShell | Digite `cmd` primeiro para entrar no CMD clássico |
| `keytool` não reconhecido | Use o caminho completo: `"C:\Program Files\Java\jdk-24\bin\keytool"` |
| `file not found: ServidorHTTPS.java` | Você está na pasta errada; abra o CMD dentro da pasta do projeto |
| `Erro ao carregar keystore` | O `keystore.jks` não está na pasta do projeto; execute o Passo 2 novamente |
| `Porta 8443 em uso` | Altere `PORTA = 8443` para `9443` no topo do `ServidorHTTPS.java` |
| Navegador não carrega | Use `https://` (não `http://`) e aceite o aviso de certificado |

---

## Como funciona (resumo técnico)
Navegador  ──TLS Handshake──▶  Servidor (porta 8443)
◀─ Certificado RSA ─
──HTTP Request──────▶
◀──HTTP Response────  (index.html)

1. O `keytool` gera um par de chaves RSA (pública + privada) e salva no `keystore.jks`.
2. O `ServidorHTTPS.java` carrega o keystore e configura um `SSLContext` com protocolo TLS.
3. O `HttpsServer` usa esse contexto para negociar conexões HTTPS com o navegador.
4. Após o handshake TLS, o servidor lê o `index.html` e envia como resposta.

---

## GitHub — o que vai e o que não vai
✅ ServidorHTTPS.java
✅ index.html
✅ gerar-certificado.bat / .sh
✅ compilar-executar.bat / .sh
✅ README.md
✅ .gitignore
❌ keystore.jks        (contém chave privada — nunca versionar)
❌ ServidorHTTPS.class (arquivo compilado — gerado localmente)

---

*Projeto PjBL — Segurança da Informação*