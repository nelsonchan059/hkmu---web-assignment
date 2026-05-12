<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>
<!doctype html>
<html lang="en">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <title>${lecture.title}</title>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="<c:url value='/'/>"><spring:message code="app.title"/></a>
        <div class="ms-auto d-flex align-items-center gap-2">
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/lectures/${lecture.id}?lang=en'/>">English</a>
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/lectures/${lecture.id}?lang=zh_TW'/>">繁體中文</a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/user/votes'/>"><spring:message code="nav.votes"/></a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/user/comments'/>"><spring:message code="nav.comments"/></a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/user/profile'/>"><spring:message code="nav.profile"/></a>
            <form method="post" action="<c:url value='/logout'/>" class="m-0">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                <button class="btn btn-sm btn-outline-light" type="submit"><spring:message code="nav.logout"/></button>
            </form>
        </div>
    </div>
</nav>

<main class="container mt-4">
    <c:set var="isZh" value="${pageContext.response.locale.language eq 'zh'}"/>
    <c:set var="biDelim" value="|||"/>

    <a href="<c:url value='/'/>" class="btn btn-sm btn-outline-secondary mb-3"><spring:message code="nav.home"/></a>

    <h1 class="mb-2">
        <c:choose>
            <c:when test="${fn:contains(lecture.title, biDelim)}">
                <c:choose>
                    <c:when test="${isZh}">${fn:substringAfter(lecture.title, biDelim)}</c:when>
                    <c:otherwise>${fn:substringBefore(lecture.title, biDelim)}</c:otherwise>
                </c:choose>
            </c:when>
            <c:otherwise>${lecture.title}</c:otherwise>
        </c:choose>
    </h1>
    <p class="text-muted">
        <c:choose>
            <c:when test="${fn:contains(lecture.summary, biDelim)}">
                <c:choose>
                    <c:when test="${isZh}">${fn:substringAfter(lecture.summary, biDelim)}</c:when>
                    <c:otherwise>${fn:substringBefore(lecture.summary, biDelim)}</c:otherwise>
                </c:choose>
            </c:when>
            <c:otherwise>${lecture.summary}</c:otherwise>
        </c:choose>
    </p>

    <h2 class="mt-4"><spring:message code="materials.heading"/></h2>
    <c:choose>
        <c:when test="${empty materials}">
            <div class="text-muted"><spring:message code="materials.none"/></div>
        </c:when>
        <c:otherwise>
            <div class="list-group">
                <c:forEach items="${materials}" var="mat">
                    <div class="list-group-item">
                        <div class="fw-semibold">
                            <a href="<c:url value='/materials/${mat.id}/download'/>">${mat.fileName}</a>
                        </div>
                        <div class="text-muted small mb-1">${mat.uploadTime}</div>
                        <div>
                            <c:choose>
                                <c:when test="${mat.description != null && fn:contains(mat.description, biDelim)}">
                                    <c:choose>
                                        <c:when test="${isZh}">${fn:substringAfter(mat.description, biDelim)}</c:when>
                                        <c:otherwise>${fn:substringBefore(mat.description, biDelim)}</c:otherwise>
                                    </c:choose>
                                </c:when>
                                <c:otherwise>${mat.description}</c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>

    <h2 class="mt-4"><spring:message code="comments.heading"/></h2>
    <c:choose>
        <c:when test="${empty comments}">
            <div class="text-muted"><spring:message code="comments.none"/></div>
        </c:when>
        <c:otherwise>
            <div class="list-group">
                <c:forEach items="${comments}" var="cmt">
                    <div class="list-group-item">
                        <div class="fw-semibold">${cmt.user.fullName}</div>
                        <div class="text-muted small mb-2">${cmt.createdAt}</div>
                        <div>
                            <c:choose>
                                <c:when test="${fn:contains(cmt.content, biDelim)}">
                                    <c:choose>
                                        <c:when test="${isZh}">${fn:substringAfter(cmt.content, biDelim)}</c:when>
                                        <c:otherwise>${fn:substringBefore(cmt.content, biDelim)}</c:otherwise>
                                    </c:choose>
                                </c:when>
                                <c:otherwise>${cmt.content}</c:otherwise>
                            </c:choose>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>

    <h2 class="mt-4"><spring:message code="lecture.addComment"/></h2>
    <form method="post" action="<c:url value='/lectures/${lecture.id}/comments'/>" class="card p-3">
        <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
        <div class="mb-2">
            <textarea class="form-control" name="content" rows="3" required></textarea>
        </div>
        <button class="btn btn-primary" type="submit"><spring:message code="poll.addComment"/></button>
    </form>
</main>
</body>
</html>

