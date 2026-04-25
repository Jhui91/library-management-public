<%-- /WEB-INF/views/admin/_sidebar.jsp
     관리자 사이드바 독립 조각 (필요 시 include용)
     주 사이드바는 admin/layout/header.jsp에 내장되어 있음
--%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<c:set var="uri" value="${pageContext.request.requestURI}"/>

<aside class="admin-sidebar" id="adminSidebar">
  <div class="admin-logo">
    <div class="admin-logo-icon">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"
           stroke-linecap="round" stroke-linejoin="round">
        <rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/>
        <rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/>
      </svg>
    </div>
    <div>
      <div class="admin-logo-text">관리자</div>
      <div class="admin-logo-sub">서울작은도서관</div>
    </div>
  </div>
  <nav class="admin-nav">
    <div class="admin-nav-section">메인</div>
    <a href="${ctx}/admin" class="admin-nav-link ${fn:contains(uri,'/admin/dashboard') ? 'active' : ''}">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg>대시보드</a>

    <div class="admin-nav-divider"></div>
    <div class="admin-nav-section">도서·대출</div>
    <a href="${ctx}/admin/books"    class="admin-nav-link ${fn:contains(uri,'/admin/books')      ? 'active':''}">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>도서 관리</a>
    <a href="${ctx}/admin/loans"    class="admin-nav-link ${fn:contains(uri,'/admin/loans')      ? 'active':''}">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/><path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/></svg>대출/반납 관리</a>
    <a href="${ctx}/admin/requests" class="admin-nav-link ${fn:contains(uri,'/admin/requests')   ? 'active':''}">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="12" y1="18" x2="12" y2="12"/><line x1="9" y1="15" x2="15" y2="15"/></svg>희망도서 관리</a>
    <a href="${ctx}/admin/recommended" class="admin-nav-link ${fn:contains(uri,'/admin/recommended') ? 'active':''}">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/></svg>추천 도서 관리</a>

    <div class="admin-nav-divider"></div>
    <div class="admin-nav-section">회원·신고</div>
    <a href="${ctx}/admin/users"    class="admin-nav-link ${fn:contains(uri,'/admin/users')      ? 'active':''}">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>회원 관리</a>
    <a href="${ctx}/admin/reports"  class="admin-nav-link ${fn:contains(uri,'/admin/reports')    ? 'active':''}">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>신고 관리</a>

    <div class="admin-nav-divider"></div>
    <div class="admin-nav-section">행사·공지</div>
    <a href="${ctx}/admin/events"   class="admin-nav-link ${fn:contains(uri,'/admin/events')     ? 'active':''}">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>행사 관리</a>

    <div class="admin-nav-divider"></div>
    <div class="admin-nav-section">홈 콘텐츠</div>
    <a href="${ctx}/admin/slides" class="admin-nav-link ${fn:contains(uri,'/admin/slides') ? 'active':''}">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="2" y="7" width="20" height="14" rx="2"/><path d="M16 3l-4 4-4-4"/></svg>슬라이드 관리</a>
    <a href="${ctx}/admin/wise-sayings" class="admin-nav-link ${fn:contains(uri,'/admin/wise-sayings') ? 'active':''}">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 21c3 0 7-1 7-8V5c0-1.25-.756-2.017-2-2H4c-1.25 0-2 .75-2 1.972V11c0 1.25.75 2 2 2 1 0 1 0 1 1v1c0 1-1 2-2 2s-1 .008-1 1.031V20c0 1 0 1 1 1z"/><path d="M15 21c3 0 7-1 7-8V5c0-1.25-.757-2.017-2-2h-4c-1.25 0-2 .75-2 1.972V11c0 1.25.75 2 2 2h.75c0 2.25.25 4-2.75 4v3c0 1 0 1 1 1z"/></svg>문구 관리</a>

    <div class="admin-nav-divider"></div>
    <div class="admin-nav-section">챗봇 관리</div>
    <a href="${ctx}/admin/chatbot/faq" class="admin-nav-link ${fn:contains(uri,'/chatbot/faq') ? 'active':''}">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>FAQ 관리</a>
    <a href="${ctx}/admin/chatbot/unanswered" class="admin-nav-link ${fn:contains(uri,'/chatbot/unanswered') ? 'active':''}">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/></svg>미응답 질문</a>
    <a href="${ctx}/admin/chatbot/quickmenu" class="admin-nav-link ${fn:contains(uri,'/chatbot/quickmenu') ? 'active':''}">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg>퀵메뉴 관리</a>
    <a href="${ctx}/admin/chatbot/stats" class="admin-nav-link ${fn:contains(uri,'/chatbot/stats') ? 'active':''}">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="18" y1="20" x2="18" y2="10"/><line x1="12" y1="20" x2="12" y2="4"/><line x1="6" y1="20" x2="6" y2="14"/></svg>통계</a>
  </nav>

  <div class="admin-sidebar-footer">
    <div class="admin-user-row">
      <div class="admin-user-avatar">${fn:substring(sessionScope.uvo.name,0,1)}</div>
      <div>
        <div class="admin-user-name">${fn:escapeXml(sessionScope.uvo.name)}</div>
        <div class="admin-user-role">관리자</div>
      </div>
    </div>
  </div>
</aside>
