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
  <form id="mainSearchForm" action="${ctx}/search-results" method="get" class="search-bar-inner">
    <select name="field" class="form-select search-field-select">
      <option value="all"       ${param.field eq 'all'       or empty param.field ? 'selected':''}>전체</option>
      <option value="title"     ${param.field eq 'title'     ? 'selected':''}>제목</option>
      <option value="author"    ${param.field eq 'author'    ? 'selected':''}>저자</option>
      <option value="publisher" ${param.field eq 'publisher' ? 'selected':''}>발행처</option>
      <option value="isbn"      ${param.field eq 'isbn'      ? 'selected':''}>ISBN</option>
      <option value="cheonggu"  ${param.field eq 'cheonggu'  ? 'selected':''}>청구기호</option>
    </select>
    <div class="search-bar-flex">
      <input type="text" name="q" class="search-bar-input"
             placeholder="검색어를 입력하세요" value="${q}" autocomplete="off">
      <button type="submit" class="search-bar-submit">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
      </button>
    </div>
    <input type="hidden" name="sort" value="${fn:escapeXml(param.sort)}">
    <input type="hidden" name="size" value="${fn:escapeXml(empty param.size ? '10' : param.size)}">
    <input type="hidden" name="page" value="1">
  </form>
</div>

<%-- ── 메인 레이아웃: 필터 + 결과 ── --%>
<div class="results-layout">

  <%-- 필터 사이드바 --%>
  <aside class="filter-sidebar">
    <div class="filter-header">
      <span>필터</span>
      <a href="${ctx}/search-results?q=${q}&field=${fn:escapeXml(param.field)}&sort=${fn:escapeXml(param.sort)}&size=${fn:escapeXml(empty param.size ? '10' : param.size)}&page=1"
         class="filter-reset">초기화</a>
    </div>

    <%-- 자료유형 --%>
    <div class="filter-section">
      <button class="filter-section-trigger" onclick="toggleFilter('type')">
        자료유형
        <svg id="icon-type" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="6 9 12 15 18 9"/></svg>
      </button>
      <div class="filter-section-body" id="body-type">
        <c:set var="selTypes" value=",${fn:join(paramValues['type'], ',')}," />
        <label class="filter-check-item"><input type="checkbox" class="filter-cb" data-name="type" value="book"     ${fn:contains(selTypes, ',book,')     ? 'checked':''}><span class="filter-check-label">단행본</span></label>
        <label class="filter-check-item"><input type="checkbox" class="filter-cb" data-name="type" value="ebook"    ${fn:contains(selTypes, ',ebook,')    ? 'checked':''}><span class="filter-check-label">전자책</span></label>
        <label class="filter-check-item"><input type="checkbox" class="filter-cb" data-name="type" value="magazine" ${fn:contains(selTypes, ',magazine,') ? 'checked':''}><span class="filter-check-label">잡지</span></label>
        <label class="filter-check-item"><input type="checkbox" class="filter-cb" data-name="type" value="av"       ${fn:contains(selTypes, ',av,')       ? 'checked':''}><span class="filter-check-label">AV자료</span></label>
        <label class="filter-check-item"><input type="checkbox" class="filter-cb" data-name="type" value="etc"      ${fn:contains(selTypes, ',etc,')      ? 'checked':''}><span class="filter-check-label">기타</span></label>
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
          <input type="number" id="yearFrom" class="filter-year-input" placeholder="시작" min="1900" max="2099"
                 value="${fn:escapeXml(param.yearFrom)}">
          <span style="color:var(--muted-fg);font-size:.875rem">~</span>
          <input type="number" id="yearTo"   class="filter-year-input" placeholder="종료" min="1900" max="2099"
                 value="${fn:escapeXml(param.yearTo)}">
        </div>
        <button class="btn btn-secondary btn-sm" style="margin-top:.5rem;width:100%" onclick="applyYearFilter()">적용</button>
      </div>
    </div>

    <%-- 카테고리 --%>
    <div class="filter-section">
      <button class="filter-section-trigger" onclick="toggleFilter('cat')">
        주제분류
        <svg id="icon-cat" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg>
      </button>
      <div class="filter-section-body" id="body-cat" style="display:none">
        <c:set var="cats" value="소설,에세이,자기계발,경제,역사,과학,철학,컴퓨터,시,예술,아동"/>
        <c:set var="selCats" value=",${fn:join(paramValues['category'], ',')}," />
        <c:forTokens var="ct" items="${cats}" delims=",">
          <label class="filter-check-item">
            <input type="checkbox" class="filter-cb" data-name="category" value="${ct}"
              <c:set var="catToken" value=",${ct}," />
                   ${fn:contains(selCats, catToken) ? 'checked' : ''}>
            <span class="filter-check-label">${ct}</span>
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
            '<strong>${q}</strong>' 검색결과 — 총 <strong>${totalCount}</strong>건
          </c:when>
          <c:otherwise>전체 도서 — 총 <strong>${totalCount}</strong>건</c:otherwise>
        </c:choose>
      </div>
      <div class="results-sort-row">
        <select class="form-select results-sort-select" id="sortSelect">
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
                  <c:when test="${book.status eq 'available'}"><span class="badge badge-available">대출 가능</span></c:when>
                  <c:when test="${book.status eq 'borrowed'}"> <span class="badge badge-borrowed" >대출 중</span></c:when>
                  <c:when test="${book.status eq 'reserved'}"> <span class="badge badge-reserved" >예약 중</span></c:when>
                  <c:otherwise><span class="badge badge-secondary">${fn:escapeXml(book.status)}</span></c:otherwise>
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
              <a href="?q=${q}&field=${fn:escapeXml(param.field)}&sort=${fn:escapeXml(param.sort)}&size=${fn:escapeXml(empty param.size ? '10' : param.size)}&page=${currentPage - 1}"
                 class="page-btn">‹</a>
            </c:if>
            <c:set var="startPage" value="${currentPage - 2 > 1 ? currentPage - 2 : 1}"/>
            <c:set var="endPage"   value="${startPage + 4 < totalPages ? startPage + 4 : totalPages}"/>
            <c:forEach begin="${startPage}" end="${endPage}" var="p">
              <a href="?q=${q}&field=${fn:escapeXml(param.field)}&sort=${fn:escapeXml(param.sort)}&size=${fn:escapeXml(empty param.size ? '10' : param.size)}&page=${p}"
                 class="page-btn ${p eq currentPage ? 'active':''}">${p}</a>
            </c:forEach>
            <c:if test="${currentPage < totalPages}">
              <a href="?q=${q}&field=${fn:escapeXml(param.field)}&sort=${fn:escapeXml(param.sort)}&size=${fn:escapeXml(empty param.size ? '10' : param.size)}&page=${currentPage + 1}"
                 class="page-btn">›</a>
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
          <c:if test="${not empty q}">
            <p class="empty-desc">'<strong>${q}</strong>'에 대한 결과를 찾을 수 없습니다.</p>
          </c:if>
          <a href="${ctx}/search" class="btn btn-primary">검색으로 돌아가기</a>
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
var CTX = '${ctx}';

function goFilter() {
  var url = new URL(location.href);
  url.searchParams.set('q', '${q}');
  url.searchParams.set('field', '${fn:escapeXml(param.field)}' || 'all');
  url.searchParams.set('sort', url.searchParams.get('sort') || 'relevance');
  url.searchParams.set('size', url.searchParams.get('size') || '10');
  url.searchParams.set('page', '1');

  // 자료유형 — 다중 선택
  url.searchParams.delete('type');
  $('.filter-cb[data-name="type"]:checked').each(function () {
    url.searchParams.append('type', $(this).val());
  });

  // 카테고리 — 다중 선택
  url.searchParams.delete('category');
  $('.filter-cb[data-name="category"]:checked').each(function () {
    url.searchParams.append('category', $(this).val());
  });

  location.href = url.toString();
}

function applyYearFilter() {
  var url = new URL(location.href);
  url.searchParams.set('yearFrom', $('#yearFrom').val());
  url.searchParams.set('yearTo',   $('#yearTo').val());
  url.searchParams.set('page', '1');
  location.href = url.toString();
}

// 체크박스 변경 시 즉시 적용 (다중 선택)
$(document).on('change', '.filter-cb', function () {
  goFilter();
});

// 정렬/건수 변경
$('#sortSelect').on('change', function () {
  var url = new URL(location.href);
  url.searchParams.set('sort', $(this).val());
  url.searchParams.set('page', '1');
  location.href = url.toString();
});
$('#sizeSelect').on('change', function () {
  var url = new URL(location.href);
  url.searchParams.set('size', $(this).val());
  url.searchParams.set('page', '1');
  location.href = url.toString();
});

function toggleFilter(key) {
  var $body = $('#body-' + key);
  $body.slideToggle(180);
  $('#icon-' + key).css('transform', $body.is(':visible') ? 'rotate(180deg)' : '');
}

// 활성 필터가 있는 섹션 자동 펼침
$(function () {
  if ($('.filter-cb[data-name="type"]:checked').length > 0) {
    $('#body-type').show();
    $('#icon-type').css('transform', 'rotate(180deg)');
  }
  if ($('#yearFrom').val() || $('#yearTo').val()) {
    $('#body-year').show();
    $('#icon-year').css('transform', 'rotate(180deg)');
  }
  if ($('.filter-cb[data-name="category"]:checked').length > 0) {
    $('#body-cat').show();
    $('#icon-cat').css('transform', 'rotate(180deg)');
  }
});
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>