<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <title><spring:message code="teacher.panel.title"/></title>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="<c:url value='/'/>"><spring:message code="app.title"/></a>
        <div class="ms-auto d-flex align-items-center gap-2">
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/teacher?lang=en'/>">English</a>
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/teacher?lang=zh_TW'/>">繁體中文</a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/user/profile'/>"><spring:message code="nav.profile"/></a>
            <form method="post" action="<c:url value='/logout'/>" class="m-0">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                <button class="btn btn-sm btn-outline-light" type="submit"><spring:message code="nav.logout"/></button>
            </form>
        </div>
    </div>
</nav>

<main class="container mt-4" style="max-width: 900px;">
    <h1 class="mb-3"><spring:message code="teacher.panel.heading"/></h1>
    <p class="text-muted mb-4"><spring:message code="teacher.panel.description"/></p>

    <a href="<c:url value='/'/>" class="btn btn-sm btn-outline-secondary mb-3"><spring:message code="nav.home"/></a>

    <div class="row g-3">
        <div class="col-md-4">
            <div class="card p-3 h-100">
                <h2 class="h5"><spring:message code="teacher.panel.users.title"/></h2>
                <p class="text-muted"><spring:message code="teacher.panel.users.desc"/></p>
                <a class="btn btn-primary" href="<c:url value='/teacher/users'/>"><spring:message code="teacher.panel.users.go"/></a>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card p-3 h-100">
                <h2 class="h5"><spring:message code="teacher.panel.lectures.title"/></h2>
                <p class="text-muted"><spring:message code="teacher.panel.lectures.desc"/></p>
                <a class="btn btn-primary" href="<c:url value='/teacher/lectures'/>"><spring:message code="teacher.panel.lectures.go"/></a>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card p-3 h-100">
                <h2 class="h5"><spring:message code="teacher.panel.polls.title"/></h2>
                <p class="text-muted"><spring:message code="teacher.panel.polls.desc"/></p>
                <a class="btn btn-primary" href="<c:url value='/teacher/polls'/>"><spring:message code="teacher.panel.polls.go"/></a>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card p-3 h-100">
                <h2 class="h5"><spring:message code="teacher.panel.votes.title"/></h2>
                <p class="text-muted"><spring:message code="teacher.panel.votes.desc"/></p>
                <a class="btn btn-primary" href="<c:url value='/teacher/votes'/>"><spring:message code="teacher.panel.votes.go"/></a>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card p-3 h-100">
                <h2 class="h5"><spring:message code="teacher.panel.comments.title"/></h2>
                <p class="text-muted"><spring:message code="teacher.panel.comments.desc"/></p>
                <a class="btn btn-primary" href="<c:url value='/teacher/comments'/>"><spring:message code="teacher.panel.comments.go"/></a>
            </div>
        </div>
    </div>
</main>
</body>
</html>

