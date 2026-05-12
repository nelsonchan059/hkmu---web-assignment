<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <title><spring:message code="profile.heading"/></title>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="<c:url value='/'/>"><spring:message code="app.title"/></a>
        <div class="ms-auto d-flex align-items-center gap-2">
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/user/profile?lang=en'/>">English</a>
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/user/profile?lang=zh_TW'/>">繁體中文</a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/user/votes'/>"><spring:message code="nav.votes"/></a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/user/comments'/>"><spring:message code="nav.comments"/></a>
            <form method="post" action="<c:url value='/logout'/>" class="m-0">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                <button class="btn btn-sm btn-outline-light" type="submit"><spring:message code="nav.logout"/></button>
            </form>
        </div>
    </div>
</nav>

<main class="container mt-4" style="max-width: 600px;">
    <h1 class="mb-3"><spring:message code="profile.heading"/></h1>

    <a href="<c:url value='/'/>" class="btn btn-sm btn-outline-secondary mb-3"><spring:message code="nav.home"/></a>

    <c:if test="${message != null}">
        <div class="alert alert-success">${message}</div>
    </c:if>
    <c:if test="${error != null}">
        <div class="alert alert-danger">${error}</div>
    </c:if>

    <form method="post" action="<c:url value='/user/profile'/>" class="card p-4">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

        <div class="row g-3">
            <div class="col-12">
                <label class="form-label"><spring:message code="profile.fullName"/></label>
                <input class="form-control" type="text" name="fullName" required value="${profileForm.fullName}">
            </div>

            <div class="col-12">
                <label class="form-label"><spring:message code="profile.email"/></label>
                <input class="form-control" type="email" name="email" required value="${profileForm.email}">
            </div>

            <div class="col-12">
                <label class="form-label"><spring:message code="profile.phone"/></label>
                <input class="form-control" type="text" name="phone" required value="${profileForm.phone}">
            </div>
        </div>

        <button class="btn btn-primary w-100 mt-3" type="submit"><spring:message code="profile.submit"/></button>
    </form>
</main>
</body>
</html>

