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
    <title><spring:message code="index.heading"/></title>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="<c:url value='/'/>"><spring:message code="app.title"/></a>

        <div class="ms-auto d-flex align-items-center gap-2">
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/?lang=en'/>">English</a>
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/?lang=zh_TW'/>">繁體中文</a>

            <c:if test="${pageContext.request.userPrincipal == null}">
                <a class="btn btn-sm btn-primary" href="<c:url value='/login'/>"><spring:message code="nav.login"/></a>
                <a class="btn btn-sm btn-secondary" href="<c:url value='/register'/>"><spring:message code="nav.register"/></a>
            </c:if>

            <c:if test="${pageContext.request.userPrincipal != null}">
                <a class="btn btn-sm btn-primary" href="<c:url value='/user/votes'/>"><spring:message code="nav.votes"/></a>
                <a class="btn btn-sm btn-primary" href="<c:url value='/user/comments'/>"><spring:message code="nav.comments"/></a>
                <a class="btn btn-sm btn-primary" href="<c:url value='/user/profile'/>"><spring:message code="nav.profile"/></a>
                <c:if test="${pageContext.request.isUserInRole('ROLE_TEACHER')}">
                    <a class="btn btn-sm btn-warning" href="<c:url value='/teacher'/>"><spring:message code="teacher.nav.panel"/></a>
                </c:if>
                <form method="post" action="<c:url value='/logout'/>" class="m-0">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    <button class="btn btn-sm btn-outline-light" type="submit"><spring:message code="nav.logout"/></button>
                </form>
            </c:if>
        </div>
    </div>
</nav>

<main class="container mt-4">
    <h1 class="mb-2">${courseName}</h1>
    <p class="text-muted"><spring:message code="index.description"/></p>

    <c:set var="isZh" value="${pageContext.response.locale.language eq 'zh'}"/>
    <c:set var="biDelim" value="|||"/>

    <h2 class="mt-4"><spring:message code="lectures.heading"/></h2>
    <c:choose>
        <c:when test="${empty lectures}">
            <div class="text-muted"><spring:message code="lectures.none"/></div>
        </c:when>
        <c:otherwise>
            <div class="list-group">
                <c:forEach items="${lectures}" var="l">
                    <a class="list-group-item list-group-item-action" href="<c:url value='/lectures/${l.id}'/>">
                        <div class="fw-semibold">
                            <c:choose>
                                <c:when test="${fn:contains(l.title, biDelim)}">
                                    <c:choose>
                                        <c:when test="${isZh}">${fn:substringAfter(l.title, biDelim)}</c:when>
                                        <c:otherwise>${fn:substringBefore(l.title, biDelim)}</c:otherwise>
                                    </c:choose>
                                </c:when>
                                <c:otherwise>${l.title}</c:otherwise>
                            </c:choose>
                        </div>
                        <div class="text-muted">
                            <c:choose>
                                <c:when test="${fn:contains(l.summary, biDelim)}">
                                    <c:choose>
                                        <c:when test="${isZh}">${fn:substringAfter(l.summary, biDelim)}</c:when>
                                        <c:otherwise>${fn:substringBefore(l.summary, biDelim)}</c:otherwise>
                                    </c:choose>
                                </c:when>
                                <c:otherwise>${l.summary}</c:otherwise>
                            </c:choose>
                        </div>
                    </a>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>

    <h2 class="mt-4"><spring:message code="polls.heading"/></h2>
    <c:choose>
        <c:when test="${empty polls}">
            <div class="text-muted"><spring:message code="polls.none"/></div>
        </c:when>
        <c:otherwise>
            <div class="list-group">
                <c:forEach items="${polls}" var="p">
                    <a class="list-group-item list-group-item-action" href="<c:url value='/polls/${p.id}'/>">
                        <div class="fw-semibold">
                            <c:choose>
                                <c:when test="${fn:contains(p.question, biDelim)}">
                                    <c:choose>
                                        <c:when test="${isZh}">${fn:substringAfter(p.question, biDelim)}</c:when>
                                        <c:otherwise>${fn:substringBefore(p.question, biDelim)}</c:otherwise>
                                    </c:choose>
                                </c:when>
                                <c:otherwise>${p.question}</c:otherwise>
                            </c:choose>
                        </div>
                    </a>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</main>
</body>
</html>

