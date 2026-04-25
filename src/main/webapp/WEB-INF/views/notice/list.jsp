<%-- /WEB-INF/views/notice/list.jsp — 공지사항 목록 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="공지사항" scope="request"/>
<c:set var="pageCss"   value="news.css"  scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<%-- 빵 부스러기 --%>
<nav class="breadcrumb">
  <a href="${ctx}/">홈</a><span class="breadcrumb-sep">/</span>
  <span class="breadcrumb-current">공지공고</span>
</nav>

<h1 class="page-hero-title">공지공고</h1>

<%-- 전체·공지사항·공고공모 탭 --%>
<div class="tabs-box" style="max-width:22rem;margin:1.25rem 0" role="tablist">
  <button class="tab-box-btn ${empty param.category or param.category eq 'all'    ? 'active':''}"
          onclick="setCategory('all')">전체</button>
  <button class="tab-box-btn ${param.category eq 'notice' ? 'active':''}"
          onclick="setCategory('notice')">공지사항</button>
  <button class="tab-box-btn ${param.category eq 'announcement' ? 'active':''}"
          onclick="setCategory('announcement')">공고공모</button>
</div>

<%-- 컨트롤 바 --%>
<div class="notice-controls">
  <div class="notice-total">전체 <strong>${not empty totalCount ? totalCount : 0}</strong>건</div>
  <div class="notice-control-right">
    <select class="form-select" style="width:6.5rem" id="sizeSelect"
            onchange="changeParam('size', this.value)">
      <option value="10"  ${param.size eq '10'  or empty param.size ? 'selected':''}>10개씩</option>
      <option value="20"  ${param.size eq '20'  ? 'selected':''}>20개씩</option>
      <option value="50"  ${param.size eq '50'  ? 'selected':''}>50개씩</option>
    </select>
    <select class="form-select" style="width:6.5rem"
            onchange="changeParam('sort', this.value)">
      <option value="latest" ${param.sort eq 'latest' or empty param.sort ? 'selected':''}>최신순</option>
      <option value="views"  ${param.sort eq 'views'  ? 'selected':''}>조회순</option>
    </select>
  </div>
</div>

<%-- 검색바 --%>
<form action="${ctx}/notices" method="get" class="notice-search-row">
  <input type="hidden" name="category" value="${not empty param.category ? param.category : 'all'}">
  <input type="hidden" name="sort"     value="${not empty param.sort     ? param.sort     : 'latest'}">
  <input type="hidden" name="size"     value="${not empty param.size     ? param.size     : '10'}">
  <select name="field" class="form-select notice-search-field">
    <option value="all"   ${param.field eq 'all'   or empty param.field ? 'selected':''}>전체</option>
    <option value="title" ${param.field eq 'title' ? 'selected':''}>제목</option>
  </select>
  <div class="notice-search-input-wrap">
    <input type="text" name="q" class="form-input notice-search-input"
           placeholder="검색어를 입력하세요." value="${fn:escapeXml(param.q)}">
    <button type="submit" class="notice-search-btn">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
      검색
    </button>
  </div>
</form>

<%-- 목록 --%>
<div class="notice-list-card">
  <c:choose>
    <c:when test="${not empty noticeList}">
      <c:forEach var="n" items="${noticeList}">
        <a href="${ctx}/notices/${n.noticeId}" class="notice-row">
          <div class="notice-row-category">
            <%-- events.category --%>
            <c:choose>
              <c:when test="${n.category eq 'notice'}">      <span class="badge badge-outline">공지사항</span></c:when>
              <c:when test="${n.category eq 'announcement'}"><span class="badge badge-outline">공고공모</span></c:when>
              <c:otherwise><span class="badge badge-outline">${fn:escapeXml(n.category)}</span></c:otherwise>
            </c:choose>
          </div>
          <div class="notice-row-title-wrap">
            <c:if test="${n.isFeatured == 1}">
              <svg viewBox="0 0 16 16" width="14" height="14" fill="currentColor"
                   style="color:#3b5bdb;flex-shrink:0;vertical-align:text-bottom;margin-right:.1rem"
                   title="상단 고정">
                <path d="M4.146.146A.5.5 0 0 1 4.5 0h7a.5.5 0 0 1 .5.5c0 .68-.342 1.174-.646 1.479-.126.125-.25.224-.354.298v4.431l.078.048c.203.127.476.314.751.555C12.36 7.775 13 8.527 13 9.5a.5.5 0 0 1-.5.5h-4v4.5c0 .276-.224 1.5-.5 1.5s-.5-1.224-.5-1.5V10h-4a.5.5 0 0 1-.5-.5c0-.973.64-1.725 1.17-2.189A5.921 5.921 0 0 1 5 6.708V2.277a2.77 2.77 0 0 1-.354-.298C4.342 1.674 4 1.179 4 .5a.5.5 0 0 1 .146-.354z"/>
              </svg>
              <span class="badge badge-primary" style="flex-shrink:0">공지</span>
            </c:if>
            <span class="notice-row-title">${fn:escapeXml(n.title)}</span>
          </div>
          <div class="notice-row-meta">
            <%-- createdAt: events.created_at --%>
            <span>${fn:substring(n.createdAt, 0, 10)}</span>
            <%-- viewCount: events.view_count --%>
            <span>조회 : ${n.viewCount}</span>
          </div>
          <svg class="notice-row-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg>
        </a>
      </c:forEach>
    </c:when>
    <c:otherwise>
      <div class="empty-state"><p class="empty-desc">게시물이 없습니다.</p></div>
    </c:otherwise>
  </c:choose>
</div>

<%-- 페이지네이션 --%>
<c:if test="${totalPages > 1}">
  <nav class="pagination">
    <a href="?category=${param.category}&q=${fn:escapeXml(param.q)}&page=1" class="page-btn">«</a>
    <c:if test="${currentPage > 1}">
      <a href="?category=${param.category}&q=${fn:escapeXml(param.q)}&page=${currentPage-1}" class="page-btn">‹</a>
    </c:if>
    <c:forEach begin="${startPage}" end="${endPage}" var="p">
      <a href="?category=${param.category}&q=${fn:escapeXml(param.q)}&page=${p}"
         class="page-btn ${p eq currentPage ? 'active':''}">${p}</a>
    </c:forEach>
    <c:if test="${currentPage < totalPages}">
      <a href="?category=${param.category}&q=${fn:escapeXml(param.q)}&page=${currentPage+1}" class="page-btn">›</a>
    </c:if>
    <a href="?category=${param.category}&q=${fn:escapeXml(param.q)}&page=${totalPages}" class="page-btn">»</a>
  </nav>
</c:if>

<script>
function setCategory(cat) {
  var url = new URL(location.href);
  url.searchParams.set('category', cat);
  url.searchParams.set('page', '1');
  location.href = url;
}
function changeParam(key, val) {
  var url = new URL(location.href);
  url.searchParams.set(key, val);
  url.searchParams.set('page', '1');
  location.href = url;
}
</script>
<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
