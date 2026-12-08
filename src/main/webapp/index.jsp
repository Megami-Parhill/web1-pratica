<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" session="false" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Loja Web</title>
    <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
</head>
<body>
<header class="topbar">
    <a class="brand" href="<c:url value='/'/>">Loja Web</a>
    <nav>
        <c:choose>
            <c:when test="${not empty sessionScope.usuarioLogado}">
                <span>Olá, ${sessionScope.usuarioLogado.nome}</span>
                <form method="post" action="<c:url value='/logout'/>">
                    <button type="submit">Sair</button>
                </form>
            </c:when>
            <c:otherwise>
                <a href="<c:url value='/login'/>">Entrar</a>
                <a href="<c:url value='/cadastro'/>">Cadastrar</a>
            </c:otherwise>
        </c:choose>
        <a href="<c:url value='/produtos'/>">Produtos</a>
        <c:if test="${not empty sessionScope.usuarioLogado}">
            <a href="<c:url value='/carrinho'/>">Carrinho</a>
        </c:if>
    </nav>
</header>
<main>
    <h1>Loja Web</h1>
    <c:if test="${not empty sessionScope.usuarioLogado}">
        <p>Olá, ${sessionScope.usuarioLogado.nome}</p>
    </c:if>
    <p>Bem-vindo à loja. Consulte nossos produtos e faça seu pedido.</p>
    <p><a class="button-link" href="<c:url value='/produtos'/>">Ver produtos</a></p>
</main>
<footer>
    <p>Programação para Web I</p>
    <p>Aplicação iniciada em:
        <fmt:formatDate value="${applicationScope.inicioAplicacao}"
                        pattern="dd/MM/yyyy HH:mm:ss"/>
    </p>
    <p>Sessões ativas: ${applicationScope.sessoesAtivas}</p>
</footer>
</body>
</html>
