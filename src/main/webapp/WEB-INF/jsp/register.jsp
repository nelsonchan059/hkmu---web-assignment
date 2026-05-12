<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <title><spring:message code="register.heading"/></title>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="<c:url value='/'/>"><spring:message code="app.title"/></a>
        <div class="ms-auto d-flex align-items-center gap-2">
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/register?lang=en'/>">English</a>
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/register?lang=zh_TW'/>">繁體中文</a>
        </div>
    </div>
</nav>

<main class="container mt-4" style="max-width: 600px;">
    <h1 class="mb-3"><spring:message code="register.heading"/></h1>

    <a href="<c:url value='/'/>" class="btn btn-sm btn-outline-secondary mb-3"><spring:message code="nav.home"/></a>

    <c:if test="${message != null}">
        <div class="alert alert-success">${message}</div>
    </c:if>
    <c:if test="${error != null}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <form method="post" action="<c:url value='/register'/>" class="card p-4">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

        <div class="row g-3">
            <div class="col-12">
                <label class="form-label"><spring:message code="login.username"/></label>
                <input class="form-control" type="text" name="username" required value="${registerForm.username}">
            </div>
            <div class="col-12">
                <label class="form-label"><spring:message code="login.password"/></label>
                <input class="form-control" type="password" name="password" required>
            </div>
            <div class="col-12">
                <label class="form-label">Full name</label>
                <input class="form-control" type="text" name="fullName" required value="${registerForm.fullName}">
            </div>
            <div class="col-md-6">
                <label class="form-label">Email</label>
                <input class="form-control" type="email" name="email" required value="${registerForm.email}">
            </div>
            <div class="col-md-6">
                <label class="form-label">Phone</label>
                <input class="form-control" type="text" name="phone" required value="${registerForm.phone}">
            </div>
        </div>

        <button class="btn btn-primary w-100 mt-3" type="submit"><spring:message code="register.submit"/></button>

        <p class="mt-3 text-center">
            <a href="<c:url value='/login'/>">Back to login</a>
        </p>
    </form>
</main>
</body>
</html>

