<%-- /WEB-INF/views/user/login.jsp — 로그인 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="로그인" scope="request"/>
<c:set var="pageCss"   value="auth.css"  scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="auth-wrap">
  <div class="auth-card">

    <%-- 카드 --%>
    <div class="card" style="box-shadow:var(--shadow-lg);border:none">

      <%-- 헤더 --%>
      <div class="login-card-header">
        <div class="login-card-logo">
          <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"
               stroke-linecap="round" stroke-linejoin="round">
            <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/>
            <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/>
          </svg>
        </div>
        <h1 class="login-card-title">회원서비스</h1>
        <p class="login-card-desc">
          일반 회원과 회원증을 취득한 서울작은도서관 등록 로그인입니다.<br>
          로그인하시면 보다 더 많은 서비스를 이용하실 수 있습니다.
        </p>
      </div>

      <%-- 오류 메시지 --%>
      <c:if test="${not empty errorMsg}">
        <div class="alert alert-danger" style="margin:1rem 1.5rem 0;border-radius:var(--radius)">
          <svg class="alert-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
          ${fn:escapeXml(errorMsg)}
        </div>
      </c:if>

      <%-- 폼 --%>
      <div class="login-card-body">
        <form action="${ctx}/user/loginok" method="post" id="loginForm" autocomplete="on">
          <input type="hidden" name="redirectUrl" value="${fn:escapeXml(param.redirectUrl)}">

          <div class="form-group">
            <label class="form-label" for="email">아이디(이메일)</label>
            <input type="email" id="email" name="email" class="form-input login-input"
                   placeholder="이메일 주소를 입력하세요"
                   value="${fn:escapeXml(param.email)}"
                   autocomplete="email" required autofocus>
          </div>

          <div class="form-group">
            <label class="form-label" for="password">비밀번호</label>
            <div class="pw-input-wrap">
              <input type="password" id="password" name="passwordHash" class="form-input login-input"
                     placeholder="비밀번호를 입력하세요"
                     autocomplete="current-password" required>
              <button type="button" class="pw-toggle-btn" id="pwToggle" title="비밀번호 표시">
                <svg id="eyeIcon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg>
              </button>
            </div>
          </div>

          <div class="form-group" style="margin-bottom:1.5rem">
            <label class="form-check">
              <input type="checkbox" name="rememberMe" id="rememberMe"
                     ${not empty param.email ? 'checked' : ''}>
              <span class="form-check-label">아이디 저장</span>
            </label>
          </div>

          <%-- 로그인 버튼 --%>
          <button type="submit" class="btn btn-primary login-submit-btn" id="loginBtn">
            로그인
          </button>
        </form>
          <%-- OR 구분선 --%>
          <div class="divider-or">또는</div>

          <%-- 카카오 로그인 --%>
          <%-- <a href="https://kauth.kakao.com/oauth/authorize?response_type=code&client_id=00d9a4ab97ebe62c42d6cfc7e8c78a4a&redirect_uri=http://localhost:8080/library-management/user/kakaologin&prompt=login"--%>
          <a href="https://kauth.kakao.com/oauth/authorize?response_type=code&client_id=00d9a4ab97ebe62c42d6cfc7e8c78a4a&redirect_uri=http://140.245.68.229:8080/library-management/user/kakaologin&prompt=login"
          class="btn btn-kakao btn-kakao-full">
            <svg class="kakao-icon" viewBox="0 0 24 24" fill="currentColor">
              <path d="M12 3c5.799 0 10.5 3.664 10.5 8.185 0 4.52-4.701 8.184-10.5 8.184a13.5 13.5 0 0 1-1.727-.11l-4.408 2.883c-.501.265-.678.236-.472-.413l.892-3.678c-2.88-1.46-4.785-3.99-4.785-6.866C1.5 6.664 6.201 3 12 3z"/>
            </svg>
            카카오 로그인
          </a>
          <%-- 네이버 로그인 --%>
          <%-- <a href="https://nid.naver.com/oauth2.0/authorize?response_type=code&client_id=1zd0XKJgbtNiUFcamvSt&state=STATE_STRING&redirect_uri=http://localhost:8080/library-management/user/naverlogin&auth_type=reprompt"--%>
          <a href="https://nid.naver.com/oauth2.0/authorize?response_type=code&client_id=1zd0XKJgbtNiUFcamvSt&state=STATE_STRING&redirect_uri=http://140.245.68.229:8080/library-management/user/naverlogin&auth_type=reprompt"
          class="btn btn-naver btn-naver-full">
            <svg class="naver-icon" viewBox="0 0 24 24" fill="currentColor">
              <path d="M16.273 12.845L7.376 0H0v24h7.727V11.155L16.624 24H24V0h-7.727v12.845z"/>
            </svg>
            네이버 로그인
          </a>


        <%-- 하단 링크 --%>
        <div class="auth-links">
          <a href="${ctx}/user/join">회원가입</a>
          <span class="auth-links-sep">|</span>
          <a href="${ctx}/user/find/id">아이디 찾기</a>
          <span class="auth-links-sep">|</span>
          <a href="${ctx}/user/find/password">비밀번호 찾기</a>
        </div>
      </div>
    </div>

  </div>
</div>
	<c:if test="${logInChk == 'fail' }">
		<script type="text/javascript">
			alert("아이디나 비밀번호가 틀렸습니다.")
		</script>
	</c:if>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
$(function () {
  /* 비밀번호 토글 */
  $('#pwToggle').on('click', function () {
    var $pw = $('#password');
    var isText = $pw.attr('type') === 'text';
    $pw.attr('type', isText ? 'password' : 'text');
    $('#eyeIcon').html(isText
      ? '<path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/>'
      : '<path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"/><line x1="1" y1="1" x2="23" y2="23"/>');
  });

  /* 로그인 중 버튼 상태 */
  $('#loginForm').on('submit', function () {
    $('#loginBtn').text('로그인 중...').prop('disabled', true);
  });

  /* 아이디 저장 쿠키 처리 */
  var saved = getCookie('savedEmail');
  if (saved) {
    $('#email').val(saved);
    $('#rememberMe').prop('checked', true);
  }
  function getCookie(name) {
    var match = document.cookie.match(new RegExp('(^| )' + name + '=([^;]+)'));
    return match ? decodeURIComponent(match[2]) : '';
  }
});
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
