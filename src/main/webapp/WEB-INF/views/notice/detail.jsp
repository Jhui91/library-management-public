<%-- /WEB-INF/views/notice/detail.jsp — 공지사항 상세 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="${notice.title}" scope="request"/>
<c:set var="pageCss"   value="news.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<nav class="breadcrumb">
  <a href="${ctx}/">홈</a><span class="breadcrumb-sep">/</span>
  <a href="${ctx}/notices">공지공고</a><span class="breadcrumb-sep">/</span>
  <span class="breadcrumb-current">
    <c:choose>
      <c:when test="${notice.category eq 'notice'}">공지사항</c:when>
      <c:when test="${notice.category eq 'announcement'}">공고공모</c:when>
      <c:otherwise>${fn:escapeXml(notice.category)}</c:otherwise>
    </c:choose>
  </span>
</nav>

<div class="card" style="max-width:52rem;margin:0 auto">

  <%-- 헤더 --%>
  <div class="notice-detail-header">
    <c:if test="${not empty notice.category}">
      <span class="badge badge-outline" style="margin-bottom:.625rem">
        <c:choose>
          <c:when test="${notice.category eq 'notice'}">공지사항</c:when>
          <c:when test="${notice.category eq 'announcement'}">공고공모</c:when>
          <c:otherwise>${fn:escapeXml(notice.category)}</c:otherwise>
        </c:choose>
      </span>
    </c:if>
    <h1 class="notice-detail-title">${fn:escapeXml(notice.title)}</h1>
    <div class="notice-detail-meta">
      <%-- events.created_at --%>
      <span><fmt:formatDate value="${notice.createdAt}" pattern="yyyy-MM-dd"/></span>
      <%-- events.view_count --%>
      <span>조회 ${notice.viewCount}</span>
    </div>
  </div>

  <%-- 본문 --%>
  <div class="notice-detail-body">
    <c:choose>
      <c:when test="${not empty notice.description}">
        ${notice.description}
      </c:when>
      <c:otherwise>
        <p style="color:var(--muted-fg)">내용이 없습니다.</p>
      </c:otherwise>
    </c:choose>
  </div>

  <%-- 이전글 / 다음글 (eventId 기준) --%>
  <div class="notice-detail-nav">
    <c:if test="${not empty prevNotice}">
      <a href="${ctx}/notice/${prevNotice.eventId}" class="notice-nav-item">
        <span class="notice-nav-label">이전글</span>
        <span class="notice-nav-title">${fn:escapeXml(prevNotice.title)}</span>
        <span style="font-size:.8125rem;color:var(--muted-fg);flex-shrink:0">
          <fmt:formatDate value="${prevNotice.createdAt}" pattern="yyyy-MM-dd"/>
        </span>
      </a>
    </c:if>
    <c:if test="${not empty nextNotice}">
      <a href="${ctx}/notice/${nextNotice.eventId}" class="notice-nav-item">
        <span class="notice-nav-label">다음글</span>
        <span class="notice-nav-title">${fn:escapeXml(nextNotice.title)}</span>
        <span style="font-size:.8125rem;color:var(--muted-fg);flex-shrink:0">
          <fmt:formatDate value="${nextNotice.createdAt}" pattern="yyyy-MM-dd"/>
        </span>
      </a>
    </c:if>
  </div>
</div>

<div style="margin-top:1.25rem;text-align:center">
  <a href="${ctx}/notices" class="btn btn-outline">목록으로</a>
</div>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
