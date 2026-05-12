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
    <title><spring:message code="votes.heading"/></title>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="<c:url value='/'/>"><spring:message code="app.title"/></a>
        <div class="ms-auto d-flex align-items-center gap-2">
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/user/votes?lang=en'/>">English</a>
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/user/votes?lang=zh_TW'/>">繁體中文</a>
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
    <h1 class="mb-3"><spring:message code="votes.heading"/></h1>

    <c:set var="isZh" value="${pageContext.response.locale.language eq 'zh'}"/>
    <c:set var="biDelim" value="|||"/>

    <a href="<c:url value='/'/>" class="btn btn-sm btn-outline-secondary mb-3"><spring:message code="nav.home"/></a>

    <c:choose>
        <c:when test="${empty votes}">
            <div class="text-muted"><spring:message code="votes.none"/></div>
        </c:when>
        <c:otherwise>
            <div class="table-responsive">
                <table class="table table-striped align-middle">
                    <thead>
                    <tr>
                        <th>Poll</th>
                        <th>Selected Option</th>
                        <th>Vote Time</th>
                        <th></th>
                    </tr>
                    </thead>
                    <tbody>
                    <c:forEach items="${votes}" var="v">
                        <tr>
                            <td>
                                <c:choose>
                                    <c:when test="${fn:contains(v.poll.question, biDelim)}">
                                        <c:choose>
                                            <c:when test="${isZh}">${fn:substringAfter(v.poll.question, biDelim)}</c:when>
                                            <c:otherwise>${fn:substringBefore(v.poll.question, biDelim)}</c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>${v.poll.question}</c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <c:choose>
                                    <c:when test="${v.selectedOption == 1}">
                                        <c:choose>
                                            <c:when test="${fn:contains(v.poll.option1, biDelim)}">
                                                <c:choose>
                                                    <c:when test="${isZh}">${fn:substringAfter(v.poll.option1, biDelim)}</c:when>
                                                    <c:otherwise>${fn:substringBefore(v.poll.option1, biDelim)}</c:otherwise>
                                                </c:choose>
                                            </c:when>
                                            <c:otherwise>${v.poll.option1}</c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:when test="${v.selectedOption == 2}">
                                        <c:choose>
                                            <c:when test="${fn:contains(v.poll.option2, biDelim)}">
                                                <c:choose>
                                                    <c:when test="${isZh}">${fn:substringAfter(v.poll.option2, biDelim)}</c:when>
                                                    <c:otherwise>${fn:substringBefore(v.poll.option2, biDelim)}</c:otherwise>
                                                </c:choose>
                                            </c:when>
                                            <c:otherwise>${v.poll.option2}</c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:when test="${v.selectedOption == 3}">
                                        <c:choose>
                                            <c:when test="${fn:contains(v.poll.option3, biDelim)}">
                                                <c:choose>
                                                    <c:when test="${isZh}">${fn:substringAfter(v.poll.option3, biDelim)}</c:when>
                                                    <c:otherwise>${fn:substringBefore(v.poll.option3, biDelim)}</c:otherwise>
                                                </c:choose>
                                            </c:when>
                                            <c:otherwise>${v.poll.option3}</c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:when test="${v.selectedOption == 4}">
                                        <c:choose>
                                            <c:when test="${fn:contains(v.poll.option4, biDelim)}">
                                                <c:choose>
                                                    <c:when test="${isZh}">${fn:substringAfter(v.poll.option4, biDelim)}</c:when>
                                                    <c:otherwise>${fn:substringBefore(v.poll.option4, biDelim)}</c:otherwise>
                                                </c:choose>
                                            </c:when>
                                            <c:otherwise>${v.poll.option4}</c:otherwise>
                                        </c:choose>
                                    </c:when>
                                    <c:otherwise>
                                        <c:choose>
                                            <c:when test="${fn:contains(v.poll.option5, biDelim)}">
                                                <c:choose>
                                                    <c:when test="${isZh}">${fn:substringAfter(v.poll.option5, biDelim)}</c:when>
                                                    <c:otherwise>${fn:substringBefore(v.poll.option5, biDelim)}</c:otherwise>
                                                </c:choose>
                                            </c:when>
                                            <c:otherwise>${v.poll.option5}</c:otherwise>
                                        </c:choose>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>${v.voteTime}</td>
                            <td>
                                <a class="btn btn-sm btn-outline-primary" href="<c:url value='/polls/${v.poll.id}'/>">View Poll</a>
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

