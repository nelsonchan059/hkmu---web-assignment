<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <title><spring:message code="login.heading"/></title>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="<c:url value='/'/>"><spring:message code="app.title"/></a>
        <div class="ms-auto d-flex align-items-center gap-2">
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/login?lang=en'/>">English</a>
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/login?lang=zh_TW'/>">繁體中文</a>
        </div>
    </div>
</nav>

<main class="container mt-4" style="max-width: 520px;">
    <h1 class="mb-3"><spring:message code="login.heading"/></h1>

    <a href="<c:url value='/'/>" class="btn btn-sm btn-outline-secondary mb-3"><spring:message code="nav.home"/></a>

    <c:if test="${param.error != null}">
        <div class="alert alert-danger">Invalid username or password.</div>
    </c:if>

    <form method="post" action="<c:url value='/perform_login'/>" class="card p-4">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

        <div class="mb-3">
            <label class="form-label"><spring:message code="login.username"/></label>
            <input class="form-control" type="text" name="username" required>
        </div>

        <div class="mb-3">
            <label class="form-label"><spring:message code="login.password"/></label>
            <input class="form-control" type="password" name="password" required>
        </div>

        <button class="btn btn-primary w-100" type="submit"><spring:message code="login.submit"/></button>
    </form>

    <p class="mt-3 text-center">
        <a href="<c:url value='/register'/>"><spring:message code="nav.register"/></a>
    </p>
</main>
</body>
</html>

