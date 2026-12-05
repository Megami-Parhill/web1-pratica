# Loja Web — Java Web e banco de dados

Projeto da atividade prática de Programação para Web I, usando Java EE 8, Servlet 4.0, JSP, EL/JSTL, Maven, JDBC e PostgreSQL.

## Requisitos
- JDK 8 ou superior (o projeto compila com alvo Java 8).
- Maven 3.6 ou superior.
- Servidor Servlet 4.0 compatível com `javax.*`, como Apache Tomcat 9.
- Docker e Docker Compose para iniciar o Tomcat e PostgreSQL juntos.

## Como executar
1. Instale Docker Desktop e inicie o Docker.
2. Na pasta do projeto, execute `docker compose up --build`.
3. Acesse `http://localhost:8080/`.
4. Para encerrar, execute `docker compose down`. Os dados continuam no volume `pgdata`.

Para remover também os dados persistidos no banco, execute `docker compose down -v`.

Também é possível compilar o WAR com `mvn clean package` e implantá-lo em um Tomcat 9 com PostgreSQL disponível. Nesse caso, configure as variáveis de ambiente `DB_HOST`, `DB_PORT`, `DB_NAME`, `DB_USER` e `DB_PASSWORD` antes de iniciar o servidor.

## Banco de dados
O PostgreSQL é configurado no `docker-compose.yml`, usando as mesmas variáveis `DB_*` do exemplo JDBC do professor. O esquema também é descrito em `src/main/resources/db/init.sql` e é inicializado automaticamente quando a aplicação inicia. Os dados ficam no volume Docker `pgdata`.

Contas de demonstração (senha `123456` para todas):
- Leon "Sexy" Kennedy: `leon@email.com`
- Herbert Ludwig: `herbert@email.com`
- Albert Wesker: `wesker@email.com`

As credenciais também estão no arquivo `CREDENCIAIS-LOGIN.txt`.

Também é possível criar uma conta pela opção **Sign up** ou pelo link de cadastro na página de login. Novas senhas são armazenadas com hash PBKDF2.

## Endpoints
- `GET /produtos`: lista os produtos.
- `GET /cadastro` e `POST /cadastro`: exibe o formulário e cria uma conta.
- `GET /carrinho`: exibe o carrinho da sessão atual, salvo no banco de dados.
- `POST /carrinho/itens` com parâmetro de formulário `id`: adiciona produto ou aumenta sua quantidade.
- `DELETE /carrinho/itens?id=2`: remove o produto de ID 2.
- `DELETE /carrinho`: remove os itens do carrinho da sessão atual do banco.

## Como testar DELETE
Abra as ferramentas de desenvolvedor do navegador ou use curl. Para curl, a sessão precisa ser mantida com cookies:
```bash
curl -i -c cookies.txt -b cookies.txt -X DELETE 'http://localhost:8080/loja-web-sessao/carrinho/itens?id=2'
curl -i -c cookies.txt -b cookies.txt -X DELETE 'http://localhost:8080/loja-web-sessao/carrinho'
```

## Sobre a sessão
O carrinho é associado ao identificador da `HttpSession` e persistido na tabela `cart_items`; cada navegador/sessão possui seu próprio carrinho. A operação `DELETE /carrinho` remove somente os itens daquela sessão e não invalida a sessão inteira.

As JSPs usam EL/JSTL para renderização e não contêm Scriptlets.
