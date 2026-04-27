<%-- /WEB-INF/views/layout/header.jsp
     피그마 Layout.tsx 기반 — topbar · sticky헤더 · GNB(드롭다운) · 모바일드로어
     포함 방법: <%@ include file="/WEB-INF/views/layout/header.jsp" %>
     필요 request 속성:
       pageTitle  (선택) — <title> 및 active GNB 판별
       pageCss    (선택) — 추가 CSS 파일명 (예: "home.css")
--%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <meta name="theme-color" content="#2563eb">
  <title><c:out value="${not empty pageTitle ? pageTitle.concat(' — 서울작은도서관') : '서울작은도서관'}"/></title>

  <%-- CSRF (Spring Security 사용 시) --%>
  <%--
  <meta name="_csrf"        content="${_csrf.token}">
  <meta name="_csrf_header" content="${_csrf.headerName}">
  --%>

  <%-- CSS --%>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/variables.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/reset.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/common.css">
  <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/layout.css">
  <c:if test="${not empty pageCss}">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/resources/css/${pageCss}">
  </c:if>
  <script>var CTX = '${pageContext.request.contextPath}';</script>
</head>
<body>
<c:if test="${sessionScope.isTempPw}">
<script>
  window.onload = function() {
    var go = confirm('임시 비밀번호로 로그인하셨습니다.\n보안을 위해 비밀번호를 변경해 주세요.\n\n지금 변경하러 가시겠습니까?');
    fetch('${pageContext.request.contextPath}/user/clear-temp-pw-flag');
    if (go) {
      location.href = '${pageContext.request.contextPath}/mypage/profile';
    }
  };
</script>
</c:if>
<c:set var="ctx"  value="${pageContext.request.contextPath}"/>
<c:set var="user" value="${sessionScope.uvo}"/>
<c:set var="uri"  value="${pageContext.request.requestURI}"/>

<%-- ═══════════════════════════════════════════════
     TOPBAR (데스크탑 전용)
     피그마: hidden md:block — 관련 사이트 링크 + 로그인/로그아웃
     ═══════════════════════════════════════════════ --%>
<div class="topbar">
  <div class="topbar-inner">
    <div class="topbar-links">
      <a href="https://www.seoul.go.kr/main/index.jsp">서울특별시</a>
      <a href="https://lib.seoul.go.kr/">서울 도서관</a>
      <a href="https://e-lib.sen.go.kr/main?resourceVersion=20260408">서울특별시교육청 전자도서관</a>
    </div>
    <div class="topbar-actions">
      <c:choose>
        <c:when test="${not empty user}">
          <span>${user.name}님</span>
          <a href="${ctx}/user/logout" class="btn btn-ghost btn-xs">로그아웃</a>
        </c:when>
        <c:otherwise>
          <a href="${ctx}/user/login" class="btn btn-ghost btn-xs">로그인</a>
          <a href="${ctx}/user/join"  class="btn btn-ghost btn-xs">회원가입</a>
        </c:otherwise>
      </c:choose>
    </div>
  </div>
</div>

<%-- ═══════════════════════════════════════════════
     SITE HEADER (sticky)
     ═══════════════════════════════════════════════ --%>
<header class="site-header" id="siteHeader">
  <div class="header-inner">

    <%-- 로고 --%>
    <a href="${ctx}/" class="site-logo" aria-label="서울작은도서관 홈">
      <div class="logo-icon" aria-hidden="true">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"
             stroke-linecap="round" stroke-linejoin="round">
          <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/>
          <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/>
        </svg>
      </div>
      <div class="logo-text">
        <span class="logo-sub">서울특별시</span>
        <span class="logo-name">서울작은도서관</span>
      </div>
    </a>

    <%-- GNB (데스크탑) --%>
    <nav class="gnb" aria-label="주요 메뉴">

      <%-- 자료검색 --%>
      <div class="gnb-item">
        <a href="${ctx}/search"
           class="gnb-link ${fn:startsWith(pageTitle,'검색') or fn:startsWith(pageTitle,'자료') ? 'active' : ''}">
          자료검색
        </a>
      </div>

      <%-- 희망도서 신청 (로그인 시) --%>
      <c:if test="${not empty user}">
        <div class="gnb-item">
          <a href="${ctx}/mypage/requests"
             class="gnb-link ${pageTitle eq '희망도서 신청' ? 'active' : ''}">
            희망도서 신청
          </a>
        </div>
      </c:if>

      <%-- 도서관 안내 (드롭다운) --%>
      <div class="gnb-item">
        <button class="gnb-trigger ${fn:startsWith(pageTitle,'도서관 안내') or pageTitle eq '인사말' or pageTitle eq '연혁' or pageTitle eq '이용시간' or pageTitle eq '오시는 길' ? 'active' : ''}"
                aria-haspopup="true" aria-expanded="false">
          도서관 안내
          <svg class="gnb-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor"
               stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <polyline points="6 9 12 15 18 9"/>
          </svg>
        </button>
        <div class="gnb-dropdown" role="menu">
          <a href="${ctx}/about/greeting"   class="gnb-dd-item" role="menuitem">인사말</a>
          <a href="${ctx}/about/history"    class="gnb-dd-item" role="menuitem">연혁</a>
          <a href="${ctx}/about/hours"      class="gnb-dd-item" role="menuitem">이용시간</a>
          <a href="${ctx}/about/directions" class="gnb-dd-item" role="menuitem">찾아오시는 길</a>
        </div>
      </div>

      <%-- 도서관 소식 (드롭다운) --%>
      <div class="gnb-item">
        <button class="gnb-trigger ${pageTitle eq '공지사항' or fn:startsWith(pageTitle,'행사') ? 'active' : ''}"
                aria-haspopup="true" aria-expanded="false">
          도서관 소식
          <svg class="gnb-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor"
               stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <polyline points="6 9 12 15 18 9"/>
          </svg>
        </button>
        <div class="gnb-dropdown" role="menu">
          <a href="${ctx}/notices"     class="gnb-dd-item" role="menuitem">공지사항</a>
          <a href="${ctx}/events-list" class="gnb-dd-item" role="menuitem">행사안내</a>
        </div>
      </div>

      <%-- 마이페이지 --%>
      <div class="gnb-item">
        <a href="${ctx}/mypage"
           class="gnb-link ${fn:startsWith(pageTitle,'마이') or fn:startsWith(pageTitle,'대출') or fn:startsWith(pageTitle,'예약') or fn:startsWith(pageTitle,'관심') ? 'active' : ''}">
          마이페이지
        </a>
      </div>

    </nav>

    <%-- 헤더 우측 액션 (데스크탑) --%>
    <div class="header-actions">

      <%-- 통합검색 --%>
      <a href="${ctx}/search" class="header-icon-btn" title="통합검색" aria-label="통합검색">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
             stroke-linecap="round" stroke-linejoin="round">
          <circle cx="11" cy="11" r="8"/>
          <line x1="21" y1="21" x2="16.65" y2="16.65"/>
        </svg>
      </a>

      <c:if test="${not empty user}">
        <%-- 알림 아이콘 --%>
        <a href="${ctx}/mypage/notifications" class="header-icon-btn" title="알림" aria-label="알림" id="notiIconBtn">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
               stroke-linecap="round" stroke-linejoin="round">
            <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/>
            <path d="M13.73 21a2 2 0 0 1-3.46 0"/>
          </svg>
          <span class="header-badge" id="notiCount" style="display:none"></span>
        </a>

        <%-- 관심도서 (장바구니) --%>
        <a href="${ctx}/mypage/wishlist" class="header-icon-btn" title="관심도서" aria-label="관심도서">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
               stroke-linecap="round" stroke-linejoin="round">
            <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"/>
          </svg>
          <c:if test="${wishlistCount > 0}">
            <span class="header-badge">${wishlistCount}</span>
          </c:if>
        </a>

        <%-- 관리자 버튼 --%>
        <c:if test="${user.role eq 'admin'}">
          <a href="${ctx}/admin" class="btn btn-outline btn-sm">관리자</a>
        </c:if>

        <%-- 로그아웃 --%>
        <a href="${ctx}/user/logout" class="btn btn-ghost btn-sm" id="logoutBtn">로그아웃</a>
      </c:if>
      <script>
      (function(){
        var ctx = '${ctx}';
        fetch(ctx + '/mypage/notifications/api', {credentials:'include'})
          .then(function(r){ return r.ok ? r.json() : null; })
          .then(function(data){
            if (!data) return;
            var cnt = data.unreadCount;
            if (cnt > 0) {
              var badge = document.getElementById('notiCount');
              if (badge) { badge.textContent = cnt > 99 ? '99+' : cnt; badge.style.display = ''; }
            }
          }).catch(function(){});
      })();
      </script>

      <c:if test="${empty user}">
        <a href="${ctx}/user/login" class="btn btn-ghost btn-sm">로그인</a>
        <a href="${ctx}/user/join"  class="btn btn-primary btn-sm">회원가입</a>
      </c:if>

    </div>

    <%-- 모바일 햄버거 버튼 --%>
    <button class="mobile-menu-btn" id="mobileMenuBtn" aria-label="메뉴 열기" aria-expanded="false">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor"
           stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
        <line x1="3" y1="12" x2="21" y2="12"/>
        <line x1="3" y1="6"  x2="21" y2="6"/>
        <line x1="3" y1="18" x2="21" y2="18"/>
      </svg>
    </button>

  </div>
</header>

<%-- ═══════════════════════════════════════════════
     모바일 드로어 (오버레이 + 슬라이드 패널)
     ═══════════════════════════════════════════════ --%>
<div class="mobile-overlay" id="mobileOverlay" aria-hidden="true"></div>
<nav class="mobile-drawer" id="mobileDrawer" aria-label="모바일 메뉴">

  <%-- 드로어 헤더 --%>
  <div class="drawer-head">
    <span class="drawer-title">메뉴</span>
    <button class="btn btn-icon btn-ghost" id="drawerClose" aria-label="메뉴 닫기">
      <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor"
           stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
        <line x1="18" y1="6" x2="6" y2="18"/>
        <line x1="6"  y1="6" x2="18" y2="18"/>
      </svg>
    </button>
  </div>

  <%-- 사용자 정보 or 로그인 버튼 --%>
  <c:choose>
    <c:when test="${not empty user}">
      <div class="drawer-user">
        <div class="drawer-avatar">${fn:substring(user.name, 0, 1)}</div>
        <div>
          <div class="drawer-user-name">${fn:escapeXml(user.name)}님</div>
          <div class="drawer-user-email">${fn:escapeXml(user.email)}</div>
        </div>
      </div>
    </c:when>
    <c:otherwise>
      <div class="drawer-login-btns">
        <a href="${ctx}/user/login" class="btn btn-primary btn-sm btn-full">로그인</a>
        <a href="${ctx}/user/join"  class="btn btn-outline btn-sm btn-full">회원가입</a>
      </div>
    </c:otherwise>
  </c:choose>

  <%-- 드로어 내비 --%>
  <div class="drawer-nav">

    <%-- 홈 --%>
    <a href="${ctx}/" class="drawer-nav-link">
      <div class="drawer-nav-left">
        <svg class="drawer-nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></svg>
        홈
      </div>
      <svg class="drawer-nav-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg>
    </a>

    <%-- 자료검색 --%>
    <a href="${ctx}/search" class="drawer-nav-link">
      <div class="drawer-nav-left">
        <svg class="drawer-nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
        자료검색
      </div>
      <svg class="drawer-nav-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg>
    </a>

    <%-- 희망도서 신청 (로그인 시) --%>
    <c:if test="${not empty user}">
      <a href="${ctx}/mypage/requests" class="drawer-nav-link">
        <div class="drawer-nav-left">
          <svg class="drawer-nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><line x1="12" y1="18" x2="12" y2="12"/><line x1="9" y1="15" x2="15" y2="15"/></svg>
          희망도서 신청
        </div>
        <svg class="drawer-nav-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg>
      </a>
    </c:if>

    <%-- 도서관 안내 섹션 --%>
    <div class="drawer-section-label">도서관 안내</div>
    <a href="${ctx}/about/greeting"   class="drawer-sub-link"><span>인사말</span>      <svg class="drawer-nav-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg></a>
    <a href="${ctx}/about/history"    class="drawer-sub-link"><span>연혁</span>        <svg class="drawer-nav-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg></a>
    <a href="${ctx}/about/hours"      class="drawer-sub-link"><span>이용시간</span>    <svg class="drawer-nav-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg></a>
    <a href="${ctx}/about/directions" class="drawer-sub-link"><span>찾아오시는 길</span><svg class="drawer-nav-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg></a>

    <%-- 도서관 소식 섹션 --%>
    <div class="drawer-section-label">도서관 소식</div>
    <a href="${ctx}/notices"     class="drawer-sub-link"><span>공지사항</span><svg class="drawer-nav-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg></a>
    <a href="${ctx}/events-list" class="drawer-sub-link"><span>행사안내</span><svg class="drawer-nav-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg></a>

    <div class="drawer-divider"></div>

    <%-- 마이페이지 --%>
    <a href="${ctx}/mypage" class="drawer-nav-link">
      <div class="drawer-nav-left">
        <svg class="drawer-nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
        마이페이지
      </div>
      <svg class="drawer-nav-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg>
    </a>

    <%-- 관리자 (ADMIN 역할만) --%>
    <c:if test="${user.role eq 'admin'}">
      <a href="${ctx}/admin" class="drawer-nav-link">
        <div class="drawer-nav-left">
          <svg class="drawer-nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg>
          관리자
        </div>
        <svg class="drawer-nav-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg>
      </a>
    </c:if>

  </div>

  <%-- 로그아웃 --%>
  <c:if test="${not empty user}">
    <div class="drawer-divider"></div>
    <a class="drawer-logout-btn" id="logoutBtn" href="${ctx}/user/logout">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
        <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/>
        <polyline points="16 17 21 12 16 7"/>
        <line x1="21" y1="12" x2="9" y2="12"/>
      </svg>
      로그아웃
    </a>
  </c:if>

</nav>

<%-- ═══════════════════════════════════════════════
     콘텐츠 시작
     ═══════════════════════════════════════════════ --%>
<main class="main-wrap">
  <div class="container page-wrap">
