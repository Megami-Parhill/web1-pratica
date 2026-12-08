# Loja Web — E-commerce com PostgreSQL

**Aluno:** Nicole de Almeida Marciano.

Aplicação de e-commerce em Java Web (Servlet 4, JSP e JSTL), com PostgreSQL,
DAO/JDBC, carrinho mantido na sessão e fechamento de pedidos transacional.

## Executar no GitHub Codespaces

1. Abra este repositório em um Codespace. O `.devcontainer/devcontainer.json`
   inicia PostgreSQL e Tomcat pelo Docker Compose.
2. Aguarde a inicialização e a compilação Maven executada na criação do
   Codespace. Para compilar novamente, execute:
   ```bash
   mvn clean package
   ```
3. Abra a porta **8080** na aba **Ports** do Codespaces. Ela está configurada
   com visibilidade **Public**. A aplicação é servida pelo Tomcat em
   `https://<codespace>-8080.app.github.dev/`.

O PostgreSQL usa o serviço `postgres` do Compose; as tabelas e os dados de
demonstração são inicializados pela aplicação ao conectar. Para executar fora
do Codespaces, use `docker compose up --build` e acesse
`http://localhost:8080/`.

## Acesso de demonstração

- E-mail: `teste@loja.com`
- Senha: `123456`

Também é possível criar uma conta pela página **Cadastrar**. Para conexão JDBC
fora do Compose, configure `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER` e
`DB_PASSWORD` (ou `DB_URL`).

## Endpoints principais

- `GET /` — página principal, início da aplicação e sessões ativas.
- `GET /login`, `POST /login` — login.
- `GET /cadastro`, `POST /cadastro` — cadastro de usuário.
- `GET /produtos` — produtos ativos do PostgreSQL.
- `GET /carrinho` — carrinho da sessão.
- `POST /carrinho/itens` (`id`) — adiciona produto ao carrinho.
- `GET /checkout` — revisão do pedido.
- `POST /pedidos` — grava o pedido e seus itens em uma transação.
- `POST /logout` — encerra a sessão.

`/produtos`, `/carrinho`, `/checkout` e `/pedidos` exigem autenticação. Os
filtros de UTF-8 e autenticação são declarados em `WEB-INF/web.xml`.

## Testar uma compra

1. Entre com as credenciais de demonstração.
2. Abra **Produtos**, adicione um ou mais itens e acesse o carrinho.
3. Selecione **Finalizar compra**, confira cliente, quantidades e total.
4. Selecione **Confirmar pedido**. A confirmação mostra o identificador do
   pedido, e o carrinho da sessão é limpo somente depois do commit.
5. Para conferir os registros, conecte ao PostgreSQL e consulte `pedido` e
   `pedido_item`.

Para validar a proteção, abra `/carrinho` em uma janela anônima: a resposta deve
redirecionar para `/login`. Os arquivos em `/assets/*` continuam públicos.

## Entrega

- Repositório: URL deste repositório no GitHub.
- Aplicação: URL pública da porta 8080 no Codespaces.
- Capturas: página principal, checkout e redirecionamento para `/login` sem
  autenticação. Teste a URL pública também em uma janela anônima.
