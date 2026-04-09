<%-- /WEB-INF/views/layout/footer.jsp
     콘텐츠 끝 태그 · 푸터 · 모바일 하단 네비 · 챗봇FAB
     jQuery + common.js + 페이지별 JS 로드
--%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

  </div><%-- /.container.page-wrap --%>
</main><%-- /.main-wrap --%>

<%-- ═══════════════════════════════════════════════
     FOOTER
     ═══════════════════════════════════════════════ --%>
<footer class="site-footer">
  <div class="footer-inner">
    <div class="footer-grid">

      <%-- 로고 + 주소 --%>
      <div>
        <div class="footer-logo">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"
               stroke-linecap="round" stroke-linejoin="round">
            <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/>
            <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/>
          </svg>
          <span class="footer-logo-text">서울작은도서관</span>
        </div>
        <p class="footer-desc">
          (04524) 서울 중구 세종대로 110<br>
          대표전화: 02-2133-0300<br>
          이용시간 : 화~일 09:00~21:00 / 수 09:00~21:00 / 월요일, 공휴일 휴관
        </p>
      </div>

      <%-- 서비스 --%>
      <div>
        <div class="footer-heading">서비스</div>
        <ul class="footer-links">
          <li><a href="${ctx}/search">통합검색</a></li>
          <li><a href="${ctx}/events-list">행사안내</a></li>
          <li><a href="${ctx}/notices">공지사항</a></li>
          <li><a href="${ctx}/mypage">마이페이지</a></li>
        </ul>
      </div>

      <%-- 도서관 안내 --%>
      <div>
        <div class="footer-heading">도서관 안내</div>
        <ul class="footer-links">
          <li><a href="${ctx}/about/greeting">인사말</a></li>
          <li><a href="${ctx}/about/history">연혁</a></li>
          <li><a href="${ctx}/about/hours">이용시간</a></li>
          <li><a href="${ctx}/about/directions">찾아오시는 길</a></li>
        </ul>
      </div>

      <%-- 관련 사이트 --%>
      <div>
        <div class="footer-heading">관련 사이트</div>
        <ul class="footer-links">
          <li><a href="https://www.seoul.go.kr/main/index.jsp" target="_blank" rel="noopener">서울특별시</a></li>
          <li><a href="https://lib.seoul.go.kr/" target="_blank" rel="noopener">서울 도서관</a></li>
          <li><a href="https://e-lib.sen.go.kr/main?resourceVersion=20260408" target="_blank" rel="noopener">서울특별시교육청 전자도서관</a></li>
        </ul>
      </div>

    </div>

    <div class="footer-bottom">
      <span>© 국립중앙도서관. All rights reserved.</span>
      <div class="footer-bottom-links">
        <a href="#">개인정보처리방침</a>
        <a href="#">이용약관</a>
        <a href="#">저작권정책</a>
        <a href="#">접근성 정책</a>
      </div>
    </div>

  </div>
</footer>

<%-- ═══════════════════════════════════════════════
     모바일 하단 네비 (Bottom Navigation Bar)
     피그마: pb-16 md:pb-0 — 모바일에서 fixed 하단
     ═══════════════════════════════════════════════ --%>
<nav class="bottom-nav" aria-label="하단 탐색">

  <a href="${ctx}/"
     class="bottom-nav-item ${empty pageTitle ? 'active' : ''}">
    <svg class="bottom-nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor"
         stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
      <path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/>
      <polyline points="9 22 9 12 15 12 15 22"/>
    </svg>
    홈
  </a>

  <a href="${ctx}/search"
     class="bottom-nav-item ${pageTitle eq '자료검색' or pageTitle eq '검색결과' ? 'active' : ''}">
    <svg class="bottom-nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor"
         stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
      <circle cx="11" cy="11" r="8"/>
      <line x1="21" y1="21" x2="16.65" y2="16.65"/>
    </svg>
    검색
  </a>

  <a href="${ctx}/notices"
     class="bottom-nav-item ${pageTitle eq '공지사항' or pageTitle eq '행사안내' ? 'active' : ''}">
    <svg class="bottom-nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor"
         stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
      <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/>
      <path d="M13.73 21a2 2 0 0 1-3.46 0"/>
    </svg>
    소식
  </a>

  <a href="${ctx}/mypage"
     class="bottom-nav-item ${pageTitle eq '마이페이지' or pageTitle eq '대출정보' or pageTitle eq '예약정보' or pageTitle eq '관심도서' ? 'active' : ''}">
    <svg class="bottom-nav-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor"
         stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
      <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/>
      <circle cx="12" cy="7" r="4"/>
    </svg>
    마이
  </a>

</nav>

<%-- ═══════════════════════════════════════════════
     챗봇 FAB
     ═══════════════════════════════════════════════ --%>
<button class="chatbot-fab" id="chatbotFab" title="AI 사서" aria-label="AI 사서 챗봇 열기">
  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
       stroke-linecap="round" stroke-linejoin="round">
    <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/>
  </svg>
  <span class="d-none d-md-inline">AI 사서</span>
</button>

<%-- 챗봇 팝업 레이어 --%>
<%@ include file="/WEB-INF/views/chatbot/chatbot.jsp" %>

<%-- 토스트 컨테이너 --%>
<div id="toast-container" aria-live="polite"></div>

<%-- ═══════════════════════════════════════════════
     JS 로드
     ═══════════════════════════════════════════════ --%>
<script src="https://code.jquery.com/jquery-3.7.1.min.js"
        integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo="
        crossorigin="anonymous"></script>
<script src="${ctx}/resources/js/common.js"></script>

<%-- 페이지별 JS (선택) --%>
<c:if test="${not empty pageJs}">
  <script src="${ctx}/resources/js/${pageJs}"></script>
</c:if>

</body>
</html>
