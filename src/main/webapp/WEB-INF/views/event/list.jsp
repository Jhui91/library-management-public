<%-- /WEB-INF/views/event/list.jsp — 행사 목록 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="행사안내" scope="request"/>
<c:set var="pageCss"   value="news.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<nav class="breadcrumb">
  <a href="${ctx}/">홈</a><span class="breadcrumb-sep">/</span>
  <span class="breadcrumb-current">행사안내</span>
</nav>
<h1 class="page-hero-title">문화·행사</h1>
<p class="page-hero-desc" style="margin-bottom:1.5rem">서울작은도서관에서 진행하는 다양한 문화행사와 교육 프로그램을 만나보세요</p>

<%-- 필터 --%>
<div class="calendar-filters">
  <button class="cal-filter-btn ${empty param.status ? 'active':''}"
          onclick="setFilter('status','')">전체</button>
  <button class="cal-filter-btn ${param.status eq 'upcoming' ? 'active':''}"
          onclick="setFilter('status','upcoming')">진행 예정</button>
  <button class="cal-filter-btn ${param.status eq 'past' ? 'active':''}"
          onclick="setFilter('status','past')">종료</button>
</div>

<%-- 카테고리 필터 --%>
<div class="calendar-filters" style="margin-bottom:1.5rem">
  <button class="cal-filter-btn ${empty param.cat ? 'active':''}"
          onclick="setFilter('cat','')">전체</button>
  <c:forEach var="cat" items="${categoryList}">
    <button class="cal-filter-btn ${param.cat eq cat ? 'active':''}"
            onclick="setFilter('cat','${fn:escapeXml(cat)}')">${fn:escapeXml(cat)}</button>
  </c:forEach>
</div>

<%-- 행사 그리드 --%>
<c:choose>
  <c:when test="${not empty eventList}">
    <div class="event-grid">
      <c:forEach var="ev" items="${eventList}">
        <a href="${ctx}/events-list/${ev.eventId}" class="event-card">
          <div class="event-card-thumb">
            <c:choose>
              <c:when test="${not empty ev.posterImage}">
                <img src="${fn:escapeXml(ev.posterImage)}" alt="${fn:escapeXml(ev.title)}" loading="lazy">
              </c:when>
              <c:otherwise>
                <%-- 이미지 없어도 16:9 공간 유지 --%>
                <div class="img-ph img-ph-hero img-ph-xl" aria-hidden="true">
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                </div>
              </c:otherwise>
            </c:choose>
            <div class="event-card-status">
              <c:choose>
                <c:when test="${ev.dday eq 0}"> <span class="badge badge-danger" >오늘</span></c:when>
                <c:when test="${ev.dday gt 0}"> <span class="badge badge-primary">D-${ev.dday}</span></c:when>
                <c:otherwise>                   <span class="badge badge-secondary">종료</span></c:otherwise>
              </c:choose>
            </div>
          </div>
          <div class="event-card-body">
            <div class="event-card-category">${fn:escapeXml(ev.category)}</div>
            <p class="event-card-title">${fn:escapeXml(ev.title)}</p>
            <p class="event-card-desc">${fn:escapeXml(ev.description)}</p>
            <div class="event-card-meta">
              <div class="event-card-meta-row">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                <span>${ev.startAt} ~ ${ev.endAt}</span>
              </div>
              <c:if test="${not empty ev.location}">
                <div class="event-card-meta-row">
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>
                  <span>${fn:escapeXml(ev.location)}</span>
                </div>
              </c:if>
            </div>
          </div>
        </a>
      </c:forEach>
    </div>

    <%-- 페이지네이션 --%>
    <c:if test="${totalPages > 1}">
      <nav class="pagination">
        <c:forEach begin="1" end="${totalPages}" var="p">
          <a href="?page=${p}&cat=${fn:escapeXml(param.cat)}&status=${param.status}"
             class="page-btn ${p eq currentPage ? 'active':''}">${p}</a>
        </c:forEach>
      </nav>
    </c:if>
  </c:when>
  <c:otherwise>
    <div class="empty-state">
      <div class="empty-icon"><svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg></div>
      <p class="empty-title">행사가 없습니다</p>
    </div>
  </c:otherwise>
</c:choose>

<script>
function setFilter(key, val) {
  var url = new URL(location.href);
  url.searchParams.set(key, val);
  url.searchParams.set('page', '1');
  location.href = url.toString();
}
</script>
<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
