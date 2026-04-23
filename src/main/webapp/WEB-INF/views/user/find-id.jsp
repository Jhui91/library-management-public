<%-- /WEB-INF/views/user/find-id.jsp — 아이디 찾기 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="아이디 찾기" scope="request"/>
<c:set var="pageCss"   value="auth.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="auth-wrap">
  <div class="auth-card">

    <div class="join-top">
      <div class="join-icon">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"
             stroke-linecap="round" stroke-linejoin="round">
          <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/>
          <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/>
        </svg>
      </div>
      <h1 class="join-title">아이디 찾기</h1>
      <p class="join-desc">가입 시 등록한 이름과 전화번호로 아이디를 찾을 수 있습니다</p>
    </div>

    <div class="card">
      <div class="card-header">
        <h2 class="card-title">본인 확인</h2>
        <p class="card-desc">이름과 전화번호를 입력해 주세요</p>
      </div>

      <div class="card-body">

        <%-- 결과 표시 --%>
        <c:if test="${not empty userEmail}">
          <div class="alert alert-success" style="margin-bottom:1.5rem;flex-direction:column;align-items:flex-start;gap:.5rem">
            <p style="font-weight:var(--fw-semibold);font-size:1rem">아이디 찾기 결과</p>
            <p style="font-size:.9375rem">
              <strong>${fn:escapeXml(userName)}</strong>님의 아이디(이메일)은
              <strong style="color:var(--primary)">${fn:escapeXml(userEmail)}</strong> 입니다.
            </p>
          </div>
        </c:if>

        <c:if test="${not empty errorMsg}">
          <div class="alert alert-danger" style="margin-bottom:1.5rem">
            <svg class="alert-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <circle cx="12" cy="12" r="10"/>
              <line x1="12" y1="8" x2="12" y2="12"/>
              <line x1="12" y1="16" x2="12.01" y2="16"/>
            </svg>
            ${fn:escapeXml(errorMsg)}
          </div>
        </c:if>

        <form action="${ctx}/user/find/id" method="post" id="findIdForm">

          <div class="form-group">
            <label class="form-label" for="name">이름 <span class="form-required">*</span></label>
            <input type="text" id="name" name="name" class="form-input"
                   placeholder="홍길동" maxlength="30" required
                   value="${fn:escapeXml(name)}">
          </div>

          <div class="form-group">
            <label class="form-label" for="phone">전화번호 <span class="form-required">*</span></label>
            <input type="tel" id="phone" name="phone" class="form-input"
                   placeholder="010-0000-0000" maxlength="13" required
                   value="${fn:escapeXml(phone)}">
            <span class="form-hint">가입 시 등록한 전화번호를 입력해 주세요.</span>
          </div>

          <button type="submit" class="btn btn-primary login-submit-btn">
            아이디 찾기
          </button>

        </form>

        <div class="auth-links">
          <a href="${ctx}/user/login">로그인</a>
          <span class="auth-links-sep">|</span>
          <a href="${ctx}/user/join">회원가입</a>
          <span class="auth-links-sep">|</span>
          <a href="${ctx}/user/find/password">비밀번호 찾기</a>
        </div>

      </div>
    </div>

  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
$(function () {

  /* ── 전화번호 하이픈 자동 입력 ── */
  $('#phone').on('input', function () {
    var v = $(this).val().replace(/[^0-9]/g, '');
    if (v.length <= 3)      $(this).val(v);
    else if (v.length <= 7) $(this).val(v.slice(0,3) + '-' + v.slice(3));
    else                    $(this).val(v.slice(0,3) + '-' + v.slice(3,7) + '-' + v.slice(7,11));
  });

});
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
