<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Loja Web</title>
    <fmt:setLocale value="pt_BR"/>
    <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
</head>
<body>
<header class="topbar">
    <a class="brand" href="<c:url value='/'/>">Loja Web</a>
    <nav>
        <c:choose>
            <c:when test="${not empty usuarioLogado}">
                <span>Olá, ${usuarioLogado.nome}</span>
                <form method="post" action="<c:url value='/logout'/>">
                    <button type="submit">Sair</button>
                </form>
            </c:when>
            <c:otherwise>
                <a href="<c:url value='/login'/>">Entrar</a>
            </c:otherwise>
        </c:choose>
        <a href="<c:url value='/carrinho'/>">Carrinho</a>
    </nav>
</header>
<main>
    <h1>Produtos</h1>
    <div class="product-grid">
        <c:forEach var="produto" items="${produtos}">
            <article class="product-card">
                <h2>${produto.nome}</h2>
                <p>${produto.descricao}</p>
                <strong><fmt:formatNumber value="${produto.preco}" type="currency" currencySymbol="R$ "/></strong>
                <form method="post" action="<c:url value='/carrinho/itens'/>">
                    <input type="hidden" name="id" value="${produto.id}">
                    <button type="submit">Adicionar ao carrinho</button>
                </form>
            </article>
        </c:forEach>
    </div>
</main>
</body>
</html>
