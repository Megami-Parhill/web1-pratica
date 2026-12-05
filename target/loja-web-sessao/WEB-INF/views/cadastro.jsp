<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Criar conta - Loja Web</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
<header class="topo">
    <div class="container topo-conteudo">
        <div>
            <h1>Loja Web</h1>
            <span>Programação para Web I</span>
        </div>
        <nav class="menu">
            <a href="${pageContext.request.contextPath}/">Início</a>
            <a href="${pageContext.request.contextPath}/produtos">Produtos</a>
            <a href="${pageContext.request.contextPath}/carrinho">Carrinho</a>
            <a href="${pageContext.request.contextPath}/login">Entrar</a>
        </nav>
    </div>
</header>

<main class="login-container">
    <section class="login-card">
        <div class="login-cabecalho">
            <div class="login-icone">👤</div>
            <h2>Crie sua conta</h2>
            <p>Preencha os dados para começar a comprar.</p>
        </div>

        <c:if test="${not empty erroCadastro}">
            <div class="mensagem erro" role="alert">
                <c:out value="${erroCadastro}"/>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/cadastro" method="post">
            <div class="campo">
                <label for="nome">Nome</label>
                <input type="text" id="nome" name="nome"
                       placeholder="Digite seu nome" autocomplete="name"
                       maxlength="120" value="<c:out value='${nomeInformado}'/>"
                       required>
            </div>

            <div class="campo">
                <label for="email">E-mail</label>
                <input type="email" id="email" name="email"
                       placeholder="Digite seu e-mail" autocomplete="email"
                       maxlength="180" value="<c:out value='${emailInformado}'/>"
                       required>
            </div>

            <div class="campo">
                <label for="senha">Senha</label>
                <input type="password" id="senha" name="senha"
                       placeholder="Mínimo de 6 caracteres"
                       autocomplete="new-password" minlength="6" required>
            </div>

            <div class="campo">
                <label for="confirmacao">Confirme a senha</label>
                <input type="password" id="confirmacao" name="confirmacao"
                       placeholder="Digite a senha novamente"
                       autocomplete="new-password" minlength="6" required>
            </div>

            <button class="btn btn-primario btn-bloco" type="submit">
                Sign up
            </button>
        </form>

        <div class="login-ajuda">
            <p>Já tem uma conta?
                <a href="${pageContext.request.contextPath}/login">Faça login.</a>
            </p>
        </div>
    </section>
</main>

<footer>
    <div class="container">Programação para Web I</div>
</footer>
</body>
</html>
