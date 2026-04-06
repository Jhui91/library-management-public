<%-- /WEB-INF/views/event/calendar.jsp — 행사 달력 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="문화·행사" scope="request"/>
<c:set var="pageCss"   value="news.css"  scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<nav class="breadcrumb">
  <a href="${ctx}/">홈</a><span class="breadcrumb-sep">/</span>
  <span class="breadcrumb-current">문화·행사</span>
</nav>
<div style="display:flex;align-items:baseline;justify-content:space-between;margin-bottom:1.5rem;flex-wrap:wrap;gap:.75rem">
  <h1 class="page-hero-title" style="margin:0">문화·행사</h1>
  <a href="${ctx}/events-list" class="btn btn-ghost btn-sm" style="color:var(--muted-fg)">행사 전체보기 ›</a>
</div>

<%-- 카테고리·상태 필터 --%>
<div class="calendar-filters">
  <button class="cal-filter-btn ${empty param.cat ? 'active':''}" onclick="setF('cat','')">전체</button>
  <c:forEach var="cat" items="${categoryList}">
    <button class="cal-filter-btn ${param.cat eq cat ? 'active':''}"
            onclick="setF('cat','${fn:escapeXml(cat)}')">${fn:escapeXml(cat)}</button>
  </c:forEach>
</div>
<div class="calendar-filters" style="margin-bottom:2rem">
  <button class="cal-filter-btn ${empty param.status ? 'active':''}" onclick="setF('status','')">전체</button>
  <button class="cal-filter-btn ${param.status eq 'upcoming' ? 'active':''}" onclick="setF('status','upcoming')">진행 예정</button>
  <button class="cal-filter-btn ${param.status eq 'past' ? 'active':''}" onclick="setF('status','past')">종료된 행사</button>
</div>

<%-- 다가오는 행사 (상단 3개) --%>
<c:if test="${not empty upcomingEvents}">
  <div style="margin-bottom:2rem">
    <h2 style="font-size:1.25rem;font-weight:var(--fw-bold);margin-bottom:1rem">다가오는 행사</h2>
    <div class="upcoming-grid">
      <c:forEach var="ev" items="${upcomingEvents}" begin="0" end="2">
        <a href="${ctx}/events/${ev.eventId}" class="event-card">
          <div class="event-card-thumb">
            <c:choose>
              <c:when test="${not empty ev.posterImage}"><img src="${fn:escapeXml(ev.posterImage)}" alt="${fn:escapeXml(ev.title)}" loading="lazy"></c:when>
              <c:otherwise>
                <div class="img-ph img-ph-hero img-ph-xl" aria-hidden="true">
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                </div>
              </c:otherwise>
            </c:choose>
            <div class="event-card-status">
              <c:choose>
                <c:when test="${ev.dday eq 0}"><span class="badge badge-danger">오늘</span></c:when>
                <c:when test="${ev.dday gt 0}"><span class="badge badge-primary">D-${ev.dday}</span></c:when>
                <c:otherwise><span class="badge badge-secondary">예정</span></c:otherwise>
              </c:choose>
            </div>
          </div>
          <div class="event-card-body">
            <div class="event-card-category">${fn:escapeXml(ev.category)}</div>
            <p class="event-card-title">${fn:escapeXml(ev.title)}</p>
            <div class="event-card-meta">
              <div class="event-card-meta-row">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                <span>${ev.startAt}</span>
              </div>
            </div>
          </div>
        </a>
      </c:forEach>
    </div>
  </div>
</c:if>

<%-- 전체 행사 목록 --%>
<h2 style="font-size:1.25rem;font-weight:var(--fw-bold);margin-bottom:1rem">전체 행사</h2>
<c:choose>
  <c:when test="${not empty eventList}">
    <div class="event-grid">
      <c:forEach var="ev" items="${eventList}">
        <a href="${ctx}/events/${ev.eventId}" class="event-card">
          <div class="event-card-thumb">
            <c:choose>
              <c:when test="${not empty ev.posterImage}"><img src="${fn:escapeXml(ev.posterImage)}" alt="" loading="lazy"></c:when>
              <c:otherwise><div class="img-ph img-ph-hero img-ph-xl" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg></div></c:otherwise>
            </c:choose>
          </div>
          <div class="event-card-body">
            <div class="event-card-category">${fn:escapeXml(ev.category)}</div>
            <p class="event-card-title">${fn:escapeXml(ev.title)}</p>
            <div class="event-card-meta">
              <div class="event-card-meta-row">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                <span>${ev.startAt}</span>
              </div>
            </div>
          </div>
        </a>
      </c:forEach>
    </div>
  </c:when>
  <c:otherwise>
    <div class="empty-state"><p class="empty-desc">행사가 없습니다.</p></div>
  </c:otherwise>
</c:choose>

<script>
function setF(k,v){ var u=new URL(location.href); u.searchParams.set(k,v); location.href=u; }
</script>
<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
