<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Entrar</title>
    <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
</head>
<body>
<main class="auth">
    <h1>Entrar</h1>
    <c:if test="${erroLogin}">
        <p class="error">E-mail ou senha incorretos.</p>
    </c:if>
    <form method="post" action="<c:url value='/login'/>">
        <label>E-mail
            <input type="email" name="email" value="${emailInformado}" required>
        </label>
        <label>Senha
            <input type="password" name="senha" required>
        </label>
        <button type="submit">Entrar</button>
    </form>
    <p>Não tem conta? <a href="<c:url value='/cadastro'/>">Cadastrar</a></p>
</main>
</body>
</html>
