<%-- /WEB-INF/views/book/search.jsp — 자료검색 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="자료검색" scope="request"/>
<c:set var="pageCss"   value="book.css"  scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<%-- 검색 히어로 --%>
<div class="search-hero" style="margin:-1.5rem calc(var(--container-px)*-1) 0;padding:3rem var(--container-px)">
  <h1>검색어를 입력해 주세요</h1>
 <form action="${ctx}/search-results" method="get" class="search-input-wrap">
    <input type="text" name="q" class="search-input-xl"
           placeholder="검색어를 입력해 주세요"
           value="${fn:escapeXml(param.q)}" autofocus autocomplete="off">
    <input type="hidden" name="field" value="all">
    <button type="submit" class="search-submit-btn">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
      검색
    </button>
  </form>

  <%-- 상세검색 옵션 --%>
  <div style="margin-top:1rem;display:flex;justify-content:center;gap:.75rem;flex-wrap:wrap">
    <a href="${ctx}/search-results?field=title&q="   style="font-size:.875rem;color:var(--muted-fg)">제목</a>
    <span style="color:var(--border)">|</span>
    <a href="${ctx}/search-results?field=author&q="  style="font-size:.875rem;color:var(--muted-fg)">저자</a>
    <span style="color:var(--border)">|</span>
    <a href="${ctx}/search-results?field=publisher&q=" style="font-size:.875rem;color:var(--muted-fg)">발행처</a>
    <span style="color:var(--border)">|</span>
    <a href="${ctx}/api/search-results?field=isbn&q="    style="font-size:.875rem;color:var(--muted-fg)">ISBN</a>
    <span style="color:var(--border)">|</span>
    <a href="${ctx}/search-results?field=cheonggu&q="   style="font-size:.875rem;color:var(--muted-fg)">청구기호</a>
  </div>
</div>

<%-- 인기검색어 --%>
<div class="popular-section">
  <div class="popular-title">
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="23 6 13.5 15.5 8.5 10.5 1 18"/><polyline points="17 6 23 6 23 12"/></svg>
    인기검색어
  </div>
  <div class="popular-list">
    <c:choose>
      <c:when test="${not empty popularKeywords}">
        <c:forEach var="kw" items="${popularKeywords}" varStatus="st">
          <button type="button" class="popular-item"
                  onclick="location.href='${ctx}/search-results?q='+encodeURIComponent('${fn:escapeXml(kw)}')+'&field=all'">
            <span class="popular-rank">${st.index + 1}</span>
            <span class="popular-keyword">${fn:escapeXml(kw)}</span>
          </button>
        </c:forEach>
      </c:when>
      <c:otherwise>
        <c:set var="defaults" value="소설,한강,자기계발,역사,철학,과학,경영,문학,심리학,에세이"/>
        <c:forTokens var="kw" items="${defaults}" delims="," varStatus="st">
          <button type="button" class="popular-item"
                  onclick="location.href='${ctx}/search-results?q='+encodeURIComponent('${fn:escapeXml(kw)}')+'&field=all'">
            <span class="popular-rank">${st.index + 1}</span>
            <span class="popular-keyword">${fn:escapeXml(kw)}</span>
          </button>
        </c:forTokens>
      </c:otherwise>
    </c:choose>
  </div>
</div>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
