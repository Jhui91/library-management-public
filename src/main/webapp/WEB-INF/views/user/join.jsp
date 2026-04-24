<%-- /WEB-INF/views/user/join.jsp — 회원가입 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="회원가입" scope="request"/>
<c:set var="pageCss"   value="auth.css"  scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="join-wrap">
  <div class="auth-card">

    <%-- 상단 아이콘 + 타이틀 --%>
    <div class="join-top">
      <div class="join-icon">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8"
             stroke-linecap="round" stroke-linejoin="round">
          <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/>
          <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/>
        </svg>
      </div>
      <h1 class="join-title">회원가입</h1>
      <p class="join-desc">도서관 서비스 이용을 위한 계정을 만드세요</p>
    </div>

    <%-- 카드 --%>
    <div class="card">
      <div class="card-header">
        <h2 class="card-title">기본 정보 입력</h2>
        <p class="card-desc">회원 필수 정보를 입력해 주세요 (<span class="form-required">*</span> 필수)</p>
      </div>

      <c:if test="${not empty errorMsg}">
        <div class="alert alert-danger" style="margin:1rem 1.5rem 0">
          <svg class="alert-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
          ${fn:escapeXml(errorMsg)}
        </div>
      </c:if>

      <div class="card-body">
        <form action="${ctx}/user/joinok" method="post" id="joinForm" autocomplete="off">

          <%-- 이름 --%>
          <div class="form-group">
            <label class="form-label" for="name">이름 <span class="form-required">*</span></label>
            <input type="text" id="name" name="name" class="form-input"
                   placeholder="홍길동" maxlength="30" required
                   value="${fn:escapeXml(param.name)}">
          </div>

          <%-- 주소 — input-group으로 버튼과 묶기 --%>
          <div class="form-group">
            <label class="form-label" for="address">주소 <span class="form-required">*</span></label>
            <div class="input-group">
              <input type="text" id="address" name="address" class="form-input"
                     placeholder="주소 검색 버튼을 눌러주세요" readonly required
                     value="${fn:escapeXml(param.address)}">
              <button type="button" class="btn btn-secondary btn-sm" onclick="execDaumPostcode()"
                      style="white-space:nowrap;flex-shrink:0">주소찾기</button>
            </div>
            <input type="text" id="address2" name="address2" class="form-input"
                   placeholder="상세주소 (동/호수 등)" style="margin-top:.5rem"
                   value="${fn:escapeXml(param.address2)}">
          </div>

          <%-- 이메일 --%>
          <div class="form-group">
            <label class="form-label" for="email">이메일 <span class="form-required">*</span></label>
            <div class="input-group">
              <input type="email" id="email" name="email" class="form-input"
                     placeholder="example@library.com" required autocomplete="email"
                     value="${fn:escapeXml(param.email)}">
              <button type="button" class="btn btn-secondary btn-sm" id="sendCodeBtn"
                      style="white-space:nowrap;flex-shrink:0">인증코드 발송</button>
            </div>
            <span id="sendCodeResult" style="display:none"></span>
          </div>

          <%-- 인증코드 확인 (발송 후 표시) --%>
          <div class="form-group" id="verifyCodeGroup" style="display:none">
            <label class="form-label" for="verifyCode">인증코드 <span class="form-required">*</span></label>
            <div class="input-group">
              <input type="text" id="verifyCode" class="form-input"
                     placeholder="6자리 인증코드 입력" maxlength="6">
              <button type="button" class="btn btn-secondary btn-sm" id="verifyCodeBtn"
                      style="white-space:nowrap;flex-shrink:0">인증 확인</button>
            </div>
            <span id="verifyCodeResult" style="display:none"></span>
            <%-- 남은 시간 표시 --%>
            <span id="codeTimer" style="font-size:.75rem;color:var(--destructive);margin-top:.25rem;display:none"></span>
          </div>

          <%-- 비밀번호 --%>
          <div class="form-group">
            <label class="form-label" for="password">비밀번호 <span class="form-required">*</span></label>
            <div class="pw-input-wrap">
              <input type="password" id="password" name="passwordHash" class="form-input"
                     placeholder="8자 이상, 영문+숫자+특수문자 조합"
                     minlength="8" required autocomplete="new-password">
              <button type="button" class="pw-toggle-btn" data-target="password">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg>
              </button>
            </div>
            <div class="pw-strength-wrap">
              <div class="pw-strength-bar"><div class="pw-strength-fill" id="pwStrengthFill"></div></div>
              <span class="pw-strength-label" id="pwStrengthLabel"></span>
            </div>
          </div>

          <%-- 비밀번호 확인 — name 없음: 서버로 전송 안 됨 --%>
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

          <%-- 전화번호 --%>
          <div class="form-group">
            <label class="form-label" for="phone">전화번호</label>
            <input type="tel" id="phone" name="phone" class="form-input"
                   placeholder="010-0000-0000" maxlength="13" required
                   value="${fn:escapeXml(param.phone)}">
            <span class="form-hint">카카오·네이버 로그인 연동 시 기존 회원 확인에 사용됩니다.</span>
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
              <input type="checkbox" id="agreed" name="agreed" required>
              <span class="form-check-label">
                서비스 이용약관 및 개인정보 처리방침에 동의합니다 <span class="form-required">*</span>
              </span>
            </label>
          </div>

          <button type="submit" class="btn btn-primary login-submit-btn" id="joinBtn">
            <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"
                 stroke-linecap="round" stroke-linejoin="round" style="margin-right:.375rem">
              <path d="M16 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/>
              <circle cx="8.5" cy="7" r="4"/>
              <line x1="20" y1="8" x2="20" y2="14"/>
              <line x1="23" y1="11" x2="17" y2="11"/>
            </svg>
            회원가입
          </button>

        </form>

        <div class="auth-links">
          이미 계정이 있으신가요?
          <a href="${ctx}/user/login">로그인</a>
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
        $('#address2').focus(); // 상세주소로 포커스 이동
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
    if (pw.length >= 8)          score++;
    if (/[A-Za-z]/.test(pw))    score++;
    if (/[0-9]/.test(pw))       score++;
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

  /* ── 이메일 인증코드 발송 ── */
  var emailVerified = false;
  var timerInterval = null;

  $('#sendCodeBtn').on('click', function () {
    var email = ($('#email').val() || '').trim();
    if (!email || !email.includes('@')) {
      alert('올바른 이메일을 입력해 주세요.');
      return;
    }
    $('#sendCodeBtn').text('발송 중...').prop('disabled', true);
    $.post('${ctx}/user/send-email-code', { email: email })
      .done(function (r) {
        if (r.success) {
          $('#sendCodeResult').removeClass('email-check-badge ok err')
            .addClass('email-check-badge ok')
            .html('✓ 인증코드가 발송되었습니다. 이메일을 확인해 주세요.')
            .show();
          $('#verifyCodeGroup').show();
          startTimer(300); // 5분 카운트다운
        } else {
          $('#sendCodeResult').removeClass('email-check-badge ok err')
            .addClass('email-check-badge err')
            .html('✗ ' + r.message).show();
        }
        $('#sendCodeBtn').text('재발송').prop('disabled', false);
      })
      .fail(function () {
        alert('발송 중 오류가 발생했습니다.');
        $('#sendCodeBtn').text('인증코드 발송').prop('disabled', false);
      });
  });

  /* ── 인증코드 확인 ── */
  $('#verifyCodeBtn').on('click', function () {
    var email = ($('#email').val() || '').trim();
    var code  = ($('#verifyCode').val() || '').trim();

    if (!code || code.length !== 6) {
      alert('6자리 인증코드를 입력해 주세요.');
      return;
    }
    $('#verifyCodeBtn').text('확인 중...').prop('disabled', true);
    $.post('${ctx}/user/verify-email-code', { email: email, code: code })
      .done(function (r) {
        if (r.success) {
          emailVerified = true;
          clearInterval(timerInterval);
          $('#codeTimer').hide();
          $('#verifyCodeResult').removeClass('email-check-badge ok err')
            .addClass('email-check-badge ok')
            .html('✓ 이메일 인증이 완료되었습니다.').show();
          $('#verifyCodeBtn').text('인증완료').prop('disabled', true);
          $('#sendCodeBtn').prop('disabled', true);
          $('#email').prop('readonly', true);
        } else {
          $('#verifyCodeResult').removeClass('email-check-badge ok err')
            .addClass('email-check-badge err')
            .html('✗ ' + r.message).show();
          $('#verifyCodeBtn').text('인증 확인').prop('disabled', false);
        }
      })
      .fail(function () {
        alert('인증 확인 중 오류가 발생했습니다.');
        $('#verifyCodeBtn').text('인증 확인').prop('disabled', false);
      });
  });

  /* ── 이메일 변경 시 초기화 ── */
  $('#email').on('input', function () {
    emailVerified = false;
    clearInterval(timerInterval);
    $('#sendCodeResult, #verifyCodeResult').hide().html('');
    $('#verifyCodeGroup').hide();
    $('#verifyCode').val('');
    $('#codeTimer').hide();
    $('#sendCodeBtn').text('인증코드 발송').prop('disabled', false);
    $('#verifyCodeBtn').text('인증 확인').prop('disabled', false);
    $('#email').prop('readonly', false);
  });

  /* ── 5분 카운트다운 타이머 ── */
  function startTimer(seconds) {
    clearInterval(timerInterval);
    $('#codeTimer').show();
    var remaining = seconds;
    timerInterval = setInterval(function () {
      var min = String(Math.floor(remaining / 60)).padStart(2, '0');
      var sec = String(remaining % 60).padStart(2, '0');
      $('#codeTimer').text('남은 시간: ' + min + ':' + sec);
      remaining--;
      if (remaining < 0) {
        clearInterval(timerInterval);
        $('#codeTimer').text('인증 시간이 만료되었습니다. 재발송해 주세요.');
        emailVerified = false;
      }
    }, 1000);
  }

  /* ── 전화번호 하이픈 자동 입력 ── */
  $('#phone').on('input', function () {
    var v = $(this).val().replace(/[^0-9]/g, '');
    if (v.length <= 3)      $(this).val(v);
    else if (v.length <= 7) $(this).val(v.slice(0,3) + '-' + v.slice(3));
    else                    $(this).val(v.slice(0,3) + '-' + v.slice(3,7) + '-' + v.slice(7,11));
  });

  /* ── 폼 제출 유효성 검사 ── */
  // 이메일 인증 확인
  $('#joinForm').on('submit', function (e) {
    if (!emailVerified) {
      e.preventDefault();
      alert('이메일 인증을 완료해 주세요.');
      return;
    }
    // 비밀번호 일치
    if ($('#password').val() !== $('#confirmPassword').val()) {
      e.preventDefault();
      alert('비밀번호가 일치하지 않습니다.');
      $('#confirmPassword').focus();
      return;
    }
    // 전화번호 확인
    if (!$('#phone').val()) {
        e.preventDefault();
        alert('전화번호를 입력해 주세요.');
        $('#phone').focus();
        return;
    }
    // 약관 동의
    if (!$('#agreed').is(':checked')) {
      e.preventDefault();
      alert('이용약관에 동의해 주세요.');
      return;
    }
    // 제출 중 버튼 비활성화 (중복 제출 방지)
    $('#joinBtn').html('가입 중...').prop('disabled', true);
  });

});
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
