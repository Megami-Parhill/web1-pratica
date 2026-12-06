<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="pt-BR">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Cadastrar</title>
    <link rel="stylesheet" href="<c:url value='/assets/css/style.css'/>">
</head>
<body>
<main class="auth">
    <h1>Cadastrar</h1>
    <c:if test="${not empty erroCadastro}">
        <p class="error">${erroCadastro}</p>
    </c:if>
    <form method="post" action="<c:url value='/cadastro'/>">
        <label>Nome
            <input type="text" name="nome" value="${nomeInformado}" maxlength="120" required>
        </label>
        <label>E-mail
            <input type="email" name="email" value="${emailInformado}" maxlength="180" required>
        </label>
        <label>Senha
            <input type="password" name="senha" minlength="6" maxlength="1000" required>
        </label>
        <label>Confirmar senha
            <input type="password" name="confirmacao" minlength="6" maxlength="1000" required>
        </label>
        <button type="submit">Criar conta</button>
    </form>
</main>
</body>
</html>
