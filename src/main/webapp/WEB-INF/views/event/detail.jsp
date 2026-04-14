<%-- /WEB-INF/views/event/detail.jsp — 행사 상세 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="${event.title}" scope="request"/>
<c:set var="pageCss"   value="news.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx"  value="${pageContext.request.contextPath}"/>
<c:set var="user" value="${sessionScope.loginUser}"/>

<nav class="breadcrumb">
  <a href="${ctx}/">홈</a><span class="breadcrumb-sep">/</span>
  <a href="${ctx}/events-list">행사안내</a><span class="breadcrumb-sep">/</span>
  <span class="breadcrumb-current">${fn:escapeXml(event.title)}</span>
</nav>

<%-- 히어로 이미지 --%>
<div class="event-detail-hero">
  <c:choose>
    <c:when test="${not empty event.posterImage}">
      <img src="${fn:escapeXml(event.posterImage)}" alt="${fn:escapeXml(event.title)}">
    </c:when>
    <c:otherwise>
      <div class="img-ph img-ph-hero img-ph-xl" aria-hidden="true">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width=".8" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
      </div>
    </c:otherwise>
  </c:choose>
  <%-- D-Day 배지 --%>
  <div style="position:absolute;top:1rem;left:1rem;z-index:2">
    <c:choose>
      <c:when test="${event.dday eq 0}"> <span class="badge badge-danger" style="font-size:.875rem;padding:.25rem .875rem">오늘</span></c:when>
      <c:when test="${event.dday gt 0}"> <span class="badge badge-primary" style="font-size:.875rem;padding:.25rem .875rem">D-${event.dday}</span></c:when>
      <c:otherwise>                      <span class="badge badge-secondary" style="font-size:.875rem;padding:.25rem .875rem">종료</span></c:otherwise>
    </c:choose>
  </div>
</div>

<div class="event-detail-layout">

  <%-- 본문 --%>
<%--  <div class="event-detail-main">--%>
<%--    <c:if test="${not empty event.category}">--%>
<%--      <span class="badge badge-blue" style="margin-bottom:.75rem">${fn:escapeXml(event.category)}</span>--%>
<%--    </c:if>--%>
<%--    <h1 style="font-size:1.5rem;font-weight:var(--fw-bold);margin-bottom:.75rem;line-height:1.35">--%>
<%--      ${fn:escapeXml(event.title)}--%>
<%--    </h1>--%>
<%--    <div class="card">--%>
<%--      <div style="padding:1.5rem;font-size:.9375rem;line-height:1.9">--%>
<%--        <c:choose>--%>
<%--          <c:when test="${not empty event.content}">${event.content}</c:when>--%>
<%--          <c:otherwise><p style="color:var(--muted-fg)">${fn:escapeXml(event.description)}</p></c:otherwise>--%>
<%--        </c:choose>--%>
<%--      </div>--%>
<%--    </div>--%>
<%--  </div>--%>

  <div class="event-detail-main">
    <span class="badge badge-blue" style="margin-bottom:.75rem">카테고리${fn:escapeXml(event.category)}</span>
    <h1 style="font-size:1.5rem;font-weight:var(--fw-bold);margin-bottom:.75rem;line-height:1.35">
    제목
      ${fn:escapeXml(event.title)}
    </h1>
    <div class="card">
      <div style="padding:1.5rem;font-size:.9375rem;line-height:1.9">
      설명
        <c:choose>
          <c:when test="${not empty event.content}">${event.content}</c:when>
          <c:otherwise><p style="color:var(--muted-fg)">${fn:escapeXml(event.description)}</p></c:otherwise>
        </c:choose>
      </div>
    </div>
  </div>

  <%-- 사이드바 --%>
  <div class="event-detail-sidebar">

    <%-- 행사 정보 카드 --%>
    <div class="event-info-card">
      <h3 style="font-weight:var(--fw-bold);margin-bottom:.875rem">행사 정보</h3>
      <c:if test="${not empty event.startAt}">
        <div class="event-info-row">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
          <span class="event-info-label">기간</span>
          <span class="event-info-value">${event.startAt}<c:if test="${not empty event.endAt and event.endAt ne event.startAt}"> ~ ${event.endAt}</c:if></span>
        </div>
      </c:if>
      <c:if test="${not empty event.location}">
        <div class="event-info-row">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>
          <span class="event-info-label">장소</span>
          <span class="event-info-value">${fn:escapeXml(event.location)}</span>
        </div>
      </c:if>
      <c:if test="${not empty event.capacity}">
        <div class="event-info-row">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
          <span class="event-info-label">정원</span>
          <span class="event-info-value">${event.capacity}명</span>
        </div>
      </c:if>
    </div>

    <%-- 신청 버튼 --%>
    <c:if test="${event.dday ge 0}">
      <c:choose>
        <c:when test="${empty user}">
          <a href="${ctx}/login" class="btn btn-primary btn-full" style="height:3rem">로그인 후 신청</a>
        </c:when>
        <c:when test="${event.isRegistered}">
          <button class="btn btn-secondary btn-full" style="height:3rem" disabled>신청 완료</button>
        </c:when>
        <c:when test="${event.isFull}">
          <button class="btn btn-secondary btn-full" style="height:3rem" disabled>정원 마감</button>
        </c:when>
        <c:otherwise>
          <button class="btn btn-primary btn-full" id="applyBtn" style="height:3rem">행사 신청</button>
        </c:otherwise>
      </c:choose>
    </c:if>

    <a href="${ctx}/events-list" class="btn btn-outline btn-full">목록으로</a>

  </div>

</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
$('#applyBtn').on('click', function () {
  if (!confirm('이 행사에 신청하시겠습니까?')) return;
  $.post('${ctx}/events/${event.eventId}/apply')
    .done(function (r) { Toast.success(r.message || '신청이 완료되었습니다.'); setTimeout(() => location.reload(), 1000); })
    .fail(function (xhr) { Toast.error(xhr.responseJSON?.message || '신청에 실패했습니다.'); });
});
</script>
<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
