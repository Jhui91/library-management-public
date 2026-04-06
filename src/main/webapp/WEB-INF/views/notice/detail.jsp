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
  <span class="breadcrumb-current">${fn:escapeXml(notice.category)}</span>
</nav>

<div class="card" style="max-width:52rem;margin:0 auto">

  <%-- 헤더 --%>
  <div class="notice-detail-header">
    <c:if test="${not empty notice.category}">
      <span class="badge badge-outline" style="margin-bottom:.625rem">${fn:escapeXml(notice.category)}</span>
    </c:if>
    <h1 class="notice-detail-title">${fn:escapeXml(notice.title)}</h1>
    <div class="notice-detail-meta">
      <span><fmt:formatDate value="${notice.createdAt}" pattern="yyyy-MM-dd"/></span>
      <span>조회 ${notice.viewCount}</span>
      <c:if test="${not empty notice.author}"><span>${fn:escapeXml(notice.author)}</span></c:if>
    </div>
  </div>

  <%-- 본문 --%>
  <div class="notice-detail-body">
    <c:choose>
      <c:when test="${not empty notice.content}">
        ${notice.content}
      </c:when>
      <c:otherwise>
        <p style="color:var(--muted-fg)">내용이 없습니다.</p>
      </c:otherwise>
    </c:choose>
  </div>

  <%-- 첨부파일 --%>
  <c:if test="${not empty attachments}">
    <div style="padding:1rem 1.5rem;border-top:1px solid var(--border);background:var(--secondary)">
      <p style="font-size:.875rem;font-weight:var(--fw-semibold);margin-bottom:.625rem">첨부파일</p>
      <ul style="list-style:none;display:flex;flex-direction:column;gap:.375rem">
        <c:forEach var="f" items="${attachments}">
          <li>
            <a href="${ctx}/notice/download/${f.fileId}" class="btn btn-ghost btn-sm" style="padding-left:0;gap:.375rem">
              <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 15v4a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2v-4"/><polyline points="7 10 12 15 17 10"/><line x1="12" y1="15" x2="12" y2="3"/></svg>
              ${fn:escapeXml(f.originalName)}
            </a>
          </li>
        </c:forEach>
      </ul>
    </div>
  </c:if>

  <%-- 이전글 / 다음글 --%>
  <div class="notice-detail-nav">
    <c:if test="${not empty prevNotice}">
      <a href="${ctx}/notice/${prevNotice.noticeId}" class="notice-nav-item">
        <span class="notice-nav-label">이전글</span>
        <span class="notice-nav-title">${fn:escapeXml(prevNotice.title)}</span>
        <span style="font-size:.8125rem;color:var(--muted-fg);flex-shrink:0"><fmt:formatDate value="${prevNotice.createdAt}" pattern="yyyy-MM-dd"/></span>
      </a>
    </c:if>
    <c:if test="${not empty nextNotice}">
      <a href="${ctx}/notice/${nextNotice.noticeId}" class="notice-nav-item">
        <span class="notice-nav-label">다음글</span>
        <span class="notice-nav-title">${fn:escapeXml(nextNotice.title)}</span>
        <span style="font-size:.8125rem;color:var(--muted-fg);flex-shrink:0"><fmt:formatDate value="${nextNotice.createdAt}" pattern="yyyy-MM-dd"/></span>
      </a>
    </c:if>
  </div>

</div>

<div style="margin-top:1.25rem;text-align:center">
  <a href="${ctx}/notices" class="btn btn-outline">목록으로</a>
</div>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
