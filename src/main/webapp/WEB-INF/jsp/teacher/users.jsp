<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <title><spring:message code="teacher.users.title"/></title>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="<c:url value='/'/>"><spring:message code="app.title"/></a>
        <div class="ms-auto d-flex align-items-center gap-2">
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/teacher/users?lang=en'/>">English</a>
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/teacher/users?lang=zh_TW'/>">繁體中文</a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/user/profile'/>"><spring:message code="nav.profile"/></a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/teacher'/>"><spring:message code="teacher.nav.panel"/></a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/teacher/users'/>"><spring:message code="teacher.nav.users"/></a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/teacher/lectures'/>"><spring:message code="teacher.nav.lectures"/></a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/teacher/polls'/>"><spring:message code="teacher.nav.polls"/></a>
            <form method="post" action="<c:url value='/logout'/>" class="m-0">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                <button class="btn btn-sm btn-outline-light" type="submit"><spring:message code="nav.logout"/></button>
            </form>
        </div>
    </div>
</nav>

<main class="container mt-4" style="max-width: 1100px;">
    <h1 class="mb-3"><spring:message code="teacher.users.heading"/></h1>

    <a href="<c:url value='/'/>" class="btn btn-sm btn-outline-secondary mb-3"><spring:message code="nav.home"/></a>

    <c:if test="${error != null}">
        <div class="alert alert-danger">${error}</div>
    </c:if>
    <c:if test="${message != null}">
        <div class="alert alert-success">${message}</div>
    </c:if>

    <div class="card p-3 mb-4">
        <h2 class="h5 mb-3"><spring:message code="teacher.users.create.heading"/></h2>
        <form method="post" action="<c:url value='/teacher/users/create'/>">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <div class="row g-2">
                <div class="col-md-2">
                    <label class="form-label"><spring:message code="common.username"/></label>
                    <input class="form-control" name="username" required/>
                </div>
                <div class="col-md-2">
                    <label class="form-label"><spring:message code="common.password"/></label>
                    <input class="form-control" type="password" name="password" required/>
                </div>
                <div class="col-md-3">
                    <label class="form-label"><spring:message code="profile.fullName"/></label>
                    <input class="form-control" name="fullName" required/>
                </div>
                <div class="col-md-2">
                    <label class="form-label"><spring:message code="profile.email"/></label>
                    <input class="form-control" name="email" type="email" required/>
                </div>
                <div class="col-md-2">
                    <label class="form-label"><spring:message code="profile.phone"/></label>
                    <input class="form-control" name="phone" required/>
                </div>
                <div class="col-md-1">
                    <label class="form-label"><spring:message code="teacher.users.role"/></label>
                    <select class="form-select" name="role">
                        <option value="STUDENT">STUDENT</option>
                        <option value="TEACHER">TEACHER</option>
                    </select>
                </div>
            </div>
            <button class="btn btn-primary mt-3" type="submit"><spring:message code="common.create"/></button>
        </form>
    </div>

    <div class="table-responsive">
        <table class="table table-striped align-middle">
            <thead>
            <tr>
                <th><spring:message code="common.username"/></th>
                <th><spring:message code="common.update"/></th>
                <th><spring:message code="common.delete"/></th>
            </tr>
            </thead>
            <tbody>
            <c:forEach items="${users}" var="u">
                <tr>
                    <td>${u.username}</td>
                    <td style="min-width: 720px;">
                        <form method="post" action="<c:url value='/teacher/users/${u.id}/update'/>">
                            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

                            <div class="row g-2 align-items-center">
                                <div class="col-3">
                                    <input class="form-control" name="fullName" value="${u.fullName}" required/>
                                </div>
                                <div class="col-3">
                                    <input class="form-control" name="email" value="${u.email}" type="email" required/>
                                </div>
                                <div class="col-2">
                                    <input class="form-control" name="phone" value="${u.phone}" required/>
                                </div>
                                <div class="col-2">
                                    <select class="form-select" name="role" required>
                                        <option value="STUDENT" <c:if test="${u.role == 'STUDENT'}">selected</c:if>>STUDENT</option>
                                        <option value="TEACHER" <c:if test="${u.role == 'TEACHER'}">selected</c:if>>TEACHER</option>
                                    </select>
                                </div>
                                <div class="col-2">
                                    <input class="form-control" name="password" placeholder="<spring:message code='teacher.users.passwordNewOptional'/>" type="password"/>
                                </div>
                                <div class="col-12">
                                    <button class="btn btn-sm btn-primary" type="submit"><spring:message code="common.update"/></button>
                                </div>
                            </div>
                        </form>
                    </td>
                    <td style="width: 160px;">
                        <form method="post" action="<c:url value='/teacher/users/${u.id}/delete'/>">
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

