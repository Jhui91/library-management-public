<%-- /WEB-INF/views/book/searchResults.jsp — 검색결과 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="검색결과" scope="request"/>
<c:set var="pageCss"   value="book.css"  scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="q"   value="${fn:escapeXml(param.q)}"/>

<%-- ── 검색바 (결과 상단 재검색) ── --%>
<div class="search-bar-row" style="margin:-1.5rem calc(var(--container-px)*-1) 1.5rem;padding:1rem var(--container-px)">
  <form action="${ctx}/search-results" method="get" class="search-bar-inner">
    <select name="field" class="form-select search-field-select">
      <option value="all"       ${param.field eq 'all'       ? 'selected':''}> 전체    </option>
      <option value="title"     ${param.field eq 'title'     ? 'selected':''}> 제목    </option>
      <option value="author"    ${param.field eq 'author'    ? 'selected':''}> 저자    </option>
      <option value="publisher" ${param.field eq 'publisher' ? 'selected':''}> 발행처  </option>
      <option value="isbn"      ${param.field eq 'isbn'      ? 'selected':''}> ISBN   </option>
    </select>
    <div class="search-bar-flex">
      <input type="text" name="q" class="search-bar-input"
             placeholder="검색어를 입력하세요" value="${q}" autocomplete="off">
      <button type="submit" class="search-bar-submit">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
      </button>
    </div>
  </form>
</div>

<%-- ── 메인 레이아웃: 필터 + 결과 ── --%>
<div class="results-layout">

  <%-- 필터 사이드바 --%>
  <aside class="filter-sidebar">
    <div class="filter-header">
      <span>필터</span>
      <button class="filter-reset" onclick="location.href='${ctx}/search-results?q=${q}&field=all'">초기화</button>
    </div>

    <%-- 자료유형 --%>
    <div class="filter-section">
      <button class="filter-section-trigger" onclick="toggleFilter('type')">
        자료유형
        <svg id="icon-type" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="6 9 12 15 18 9"/></svg>
      </button>
      <div class="filter-section-body" id="body-type">
        <c:set var="types" value="단행본,연속간행물,전자자료,멀티미디어,기타"/>
        <c:forTokens var="t" items="${types}" delims=",">
          <label class="filter-check-item">
            <input type="checkbox" name="type" value="${t}" accent-color="var(--primary)">
            <span class="filter-check-label">${t}</span>
          </label>
        </c:forTokens>
      </div>
    </div>

    <%-- 발행년도 --%>
    <div class="filter-section">
      <button class="filter-section-trigger" onclick="toggleFilter('year')">
        발행년도
        <svg id="icon-year" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg>
      </button>
      <div class="filter-section-body" id="body-year" style="display:none">
        <div class="filter-year-row">
          <input type="number" class="filter-year-input" placeholder="시작" min="1900" max="2099" name="yearFrom">
          <span style="color:var(--muted-fg);font-size:.875rem">~</span>
          <input type="number" class="filter-year-input" placeholder="종료" min="1900" max="2099" name="yearTo">
        </div>
      </div>
    </div>

    <%-- 언어 --%>
    <div class="filter-section">
      <button class="filter-section-trigger" onclick="toggleFilter('lang')">
        언어
        <svg id="icon-lang" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg>
      </button>
      <div class="filter-section-body" id="body-lang" style="display:none">
        <c:set var="langs" value="한국어,영어,일본어,중국어,기타"/>
        <c:forTokens var="l" items="${langs}" delims=",">
          <label class="filter-check-item">
            <input type="checkbox" name="lang" value="${l}" accent-color="var(--primary)">
            <span class="filter-check-label">${l}</span>
          </label>
        </c:forTokens>
      </div>
    </div>

    <%-- 소장처 --%>
    <div class="filter-section">
      <button class="filter-section-trigger" onclick="toggleFilter('loc')">
        소장처
        <svg id="icon-loc" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg>
      </button>
      <div class="filter-section-body" id="body-loc" style="display:none">
        <c:set var="locs" value="본관1층,본관2층,본관3층,디지털열람실,서고"/>
        <c:forTokens var="lc" items="${locs}" delims=",">
          <label class="filter-check-item">
            <input type="checkbox" name="location" value="${lc}" accent-color="var(--primary)">
            <span class="filter-check-label">${lc}</span>
          </label>
        </c:forTokens>
      </div>
    </div>
  </aside>

  <%-- 결과 목록 --%>
  <div>
    <%-- 결과 헤더 --%>
    <div class="results-header">
      <div class="results-count">
        <c:choose>
          <c:when test="${not empty q}">
            '<strong>${q}</strong>' 검색결과
            <c:if test="${not empty totalCount}"> — 총 <strong>${totalCount}</strong>건</c:if>
          </c:when>
          <c:otherwise>전체 도서</c:otherwise>
        </c:choose>
      </div>
      <div class="results-sort-row">
        <select class="form-select results-sort-select" name="sort" id="sortSelect">
          <option value="relevance" ${param.sort eq 'relevance' or empty param.sort ? 'selected':''}>관련도순</option>
          <option value="newest"    ${param.sort eq 'newest'   ? 'selected':''}>최신순</option>
          <option value="title"     ${param.sort eq 'title'    ? 'selected':''}>제목순</option>
          <option value="author"    ${param.sort eq 'author'   ? 'selected':''}>저자순</option>
        </select>
        <select class="form-select" style="width:5rem" name="size" id="sizeSelect">
          <option value="10"  ${param.size eq '10'  or empty param.size ? 'selected':''}>10건</option>
          <option value="20"  ${param.size eq '20'  ? 'selected':''}>20건</option>
          <option value="50"  ${param.size eq '50'  ? 'selected':''}>50건</option>
        </select>
      </div>
    </div>

    <%-- 결과 카드 목록 --%>
    <c:choose>
      <c:when test="${not empty bookList}">
        <c:forEach var="book" items="${bookList}">
     <a href="${ctx}/book/${book.bookId}/view" class="result-card">
            <div class="result-cover">
              <c:choose>
                <c:when test="${not empty book.image}">
                  <img src="${fn:escapeXml(book.image)}" alt="${fn:escapeXml(book.title)}" loading="lazy">
                </c:when>
                <c:otherwise>
                  <div class="img-ph img-ph-cover img-ph-md" aria-hidden="true">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                  </div>
                </c:otherwise>
              </c:choose>
            </div>
            <div class="result-info">
              <p class="result-title">${fn:escapeXml(book.title)}</p>
              <p class="result-author">${fn:escapeXml(book.author)}</p>
              <div class="result-meta">
                <c:if test="${not empty book.publisher}"><span>${fn:escapeXml(book.publisher)}</span></c:if>
                <c:if test="${not empty book.pubdate}"><span>${book.pubdate}</span></c:if>
                <c:if test="${not empty book.isbn}"><span>ISBN ${fn:escapeXml(book.isbn)}</span></c:if>
              </div>
              <div>
                <c:choose>
                  <c:when test="${book.status eq 'AVAILABLE'}"><span class="badge badge-available">대출 가능</span></c:when>
                  <c:when test="${book.status eq 'BORROWED'}"> <span class="badge badge-borrowed" >대출 중</span></c:when>
                  <c:when test="${book.status eq 'RESERVED'}"> <span class="badge badge-reserved" >예약 중</span></c:when>
                  <c:otherwise>                                <span class="badge badge-secondary">${book.status}</span></c:otherwise>
                </c:choose>
                <c:if test="${not empty book.callNumber}">
                  <span class="badge badge-outline" style="margin-left:.375rem">${fn:escapeXml(book.callNumber)}</span>
                </c:if>
              </div>
            </div>
          </a>
        </c:forEach>
        <%-- 페이지네이션 --%>
        <c:if test="${totalPages > 1}">
          <nav class="pagination" aria-label="페이지 이동">
            <c:if test="${currentPage > 1}">
              <a href="?q=${q}&field=${param.field}&sort=${param.sort}&page=${currentPage-1}" class="page-btn">‹</a>
            </c:if>
            <c:forEach begin="1" end="${totalPages}" var="p">
              <a href="?q=${q}&field=${param.field}&sort=${param.sort}&page=${p}"
                 class="page-btn ${p eq currentPage ? 'active':''}">${p}</a>
            </c:forEach>
            <c:if test="${currentPage < totalPages}">
              <a href="?q=${q}&field=${param.field}&sort=${param.sort}&page=${currentPage+1}" class="page-btn">›</a>
            </c:if>
          </nav>
        </c:if>
      </c:when>
      <c:otherwise>
        <div class="empty-state">
          <div class="empty-icon">
            <svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
          </div>
          <p class="empty-title">검색 결과가 없습니다</p>
          <p class="empty-desc">'<strong>${q}</strong>'에 대한 결과를 찾을 수 없습니다.<br>검색어를 다시 확인해 주세요.</p>
          <a href="${ctx}/search" class="btn btn-primary">검색으로 돌아가기</a>
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
$('#sortSelect, #sizeSelect').on('change', function () {
  var url = new URL(location.href);
  url.searchParams.set($(this).attr('name'), $(this).val());
  location.href = url.toString();
});

function toggleFilter(key) {
  var $body = $('#body-' + key);
  var $icon = $('#icon-' + key);
  var isOpen = $body.is(':visible');
  $body.slideToggle(180);
  $icon.css('transform', isOpen ? '' : 'rotate(180deg)');
}
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>

<script>
const params = new URLSearchParams(location.search);
const q = params.get("q");
const field = params.get("field") || "all";

const ctx = "${pageContext.request.contextPath}";

fetch(`${ctx}/api/search/results?q=${q}&field=${field}`)
    .then(res => res.json())
    .then(data => {
        console.log(data);
    });
</script>