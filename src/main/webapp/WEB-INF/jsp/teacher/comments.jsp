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
    <title><spring:message code="teacher.comments.heading"/></title>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="<c:url value='/'/>"><spring:message code="app.title"/></a>
        <div class="ms-auto d-flex align-items-center gap-2">
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/teacher/comments?lang=en'/>">English</a>
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/teacher/comments?lang=zh_TW'/>">繁體中文</a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/teacher'/>"><spring:message code="teacher.nav.panel"/></a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/teacher/users'/>"><spring:message code="teacher.nav.users"/></a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/teacher/lectures'/>"><spring:message code="teacher.nav.lectures"/></a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/teacher/polls'/>"><spring:message code="teacher.nav.polls"/></a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/teacher/votes'/>"><spring:message code="teacher.nav.votes"/></a>
            <a class="btn btn-sm btn-primary" href="<c:url value='/user/profile'/>"><spring:message code="nav.profile"/></a>
            <form method="post" action="<c:url value='/logout'/>" class="m-0">
                <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                <button class="btn btn-sm btn-outline-light" type="submit"><spring:message code="nav.logout"/></button>
            </form>
        </div>
    </div>
</nav>

<main class="container mt-4" style="max-width: 1100px;">
    <h1 class="mb-3"><spring:message code="teacher.comments.heading"/></h1>

    <a href="<c:url value='/'/>" class="btn btn-sm btn-outline-secondary mb-3"><spring:message code="nav.home"/></a>

    <c:set var="isZh" value="${pageContext.response.locale.language eq 'zh'}"/>
    <c:set var="biDelim" value="|||"/>

    <c:choose>
        <c:when test="${empty comments}">
            <div class="text-muted"><spring:message code="teacher.comments.none"/></div>
        </c:when>
        <c:otherwise>
            <div class="table-responsive">
                <table class="table table-striped align-middle">
                    <thead>
                    <tr>
                        <th><spring:message code="teacher.comments.user"/></th>
                        <th><spring:message code="teacher.comments.content"/></th>
                        <th><spring:message code="teacher.comments.createdAt"/></th>
                        <th><spring:message code="teacher.comments.source"/></th>
                        <th></th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${comments}" var="cmt">
                        <tr>
                            <td>${cmt.user.username} (${cmt.user.fullName})</td>
                            <td style="max-width: 460px;">
                                <c:choose>
                                    <c:when test="${fn:contains(cmt.content, biDelim)}">
                                        <c:choose>
                                            <c:when test="${isZh}">${fn:substringAfter(cmt.content, biDelim)}</c:when>
                                            <c:otherwise>${fn:substringBefore(cmt.content, biDelim)}</c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>${cmt.content}</c:otherwise>
                                </c:choose>
                            </td>
                            <td>${cmt.createdAt}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${cmt.lecture != null}">
                                        <spring:message code="teacher.comments.lecture"/>:
                                        <c:choose>
                                            <c:when test="${fn:contains(cmt.lecture.title, biDelim)}">
                                                <c:choose>
                                                    <c:when test="${isZh}">${fn:substringAfter(cmt.lecture.title, biDelim)}</c:when>
                                                    <c:otherwise>${fn:substringBefore(cmt.lecture.title, biDelim)}</c:otherwise>
                                                </c:choose>
                                            </c:when>
                                            <c:otherwise>${cmt.lecture.title}</c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>
                                        <spring:message code="teacher.comments.poll"/>:
                                        <c:choose>
                                            <c:when test="${fn:contains(cmt.poll.question, biDelim)}">
                                                <c:choose>
                                                    <c:when test="${isZh}">${fn:substringAfter(cmt.poll.question, biDelim)}</c:when>
                                                    <c:otherwise>${fn:substringBefore(cmt.poll.question, biDelim)}</c:otherwise>
                                                </c:choose>
                                            </c:when>
                                            <c:otherwise>${cmt.poll.question}</c:otherwise>
                                        </c:choose>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${cmt.lecture != null}">
                                        <a class="btn btn-sm btn-outline-primary" href="<c:url value='/lectures/${cmt.lecture.id}'/>"><spring:message
                                                code="teacher.comments.view"/></a>
                                    </c:when>
                                    <c:otherwise>
                                        <a class="btn btn-sm btn-outline-primary" href="<c:url value='/polls/${cmt.poll.id}'/>"><spring:message
                                                code="teacher.comments.view"/></a>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                        </tr>
                    </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:otherwise>
    </c:choose>
</main>
</body>
</html>

