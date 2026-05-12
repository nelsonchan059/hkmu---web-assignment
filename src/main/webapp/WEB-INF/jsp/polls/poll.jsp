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
    <title>${poll.question}</title>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="<c:url value='/'/>"><spring:message code="app.title"/></a>
        <div class="ms-auto d-flex align-items-center gap-2">
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/polls/${poll.id}?lang=en'/>">English</a>
            <a class="btn btn-sm btn-outline-light" href="<c:url value='/polls/${poll.id}?lang=zh_TW'/>">繁體中文</a>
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

    <h1 class="mb-3">
        <c:choose>
            <c:when test="${fn:contains(poll.question, biDelim)}">
                <c:choose>
                    <c:when test="${isZh}">${fn:substringAfter(poll.question, biDelim)}</c:when>
                    <c:otherwise>${fn:substringBefore(poll.question, biDelim)}</c:otherwise>
                </c:choose>
            </c:when>
            <c:otherwise>${poll.question}</c:otherwise>
        </c:choose>
    </h1>

    <div class="row g-4">
        <div class="col-lg-6">
            <div class="card p-3">
                <h2 class="h5 mb-3"><spring:message code="poll.vote"/></h2>
                <form method="post" action="<c:url value='/polls/${poll.id}/vote'/>">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>

                    <c:forEach begin="1" end="5" var="i">
                        <c:choose>
                            <c:when test="${i == 1}">
                                <label class="form-check">
                                    <input class="form-check-input" type="radio" name="selectedOption" value="1"
                                           <c:if test="${selectedOption == 1}">checked</c:if> required>
                                    <span class="form-check-label">
                                        <c:choose>
                                            <c:when test="${fn:contains(poll.option1, biDelim)}">
                                                <c:choose>
                                                    <c:when test="${isZh}">${fn:substringAfter(poll.option1, biDelim)}</c:when>
                                                    <c:otherwise>${fn:substringBefore(poll.option1, biDelim)}</c:otherwise>
                                                </c:choose>
                                            </c:when>
                                            <c:otherwise>${poll.option1}</c:otherwise>
                                        </c:choose>
                                        - ${voteCounts[1]} <spring:message code="poll.votesSuffix"/>
                                    </span>
                                </label>
                            </c:when>
                            <c:when test="${i == 2}">
                                <label class="form-check">
                                    <input class="form-check-input" type="radio" name="selectedOption" value="2"
                                           <c:if test="${selectedOption == 2}">checked</c:if> required>
                                    <span class="form-check-label">
                                        <c:choose>
                                            <c:when test="${fn:contains(poll.option2, biDelim)}">
                                                <c:choose>
                                                    <c:when test="${isZh}">${fn:substringAfter(poll.option2, biDelim)}</c:when>
                                                    <c:otherwise>${fn:substringBefore(poll.option2, biDelim)}</c:otherwise>
                                                </c:choose>
                                            </c:when>
                                            <c:otherwise>${poll.option2}</c:otherwise>
                                        </c:choose>
                                        - ${voteCounts[2]} <spring:message code="poll.votesSuffix"/>
                                    </span>
                                </label>
                            </c:when>
                            <c:when test="${i == 3}">
                                <label class="form-check">
                                    <input class="form-check-input" type="radio" name="selectedOption" value="3"
                                           <c:if test="${selectedOption == 3}">checked</c:if> required>
                                    <span class="form-check-label">
                                        <c:choose>
                                            <c:when test="${fn:contains(poll.option3, biDelim)}">
                                                <c:choose>
                                                    <c:when test="${isZh}">${fn:substringAfter(poll.option3, biDelim)}</c:when>
                                                    <c:otherwise>${fn:substringBefore(poll.option3, biDelim)}</c:otherwise>
                                                </c:choose>
                                            </c:when>
                                            <c:otherwise>${poll.option3}</c:otherwise>
                                        </c:choose>
                                        - ${voteCounts[3]} <spring:message code="poll.votesSuffix"/>
                                    </span>
                                </label>
                            </c:when>
                            <c:when test="${i == 4}">
                                <label class="form-check">
                                    <input class="form-check-input" type="radio" name="selectedOption" value="4"
                                           <c:if test="${selectedOption == 4}">checked</c:if> required>
                                    <span class="form-check-label">
                                        <c:choose>
                                            <c:when test="${fn:contains(poll.option4, biDelim)}">
                                                <c:choose>
                                                    <c:when test="${isZh}">${fn:substringAfter(poll.option4, biDelim)}</c:when>
                                                    <c:otherwise>${fn:substringBefore(poll.option4, biDelim)}</c:otherwise>
                                                </c:choose>
                                            </c:when>
                                            <c:otherwise>${poll.option4}</c:otherwise>
                                        </c:choose>
                                        - ${voteCounts[4]} <spring:message code="poll.votesSuffix"/>
                                    </span>
                                </label>
                            </c:when>
                            <c:otherwise>
                                <label class="form-check">
                                    <input class="form-check-input" type="radio" name="selectedOption" value="5"
                                           <c:if test="${selectedOption == 5}">checked</c:if> required>
                                    <span class="form-check-label">
                                        <c:choose>
                                            <c:when test="${fn:contains(poll.option5, biDelim)}">
                                                <c:choose>
                                                    <c:when test="${isZh}">${fn:substringAfter(poll.option5, biDelim)}</c:when>
                                                    <c:otherwise>${fn:substringBefore(poll.option5, biDelim)}</c:otherwise>
                                                </c:choose>
                                            </c:when>
                                            <c:otherwise>${poll.option5}</c:otherwise>
                                        </c:choose>
                                        - ${voteCounts[5]} <spring:message code="poll.votesSuffix"/>
                                    </span>
                                </label>
                            </c:otherwise>
                        </c:choose>
                    </c:forEach>

                    <button type="submit" class="btn btn-primary mt-3 w-100"><spring:message code="poll.vote"/></button>
                </form>
            </div>
        </div>

        <div class="col-lg-6">
            <div class="card p-3">
                <h2 class="h5 mb-3"><spring:message code="comments.heading"/></h2>
                <c:choose>
                    <c:when test="${empty comments}">
                        <div class="text-muted"><spring:message code="comments.none"/></div>
                    </c:when>
                    <c:otherwise>
                        <div class="list-group mb-3">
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

                <h2 class="h6 mb-2"><spring:message code="poll.addComment"/></h2>
                <form method="post" action="<c:url value='/polls/${poll.id}/comments'/>">
                    <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
                    <textarea class="form-control mb-2" name="content" rows="3" required></textarea>
                    <button class="btn btn-primary w-100" type="submit"><spring:message code="poll.addComment"/></button>
                </form>
            </div>
        </div>
    </div>
</main>
</body>
</html>

