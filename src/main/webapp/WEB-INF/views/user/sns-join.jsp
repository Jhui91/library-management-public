<%-- /WEB-INF/views/user/sns-join.jsp — SNS 신규 회원 추가 정보 입력 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="추가 정보 입력" scope="request"/>
<c:set var="pageCss"   value="auth.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="join-wrap">
  <div class="auth-card">

    <div class="join-top">
      <div class="join-icon">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"
             stroke-linecap="round" stroke-linejoin="round">
          <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/>
          <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/>
        </svg>
      </div>
      <h1 class="join-title">추가 정보 입력</h1>
      <p class="join-desc">서비스 이용을 위해 주소를 입력해 주세요</p>
    </div>

    <div class="card">
      <div class="card-header">
        <h2 class="card-title">회원 정보 확인</h2>
        <p class="card-desc">SNS 계정으로 가져온 정보입니다</p>
      </div>

      <div class="card-body">

        <%-- SNS 가입 정보 요약 --%>
        <div style="background:var(--secondary);border-radius:var(--radius);padding:1rem 1.25rem;margin-bottom:1.5rem;display:flex;align-items:center;gap:1rem">
          <div style="width:2.75rem;height:2.75rem;border-radius:50%;background:var(--primary);color:#fff;
                      display:flex;align-items:center;justify-content:center;
                      font-size:1.125rem;font-weight:var(--fw-bold);flex-shrink:0">
            ${not empty userVO.name ? fn:substring(userVO.name,0,1) : '?'}
          </div>
          <div>
            <p style="font-weight:var(--fw-semibold);font-size:.9375rem;margin-bottom:.125rem">
              ${fn:escapeXml(userVO.name)}
            </p>
            <p style="font-size:.8125rem;color:var(--muted-fg)">
              ${fn:escapeXml(userVO.email)}
              <c:choose>
                <c:when test="${userVO.snsProvider eq 'kakao'}">
                  <span class="badge badge-amber" style="margin-left:.375rem;font-size:.7rem">카카오</span>
                </c:when>
                <c:when test="${userVO.snsProvider eq 'naver'}">
                  <span class="badge badge-green" style="margin-left:.375rem;font-size:.7rem">네이버</span>
                </c:when>
              </c:choose>
            </p>
          </div>
        </div>

        <form action="${ctx}/user/sns-joinok" method="post" id="snsJoinForm">

          <%-- 주소 --%>
          <div class="form-group">
            <label class="form-label" for="address">주소 <span class="form-required">*</span></label>
            <div class="input-group">
              <input type="text" id="address" name="address" class="form-input"
                     placeholder="주소 검색 버튼을 눌러주세요" readonly required
                     value="${not empty userVO.address ? fn:escapeXml(userVO.address) : ''}">
              <button type="button" class="btn btn-secondary btn-sm" onclick="execDaumPostcode()"
                      style="white-space:nowrap;flex-shrink:0">주소찾기</button>
            </div>
            <input type="text" id="address2" name="address2" class="form-input"
                   placeholder="상세주소 (동/호수 등)" style="margin-top:.5rem">
            <span class="form-hint">서울에 거주중이시면 정회원으로 가입됩니다.</span>
          </div>

          <%-- 비밀번호 --%>
          <div class="form-group">
            <label class="form-label" for="password">비밀번호 <span class="form-required">*</span></label>
            <div class="pw-input-wrap">
              <input type="password" id="password" name="passwordHash" class="form-input"
                     placeholder="8자 이상, 영문+숫자+특수문자 조합"
                     minlength="8" required autocomplete="new-password">
              <button type="button" class="pw-toggle-btn" data-target="password">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                  <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                  <circle cx="12" cy="12" r="3"/>
                </svg>
              </button>
            </div>
            <div class="pw-strength-wrap">
              <div class="pw-strength-bar"><div class="pw-strength-fill" id="pwStrengthFill"></div></div>
              <span class="pw-strength-label" id="pwStrengthLabel"></span>
            </div>
          </div>

          <%-- 비밀번호 확인 --%>
          <div class="form-group">
            <label class="form-label" for="confirmPassword">비밀번호 확인 <span class="form-required">*</span></label>
            <div class="pw-input-wrap">
              <input type="password" id="confirmPassword" class="form-input"
                     placeholder="비밀번호를 다시 입력하세요"
                     required autocomplete="new-password">
              <button type="button" class="pw-toggle-btn" data-target="confirmPassword">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                  <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/>
                  <circle cx="12" cy="12" r="3"/>
                </svg>
              </button>
            </div>
            <span class="form-hint is-error" id="pwMatchMsg" style="display:none">비밀번호가 일치하지 않습니다.</span>
          </div>

          <%-- 이용약관 --%>
          <div class="form-group">
            <label class="form-label">이용약관</label>
            <div class="terms-box">
              제1조 (목적) 이 약관은 서울작은도서관(이하 "도서관")이 제공하는 온라인 서비스의 이용에 관한 기본 사항을 규정함을 목적으로 합니다.<br><br>
              제2조 (정의) ① "이용자"란 도서관 홈페이지에 접속하여 서비스를 이용하는 모든 사람을 말합니다.<br><br>
              제3조 (개인정보보호) 도서관은 이용자의 개인정보를 보호하기 위하여 개인정보 처리방침을 수립하고 이를 준수합니다.<br><br>
              제4조 (서비스 이용) 도서관 서비스는 연중무휴, 1일 24시간 제공하는 것을 원칙으로 합니다. 단, 시스템 점검 등 필요한 경우 서비스가 중단될 수 있습니다.
            </div>
            <label class="form-check">
              <input type="checkbox" id="agreed" required>
              <span class="form-check-label">
                서비스 이용약관 및 개인정보 처리방침에 동의합니다 <span class="form-required">*</span>
              </span>
            </label>
          </div>

          <button type="submit" class="btn btn-primary login-submit-btn" id="snsJoinBtn">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                 stroke-linecap="round" stroke-linejoin="round" style="margin-right:.375rem">
              <path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/>
              <circle cx="8.5" cy="7" r="4"/>
              <line x1="20" y1="8" x2="20" y2="14"/>
              <line x1="23" y1="11" x2="17" y2="11"/>
            </svg>
            가입 완료
          </button>

        </form>

        <div class="auth-links">
          <a href="${ctx}/user/login">로그인 페이지로 돌아가기</a>
        </div>

      </div>
    </div>

  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script src="//t1.kakaocdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
<script>

/* ── 카카오 주소찾기 ── */
function execDaumPostcode() {
  new kakao.Postcode({
    oncomplete: function (data) {
      $('#address').val(data.address);
      $('#address2').focus();
    }
  }).open();
}

$(function () {
    /* ── 비밀번호 표시/숨김 토글 ── */
  $(document).on('click', '.pw-toggle-btn', function () {
    var target = $(this).data('target');
    var $input = target ? $('#' + target) : $(this).siblings('input');
    var isText = $input.attr('type') === 'text';
    $input.attr('type', isText ? 'password' : 'text');
  });

  /* ── 비밀번호 강도 ── */
  $('#password').on('input', function () {
    var pw = $(this).val();
    var score = 0;
    if (pw.length >= 8)           score++;
    if (/[A-Za-z]/.test(pw))     score++;
    if (/[0-9]/.test(pw))        score++;
    if (/[^A-Za-z0-9]/.test(pw)) score++;
    var labels = ['', '약함', '보통', '강함', '매우 강함'];
    var classes = ['', 'weak', 'fair', 'good', 'strong'];
    var widths  = ['0%', '25%', '50%', '75%', '100%'];
    $('#pwStrengthFill').css('width', widths[score])
                        .removeClass('weak fair good strong')
                        .addClass(classes[score]);
    $('#pwStrengthLabel').text(pw.length ? labels[score] : '');
  });

  /* ── 비밀번호 일치 확인 ── */
  $('#confirmPassword').on('input', function () {
    var match = $('#password').val() === $(this).val();
    $('#pwMatchMsg').toggle(!match && $(this).val().length > 0);
  });

  /* ── 폼 제출 유효성 검사 ── */
  $('#snsJoinForm').on('submit', function (e) {
    if (!$('#address').val()) {
      e.preventDefault();
      alert('주소를 입력해 주세요.');
      return;
    }
    // 비밀번호 일치 확인 추가
    if ($('#password').val() !== $('#confirmPassword').val()) {
      e.preventDefault();
      alert('비밀번호가 일치하지 않습니다.');
      $('#confirmPassword').focus();
      return;
    }
    if (!$('#agreed').is(':checked')) {
      e.preventDefault();
      alert('이용약관에 동의해 주세요.');
      return;
    }
    $('#snsJoinBtn').html('처리 중...').prop('disabled', true);
  });

});
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
