<%-- /WEB-INF/views/event/list.jsp — 행사 목록 (공지사항 리스트 스타일) --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="행사안내" scope="request"/>
<c:set var="pageCss"   value="news.css"  scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<nav class="breadcrumb">
  <a href="${ctx}/">홈</a><span class="breadcrumb-sep">/</span>
  <span class="breadcrumb-current">행사안내</span>
</nav>
<h1 class="page-hero-title">문화·행사</h1>

<%-- 탭: 전체 / 진행 예정 / 종료 --%>
<div class="tabs-box" style="max-width:30rem;margin:1.25rem 0" role="tablist">
  <button class="tab-box-btn ${empty param.status or param.status eq 'all' ? 'active':''}"
          onclick="setFilter('status','all')">전체</button>
  <button class="tab-box-btn ${param.status eq 'ongoing' ? 'active':''}"
          onclick="setFilter('status','ongoing')">진행중</button>
  <button class="tab-box-btn ${param.status eq 'upcoming' ? 'active':''}"
          onclick="setFilter('status','upcoming')">진행 예정</button>
  <button class="tab-box-btn ${param.status eq 'past' ? 'active':''}"
          onclick="setFilter('status','past')">종료</button>
</div>

<%-- 건수 + 페이지당 수 --%>
<div class="notice-controls">
  <div class="notice-total">
    전체 <strong>${not empty totalCount ? totalCount : 0}</strong>건
  </div>
  <div class="notice-control-right">
    <select class="form-select" style="width:6.5rem"
            onchange="changeParam('size', this.value)">
      <option value="10" ${param.size eq '10' or empty param.size ? 'selected':''}>10개씩</option>
      <option value="20" ${param.size eq '20' ? 'selected':''}>20개씩</option>
      <option value="50" ${param.size eq '50' ? 'selected':''}>50개씩</option>
    </select>
  </div>
</div>

<%-- 검색 --%>
<form action="${ctx}/events-list" method="get" class="notice-search-row">
  <input type="hidden" name="status" value="${not empty param.status ? param.status : 'all'}">
  <input type="hidden" name="size"   value="${not empty param.size   ? param.size   : '10'}">
  <div class="notice-search-input-wrap">
    <input type="text" name="q" class="form-input notice-search-input"
           placeholder="행사명을 검색하세요." value="${fn:escapeXml(param.q)}">
    <button type="submit" class="notice-search-btn">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <circle cx="11" cy="11" r="8"/>
        <line x1="21" y1="21" x2="16.65" y2="16.65"/>
      </svg>
      검색
    </button>
  </div>
</form>

<%-- 행사 리스트 (공지사항 스타일) --%>
<div class="notice-list-card">
  <c:choose>
    <c:when test="${not empty eventList}">
      <c:forEach var="ev" items="${eventList}">
        <a href="${ctx}/events/${ev.eventId}" class="notice-row">

          <%-- D-Day 배지 (공지사항의 category 위치) --%>
          <div class="notice-row-category">
            <c:choose>
              <c:when test="${ev.dday lt 0}"> <span class="badge badge-secondary">종료</span></c:when>
              <c:when test="${ev.dday eq 0}">  <span class="badge badge-success" >진행중</span></c:when>
              <c:otherwise>                    <span class="badge badge-primary"  >D-${ev.dday}</span></c:otherwise>
            </c:choose>
          </div>

          <%-- 제목 + 썸네일 --%>
          <div class="notice-row-title-wrap">
            <c:if test="${not empty ev.posterImage}">
              <img src="${ctx}/upload/${fn:escapeXml(ev.posterImage)}"
                   alt="" loading="lazy"
                   style="width:2.75rem;height:2.75rem;border-radius:var(--radius-sm);
                          object-fit:cover;flex-shrink:0">
            </c:if>
            <span class="notice-row-title">${fn:escapeXml(ev.title)}</span>
          </div>

          <%-- 기간 · 장소 · 조회수 (공지사항의 meta 위치) --%>
          <div class="notice-row-meta">
            <span>
              <svg style="width:.8125rem;height:.8125rem;vertical-align:-.125em;margin-right:.2rem"
                   viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <rect x="3" y="4" width="18" height="18" rx="2"/>
                <line x1="16" y1="2" x2="16" y2="6"/>
                <line x1="8"  y1="2" x2="8"  y2="6"/>
                <line x1="3"  y1="10" x2="21" y2="10"/>
              </svg>
              ${ev.startAt}<c:if test="${ev.startAt ne ev.endAt}"> ~ ${ev.endAt}</c:if>
            </span>
            <c:if test="${not empty ev.location}">
              <span><svg style="width:.8125rem;height:.8125rem;vertical-align:-.125em;margin-right:.2rem" viewBox="0 0 24 24"fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 10c0 7-9 13-9 13S3 17 3 10a9 9 0 1 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>
                ${fn:escapeXml(ev.location)}
              </span>
            </c:if>
            <span>조회 ${ev.viewCount}</span>
          </div>

          <svg class="notice-row-chevron" viewBox="0 0 24 24" fill="none"
               stroke="currentColor" stroke-width="2">
            <polyline points="9 18 15 12 9 6"/>
          </svg>

        </a>
      </c:forEach>
    </c:when>
    <c:otherwise>
      <div class="empty-state">
        <p class="empty-desc">등록된 행사가 없습니다.</p>
      </div>
    </c:otherwise>
  </c:choose>
</div>

<%-- 페이지네이션 (공지사항과 동일한 구조) --%>
<c:if test="${totalPages > 1}">
  <nav class="pagination">
    <a href="?status=${param.status}&q=${fn:escapeXml(param.q)}&size=${param.size}&page=1"
       class="page-btn">«</a>
    <c:if test="${currentPage > 1}">
      <a href="?status=${param.status}&q=${fn:escapeXml(param.q)}&size=${param.size}&page=${currentPage-1}"
         class="page-btn">‹</a>
    </c:if>
    <c:forEach begin="${startPage}" end="${endPage}" var="p">
      <a href="?status=${param.status}&q=${fn:escapeXml(param.q)}&size=${param.size}&page=${p}"
         class="page-btn ${p eq currentPage ? 'active':''}">${p}</a>
    </c:forEach>
    <c:if test="${currentPage < totalPages}">
      <a href="?status=${param.status}&q=${fn:escapeXml(param.q)}&size=${param.size}&page=${currentPage+1}"
         class="page-btn">›</a>
    </c:if>
    <a href="?status=${param.status}&q=${fn:escapeXml(param.q)}&size=${param.size}&page=${totalPages}"
       class="page-btn">»</a>
  </nav>
</c:if>

<script>
function setFilter(key, val) {
  var url = new URL(location.href);
  url.searchParams.set(key, val);
  url.searchParams.set('page', '1');
  location.href = url.toString();
}
function changeParam(key, val) {
  var url = new URL(location.href);
  url.searchParams.set(key, val);
  url.searchParams.set('page', '1');
  location.href = url.toString();
}
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>