<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <title><spring:message code="teacher.polls.title"/></title>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="<c:url value='/'/>"><spring:message code="app.title"/></a>
        <div class="ms-auto d-flex align-items-center gap-2">
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/teacher/polls?lang=en'/>">English</a>
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/teacher/polls?lang=zh_TW'/>">繁體中文</a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/teacher'/>"><spring:message code="teacher.nav.panel"/></a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/teacher/users'/>"><spring:message code="teacher.nav.users"/></a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/teacher/lectures'/>"><spring:message code="teacher.nav.lectures"/></a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/teacher/polls'/>"><spring:message code="teacher.nav.polls"/></a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/user/profile'/>"><spring:message code="nav.profile"/></a>
            <form method="post" action="<c:url value='/logout'/>" class="m-0">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                <button class="btn btn-sm btn-outline-light" type="submit"><spring:message code="nav.logout"/></button>
            </form>
        </div>
    </div>
</nav>

<main class="container mt-4" style="max-width: 1100px;">
    <h1 class="mb-3"><spring:message code="teacher.polls.heading"/></h1>

    <a href="<c:url value='/'/>" class="btn btn-sm btn-outline-secondary mb-3"><spring:message code="nav.home"/></a>

    <c:if test="${error != null}">
        <div class="alert alert-danger">${error}</div>
    </c:if>
    <c:if test="${message != null}">
        <div class="alert alert-success">${message}</div>
    </c:if>

    <div class="card p-3 mb-4">
        <h2 class="h5 mb-3"><spring:message code="teacher.polls.create.heading"/></h2>
        <form method="post" action="<c:url value='/teacher/polls/create'/>">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <div class="mb-2">
                <label class="form-label"><spring:message code="common.question"/></label>
                <input class="form-control" name="question" required/>
            </div>
            <div class="row g-2">
                <div class="col-md-2"><label class="form-label"><spring:message code="common.option"/> 1</label><input class="form-control" name="option1" required/></div>
                <div class="col-md-2"><label class="form-label"><spring:message code="common.option"/> 2</label><input class="form-control" name="option2" required/></div>
                <div class="col-md-2"><label class="form-label"><spring:message code="common.option"/> 3</label><input class="form-control" name="option3" required/></div>
                <div class="col-md-2"><label class="form-label"><spring:message code="common.option"/> 4</label><input class="form-control" name="option4" required/></div>
                <div class="col-md-2"><label class="form-label"><spring:message code="common.option"/> 5</label><input class="form-control" name="option5" required/></div>
            </div>
            <button class="btn btn-primary mt-3" type="submit"><spring:message code="common.create"/></button>
        </form>
    </div>

    <div class="table-responsive">
        <table class="table table-striped align-middle">
            <thead>
            <tr>
                <th>ID</th>
                <th><spring:message code="common.question"/></th>
                <th><spring:message code="common.manage"/></th>
                <th><spring:message code="common.delete"/></th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${polls}" var="p">
                <tr>
                    <td>${p.id}</td>
                    <td>${p.question}</td>
                    <td style="width: 140px;">
                        <a class="btn btn-sm btn-outline-primary" href="<c:url value='/teacher/polls/${p.id}'/>"><spring:message code="common.manage"/></a>
                    </td>
                    <td style="width: 140px;">
                        <form method="post" action="<c:url value='/teacher/polls/${p.id}/delete'/>">
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                            <button class="btn btn-sm btn-danger" type="submit"><spring:message code="common.delete"/></button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
</main>
</body>
</html>

