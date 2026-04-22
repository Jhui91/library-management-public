<%-- /WEB-INF/views/mypage/index.jsp — 마이페이지 메인 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="마이페이지" scope="request"/>
<c:set var="pageCss"   value="mypage.css"  scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx"  value="${pageContext.request.contextPath}"/>
<c:set var="user" value="${sessionScope.uvo}"/>

<%--<c:if test="${empty user}">--%>
<%--  <c:redirect url="/user/login"/>--%>
<%--</c:if>--%>

<div class="my-layout">
  <%@ include file="/WEB-INF/views/mypage/_sidebar.jsp" %>

  <div class="my-content">

    <%-- 프로필 카드 --%>
    <div class="my-profile-card">
      <div class="my-profile-top">
        <div class="my-avatar">${fn:substring(user.name, 0, 1)}</div>
        <div>
          <div class="my-user-name">${fn:escapeXml(user.name)}님</div>
          <div class="my-user-email">${fn:escapeXml(user.email)}</div>
          <div class="my-user-grade">${user.grade eq 'regular' ? '정회원' : '준회원'}</div>
        </div>
      </div>
      <div style="display:flex;gap:1.5rem;font-size:.875rem">
        <span>
          <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
           대출 가능: <strong>${user.grade eq 'regular' ? 5-user.currentLoanCount : 3-user.currentLoanCount}권 / ${user.grade eq 'regular' ? '5' : '3'}권</strong></span>
        <span>
          <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
           대출 기간: <strong>${user.grade eq 'regular' ? '14' : '7'}일</strong></span>
      </div>
    </div>

    <%-- 통계 4개 --%>
    <div class="my-stats-grid">
      <div class="my-stat-card">
        <div class="my-stat-icon blue"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg></div>
        <div class="my-stat-value">${not empty loanCount ? loanCount : 0}</div>
        <div class="my-stat-label">대출 중</div>
      </div>
      <div class="my-stat-card">
        <div class="my-stat-icon amber"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg></div>
        <div class="my-stat-value">${not empty reserveCount ? reserveCount : 0}</div>
        <div class="my-stat-label">예약 중</div>
      </div>
      <div class="my-stat-card">
        <div class="my-stat-icon green"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"/></svg></div>
        <div class="my-stat-value">${not empty wishCount ? wishCount : 0}</div>
        <div class="my-stat-label">관심도서</div>
      </div>
      <div class="my-stat-card">
        <div class="my-stat-icon purple"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/></svg></div>
        <div class="my-stat-value">${not empty requestCount ? requestCount : 0}</div>
        <div class="my-stat-label">희망도서 신청</div>
      </div>
    </div>

    <%-- 최근 대출 도서 --%>
    <div class="card">
      <div class="card-header" style="display:flex;align-items:center;justify-content:space-between">
        <h3 class="card-title">최근 대출 도서</h3>
        <a href="${ctx}/mypage/loans" class="btn btn-ghost btn-sm">전체보기</a>
      </div>
        <c:choose>
          <c:when test="${not empty recentLoans}">
            <div class="book-grid">
            <c:forEach var="book" items="${recentLoans}" begin="0" end="3">
              <a href="${ctx}/book/${book.bookId}/view" class="book-grid-item">
                <div class="book-cover">
                  <div class="book-cover-inner">
                    <c:choose>
                      <c:when test="${not empty book.image}">
                        <img src="${fn:escapeXml(book.image)}" alt="${fn:escapeXml(book.title)}" loading="lazy">
                      </c:when>
                      <c:otherwise>
                        <div class="img-ph img-ph-cover img-ph-lg" aria-hidden="true">
                          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                          <span>표지 없음</span>
                        </div>
                      </c:otherwise>
                    </c:choose>
                  </div>
                </div>
                <p class="book-grid-title">${fn:escapeXml(book.title)}</p>
                <p class="book-grid-author">${fn:escapeXml(book.author)}</p>
              </a>
            </c:forEach>
            </div>
          </c:when>
          <c:otherwise>
          <div class="card-body">
            <div class="empty-state" style="padding:2rem 1rem">
              <p class="empty-desc">대출 중인 도서가 없습니다.</p>
              <a href="${ctx}/search" class="btn btn-primary btn-sm">도서 검색하기</a>
            </div>
          </div>
          </c:otherwise>
        </c:choose>

    </div>
  </div>
</div>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
