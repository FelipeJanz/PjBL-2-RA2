import com.sun.net.httpserver.*;
import javax.net.ssl.*;
import java.io.*;
import java.net.InetSocketAddress;
import java.security.*;
import java.nio.file.*;
import java.nio.charset.StandardCharsets;

/**
 * Servidor HTTPS simples usando certificado autoassinado (keystore JKS).
 *
 * Pré-requisitos:
 *   - Java 11+
 *   - keystore.jks gerado via keytool (veja gerar-certificado.sh/.bat)
 *
 * Compilar : javac ServidorHTTPS.java
 * Executar : java ServidorHTTPS
 * Acessar  : https://localhost:8443
 */
public class ServidorHTTPS {

    // ─── Configurações ────────────────────────────────────────────────────────
    private static final int    PORTA          = 8443;
    private static final String KEYSTORE_FILE  = "keystore.jks";
    private static final String KEYSTORE_SENHA = "senha123";
    private static final String PAGINA_HTML    = "index.html";

    // ─── Entrada principal ────────────────────────────────────────────────────
    public static void main(String[] args) {
        try {
            HttpsServer servidor = HttpsServer.create(
                new InetSocketAddress(PORTA), 0
            );

            servidor.setHttpsConfigurator(
                new HttpsConfigurator(criarContextoSSL())
            );

            servidor.createContext("/", exchange -> {
                try {
                    byte[] resposta = lerArquivo(PAGINA_HTML);

                    exchange.getResponseHeaders().set(
                        "Content-Type", "text/html; charset=UTF-8"
                    );
                    exchange.sendResponseHeaders(200, resposta.length);

                    try (OutputStream saida = exchange.getResponseBody()) {
                        saida.write(resposta);
                    }

                } catch (Exception e) {
                    String mensagemErro = "Erro ao carregar pagina: " + e.getMessage();
                    byte[] bytesErro   = mensagemErro.getBytes(StandardCharsets.UTF_8);

                    exchange.sendResponseHeaders(500, bytesErro.length);
                    try (OutputStream saida = exchange.getResponseBody()) {
                        saida.write(bytesErro);
                    }
                }
            });

            servidor.start();
            imprimirBanner();

        } catch (Exception e) {
            System.err.println("ERRO ao iniciar servidor: " + e.getMessage());
            System.err.println();
            System.err.println("Verifique se:");
            System.err.println("  - O arquivo " + KEYSTORE_FILE + " esta na mesma pasta");
            System.err.println("  - A senha esta correta (" + KEYSTORE_SENHA + ")");
            System.err.println("  - A porta " + PORTA + " nao esta em uso");
            e.printStackTrace();
        }
    }

    // ─── Cria o contexto SSL carregando o keystore ────────────────────────────
    private static SSLContext criarContextoSSL() throws Exception {
        // Carrega o arquivo keystore.jks
        KeyStore keyStore = KeyStore.getInstance("JKS");
        try (FileInputStream arquivo = new FileInputStream(KEYSTORE_FILE)) {
            keyStore.load(arquivo, KEYSTORE_SENHA.toCharArray());
        }

        // Inicializa o gerenciador de chaves
        KeyManagerFactory kmf = KeyManagerFactory.getInstance(
            KeyManagerFactory.getDefaultAlgorithm()
        );
        kmf.init(keyStore, KEYSTORE_SENHA.toCharArray());

        // Cria o contexto TLS
        SSLContext sslContexto = SSLContext.getInstance("TLS");
        sslContexto.init(kmf.getKeyManagers(), null, null);

        return sslContexto;
    }

    // ─── Le um arquivo e retorna os bytes ────────────────────────────────────
    private static byte[] lerArquivo(String nomeArquivo) throws Exception {
        return Files.readAllBytes(Paths.get(nomeArquivo));
    }

    // ─── Exibe informacoes no terminal ao iniciar ─────────────────────────────
    private static void imprimirBanner() {
        System.out.println();
        System.out.println("╔══════════════════════════════════════╗");
        System.out.println("║       SERVIDOR HTTPS RODANDO!        ║");
        System.out.println("╠══════════════════════════════════════╣");
        System.out.println("║  Acesse: https://localhost:" + PORTA + "      ║");
        System.out.println("║                                      ║");
        System.out.println("║  Aviso de certificado e NORMAL:      ║");
        System.out.println("║  Clique em Avancado > Ir para site   ║");
        System.out.println("║                                      ║");
        System.out.println("║  Pressione Ctrl+C para parar         ║");
        System.out.println("╚══════════════════════════════════════╝");
        System.out.println();
    }
}
