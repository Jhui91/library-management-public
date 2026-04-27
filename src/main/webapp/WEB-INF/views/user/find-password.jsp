<%-- /WEB-INF/views/user/find-password.jsp — 비밀번호 찾기 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>

<c:set var="pageTitle" value="비밀번호 찾기" scope="request"/>
<c:set var="pageCss"   value="auth.css" scope="request"/>

<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="auth-wrap">
  <div class="auth-card">

    <!-- 상단 -->
    <div class="join-top">
      <div class="join-icon">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"
             stroke-linecap="round" stroke-linejoin="round">
          <path d="M12 15v2"/>
          <path d="M6 10V8a6 6 0 1 1 12 0v2"/>
          <rect x="4" y="10" width="16" height="10" rx="2"/>
        </svg>
      </div>
      <h1 class="join-title">비밀번호 찾기</h1>
      <p class="join-desc">이름과 전화번호로 임시 비밀번호를 발급받을 수 있습니다</p>
    </div>

    <div class="card">
      <div class="card-header">
        <h2 class="card-title">본인 확인</h2>
        <p class="card-desc">가입 시 입력한 정보를 입력해 주세요</p>
      </div>

      <div class="card-body">

        <!-- 성공 메시지 -->
        <c:if test="${not empty successMsg}">
          <div class="alert alert-success alert-block alert-result">
            <p class="result-title">발급 완료</p>
            <p class="result-desc">
              임시 비밀번호가 이메일로 발송되었습니다.<br/>
              로그인 후 반드시 비밀번호를 변경해 주세요.
            </p>
          </div>
        </c:if>

        <!-- 에러 메시지 -->
        <c:if test="${not empty errorMsg}">
          <div class="alert alert-danger alert-block">
            <svg class="alert-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <circle cx="12" cy="12" r="10"/>
              <line x1="12" y1="8" x2="12" y2="12"/>
              <line x1="12" y1="16" x2="12.01" y2="16"/>
            </svg>
            ${fn:escapeXml(errorMsg)}
          </div>
        </c:if>

        <!-- 폼 -->
        <form action="${ctx}/user/find/password" method="post" id="findPwForm">

          <div class="form-group">
            <label class="form-label" for="name">이름 <span class="form-required">*</span></label>
            <input type="text" id="name" name="name" class="form-input"
                   placeholder="홍길동" maxlength="30" required
                   value="${fn:escapeXml(name)}">
          </div>

          <div class="form-group">
            <label class="form-label" for="email">이메일 <span class="form-required">*</span></label>
            <input type="email" id="email" name="email" class="form-input"
                   placeholder="가입 시 등록한 이메일" required
                   value="${fn:escapeXml(param.email)}">
          </div>

          <div class="form-group">
            <label class="form-label" for="phone">전화번호 <span class="form-required">*</span></label>
            <input type="tel" id="phone" name="phone" class="form-input"
                   placeholder="010-0000-0000" maxlength="13" required
                   value="${fn:escapeXml(phone)}">
            <span class="form-hint">가입 시 등록한 전화번호를 입력해 주세요.</span>
          </div>

          <button type="submit" class="btn btn-primary login-submit-btn">
            임시 비밀번호 발급
          </button>

        </form>

        <!-- 하단 링크 -->
        <div class="auth-links">
          <a href="${ctx}/user/login">로그인</a>
          <span class="auth-links-sep">|</span>
          <a href="${ctx}/user/join">회원가입</a>
          <span class="auth-links-sep">|</span>
          <a href="${ctx}/user/find/id">아이디 찾기</a>
        </div>

      </div>
    </div>

  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
$(function () {

  /* 전화번호 자동 하이픈 */
  $('#phone').on('input', function () {
    var v = $(this).val().replace(/[^0-9]/g, '');
    if (v.length <= 3)      $(this).val(v);
    else if (v.length <= 7) $(this).val(v.slice(0,3) + '-' + v.slice(3));
    else                    $(this).val(v.slice(0,3) + '-' + v.slice(3,7) + '-' + v.slice(7,11));
  });

  /* 제출 시 버튼 중복 클릭 방지 */
  $('#findPwForm').on('submit', function () {
    $('.login-submit-btn').prop('disabled', true).text('발급 중...');
  });

});
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>