<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <title><spring:message code="teacher.lectureManage.title"/></title>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="<c:url value='/'/>"><spring:message code="app.title"/></a>
        <div class="ms-auto d-flex align-items-center gap-2">
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/teacher/lectures/${lecture.id}?lang=en'/>">English</a>
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/teacher/lectures/${lecture.id}?lang=zh_TW'/>">繁體中文</a>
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
    <h1 class="mb-3"><spring:message code="teacher.lectureManage.heading"/> #${lecture.id}</h1>

    <a href="<c:url value='/'/>" class="btn btn-sm btn-outline-secondary mb-3"><spring:message code="nav.home"/></a>

    <div class="card p-3 mb-4">
        <h2 class="h5 mb-3"><spring:message code="teacher.lectureManage.update.heading"/></h2>
        <form method="post" action="<c:url value='/teacher/lectures/${lecture.id}/update'/>">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <div class="row g-2">
                <div class="col-md-4">
                    <label class="form-label"><spring:message code="common.title"/></label>
                    <input class="form-control" name="title" value="${updateForm.title}" required/>
                </div>
                <div class="col-md-8">
                    <label class="form-label"><spring:message code="common.summary"/></label>
                    <input class="form-control" name="summary" value="${updateForm.summary}" required/>
                </div>
            </div>
            <button class="btn btn-primary mt-3" type="submit"><spring:message code="common.update"/></button>
        </form>
        <form method="post" action="<c:url value='/teacher/lectures/${lecture.id}/delete'/>" class="mt-2">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <button class="btn btn-sm btn-danger" type="submit"><spring:message code="common.delete"/></button>
        </form>
    </div>

    <div class="card p-3 mb-4">
        <h2 class="h5 mb-3"><spring:message code="materials.heading"/></h2>

        <div class="list-group mb-4">
            <c:forEach items="${materials}" var="mat">
                <div class="list-group-item">
                    <div class="d-flex justify-content-between align-items-start gap-2">
                        <div>
                            <div class="fw-semibold">
                                <a href="<c:url value='/materials/${mat.id}/download'/>">${mat.fileName}</a>
                            </div>
                            <div class="text-muted small mb-1">${mat.uploadTime}</div>
                            <div>${mat.description}</div>
                        </div>
                        <div>
                            <form method="post" action="<c:url value='/teacher/lectures/${lecture.id}/materials/${mat.id}/delete'/>">
                                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                <button class="btn btn-sm btn-danger" type="submit"><spring:message code="common.delete"/></button>
                            </form>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>

        <h3 class="h6 mb-2"><spring:message code="teacher.lectureManage.materials.add.heading"/></h3>
        <form method="post" action="<c:url value='/teacher/lectures/${lecture.id}/materials/upload'/>" enctype="multipart/form-data">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <div class="row g-2">
                <div class="col-md-6">
                    <label class="form-label"><spring:message code="teacher.lectureManage.materials.file"/></label>
                    <input class="form-control" type="file" name="file" required/>
                </div>
                <div class="col-md-6">
                    <label class="form-label"><spring:message code="teacher.lectureManage.materials.description"/></label>
                    <input class="form-control" name="description"/>
                </div>
            </div>
            <button class="btn btn-primary mt-3" type="submit"><spring:message code="teacher.lectureManage.materials.upload"/></button>
        </form>
    </div>

    <div class="card p-3">
        <h2 class="h5 mb-3"><spring:message code="comments.heading"/></h2>
        <c:choose>
            <c:when test="${empty comments}">
                <div class="text-muted"><spring:message code="comments.none"/></div>
            </c:when>
            <c:otherwise>
                <div class="list-group">
                    <c:forEach items="${comments}" var="cmt">
                        <div class="list-group-item">
                            <div class="d-flex justify-content-between align-items-start gap-2">
                                <div>
                                    <div class="fw-semibold">${cmt.user.fullName}</div>
                                    <div class="text-muted small mb-1">${cmt.createdAt}</div>
                                    <div>${cmt.content}</div>
                                </div>
                                <div>
                                    <form method="post" action="<c:url value='/teacher/lectures/${lecture.id}/comments/${cmt.id}/delete'/>">
                                        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                                        <button class="btn btn-sm btn-danger" type="submit"><spring:message code="common.delete"/></button>
                                    </form>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</main>
</body>
</html>

