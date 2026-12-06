<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Meu carrinho</title>
    <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
</head>
<body>
<header class="topbar">
    <a class="brand" href="<c:url value='/produtos'/>">Loja Web</a>
</header>
<main>
    <h1>Meu carrinho</h1>
    <c:choose>
        <c:when test="${empty itensCarrinho}">
            <p>Seu carrinho está vazio.</p>
        </c:when>
        <c:otherwise>
            <table>
                <thead><tr><th>Produto</th><th>Quantidade</th><th>Subtotal</th></tr></thead>
                <tbody>
                <c:forEach var="item" items="${itensCarrinho}">
                    <tr>
                        <td>${item.produto.nome}</td>
                        <td>${item.quantidade}</td>
                        <td><fmt:formatNumber value="${item.subtotal}" type="currency" currencySymbol="R$ "/></td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
            <p><strong>Total:</strong> <fmt:formatNumber value="${valorTotal}" type="currency" currencySymbol="R$ "/></p>
            <p><strong>Itens:</strong> ${quantidadeTotal}</p>
        </c:otherwise>
    </c:choose>
    <p><a href="<c:url value='/produtos'/>">Continuar comprando</a></p>
</main>
</body>
</html>
