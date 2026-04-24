<%-- /WEB-INF/views/mypage/profile.jsp — 정보수정 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="정보수정" scope="request"/>
<c:set var="pageCss"   value="mypage.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx"  value="${pageContext.request.contextPath}"/>
<c:set var="user" value="${sessionScope.uvo}"/>
<%--<c:if test="${empty sessionScope.loginUser}"><c:redirect url="/login"/></c:if>--%>

<div class="my-layout">
  <%@ include file="/WEB-INF/views/mypage/_sidebar.jsp" %>

  <div class="my-content">
    <div class="card">

      <%-- ────────────────────────────────────
           프로필 헤더 (피그마: 아바타 좌측 + 정보 우측)
           ──────────────────────────────────── --%>
      <div style="display:flex;align-items:center;gap:1.5rem;padding:2rem 2rem 1.5rem;border-bottom:1px solid var(--border)">

        <%-- 아바타 원형 + 등급 라벨 --%>
        <div style="display:flex;flex-direction:column;align-items:center;gap:.375rem;flex-shrink:0">
          <div style="width:5rem;height:5rem;border-radius:50%;background:var(--primary);color:#fff;
                      display:flex;align-items:center;justify-content:center;
                      font-size:1.875rem;font-weight:var(--fw-bold)">
            ${not empty user ? fn:substring(user.name,0,1) : '홍'}
          </div>
          <span style="font-size:.75rem;color:var(--muted-fg);font-weight:var(--fw-medium)">${user.grade eq 'regular' ? '정회원' : '준회원'}</span>
        </div>

        <%-- 이름 / 이메일 / 뱃지+가입일 / 대출 정보 --%>
        <div style="flex:1;min-width:0">
          <p style="font-size:1.375rem;font-weight:var(--fw-bold);margin-bottom:.25rem">
            ${not empty user ? fn:escapeXml(user.name) : '홍길동'}
          </p>
          <p style="font-size:.9375rem;color:var(--muted-fg);margin-bottom:.75rem">
            ${not empty user ? fn:escapeXml(user.email) : 'user@test.com'}
          </p>
          <div style="display:flex;align-items:center;gap:.75rem;flex-wrap:wrap;margin-bottom:.75rem">
            <span class="badge badge-primary" style="font-size:.75rem;padding:.1875rem .75rem">${user.role eq 'admin' ? '관리자' : '일반회원'}</span>
            <span style="font-size:.875rem;color:var(--muted-fg)">
              가입일: ${not empty user.createdAt ? user.createdAt : '2024-01-15'}
            </span>
          </div>
          <div style="display:flex;align-items:center;gap:1.5rem;flex-wrap:wrap;font-size:.875rem;color:var(--muted-fg)">
            <span style="display:flex;align-items:center;gap:.375rem">
              <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
              대출 가능: <strong style="color:var(--fg)">${user.grade eq 'regular' ? 5-user.currentLoanCount : 3-user.currentLoanCount}권 / ${user.grade eq 'regular' ? '5' : '3'}권</strong>
            </span>
            <span style="display:flex;align-items:center;gap:.375rem">
              <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
              대출 기간: <strong style="color:var(--fg)">${user.grade eq 'regular' ? '14' : '7'}일</strong>
            </span>
          </div>
        </div>
      </div>

      <%-- ────────────────────────────────────
           비밀번호 확인 단계 (step-verify)
           ──────────────────────────────────── --%>
          <%-- 안내 문구 (피그마: 중앙 굵은 텍스트) --%>
      <div id="step-verify">
        <div style="padding:3rem 2rem;display:flex;flex-direction:column;align-items:center">

          <p style="font-size:1rem;font-weight:var(--fw-semibold);color:var(--fg);margin-bottom:2rem;text-align:center">
            정보수정을 위해 비밀번호를 입력하여 계속하세요.
          </p>

          <%-- 비밀번호 확인 라벨 + 인풋 가로 배치 (피그마 그대로) --%>
          <div style="display:flex;align-items:center;gap:1rem;width:100%;max-width:28rem">
            <label for="verifyPw"
                   style="font-size:.9375rem;font-weight:var(--fw-medium);color:var(--fg);
                          white-space:nowrap;flex-shrink:0;min-width:6rem;text-align:right">
              비밀번호 확인
            </label>
            <div style="flex:1;position:relative">
              <input type="password" id="verifyPw" class="form-input"
                     placeholder="" autocomplete="current-password"
                     style="padding-right:5.5rem">
              <button type="button" id="verifyBtn" class="btn btn-primary btn-sm"
                      style="position:absolute;right:.25rem;top:50%;transform:translateY(-50%);
                             height:2rem;padding:0 .875rem;font-size:.8125rem">
                확인
              </button>
            </div>
          </div>

          <%-- 오류 메시지 --%>
          <p id="verifyErr"
             style="display:none;margin-top:.625rem;font-size:.8125rem;color:var(--destructive);
                    text-align:center;width:100%;max-width:28rem;padding-left:7rem"></p>

          <%-- 비밀번호 기억 못하는 경우 링크 (피그마: 우측 정렬) --%>
          <div style="width:100%;max-width:28rem;text-align:right;padding-left:7rem;margin-top:.5rem">
            <a href="${ctx}/user/find/password"
               style="font-size:.8125rem;color:var(--primary);text-decoration:underline;
                      text-underline-offset:2px">
              비밀번호가 기억나지 않으시나요?
            </a>
          </div>
        </div>
      </div>

      <%-- ────────────────────────────────────
           정보 수정 폼 (step-edit, 확인 후 노출)
           ──────────────────────────────────── --%>
      <div id="step-edit" style="display:none">
        <div style="padding:1.5rem 2rem 2rem">

          <c:if test="${not empty successMsg}">
            <div class="alert alert-success" style="margin-bottom:1.25rem">✓ ${successMsg}</div>
          </c:if>
          <c:if test="${not empty errorMsg}">
            <div class="alert alert-danger" style="margin-bottom:1.25rem">⚠ ${errorMsg}</div>
          </c:if>

          <form action="${ctx}/mypage/profile" method="post" id="profileForm">

            <div class="form-group">
              <label class="form-label" for="name">이름 <span class="form-required">*</span></label>
              <input type="text" id="name" name="name" class="form-input"
                     value="${fn:escapeXml(user.name)}" required maxlength="30">
            </div>

            <div class="form-group">
              <label class="form-label" for="email">이메일</label>
              <input type="email" id="email" class="form-input"
                     value="${fn:escapeXml(user.email)}" readonly
                     style="background:var(--secondary);cursor:not-allowed">
              <span class="form-hint">이메일은 변경할 수 없습니다.</span>
            </div>

            <div class="form-group">
              <label class="form-label" for="phone">전화번호</label>
              <input type="tel" id="phone" name="phone" class="form-input"
                     value="${fn:escapeXml(user.phone)}" placeholder="010-0000-0000" maxlength="13">
            </div>

            <div class="form-group">
              <label class="form-label" for="address">주소</label>
              <div class="input-group">
                <input type="text" id="address" name="address" class="form-input"
                       value="${fn:escapeXml(user.address)}"
                       placeholder="주소 검색 버튼을 눌러주세요" readonly>
                <button type="button" class="btn btn-secondary btn-sm" onclick="execDaumPostcode()"
                        style="white-space:nowrap;flex-shrink:0">주소찾기</button>
              </div>
              <input type="text" id="address2" name="address2" class="form-input"
                     placeholder="상세주소 (동/호수 등)" style="margin-top:.5rem">
            </div>

            <div class="divider-or">비밀번호 변경</div>

            <div class="form-group">
              <label class="form-label" for="newPw">새 비밀번호</label>
              <input type="password" id="newPw" name="newPassword" class="form-input"
                     placeholder="변경할 경우 입력" minlength="8" autocomplete="new-password">
              <span class="form-hint">8자 이상, 영문+숫자+특수문자 조합</span>
            </div>

            <div class="form-group">
              <label class="form-label" for="confirmPw">새 비밀번호 확인</label>
              <input type="password" id="confirmPw" name="confirmPassword" class="form-input"
                     placeholder="새 비밀번호 재입력" autocomplete="new-password">
              <span class="form-hint is-error" id="pwMatchMsg"
                    style="display:none">비밀번호가 일치하지 않습니다.</span>
            </div>

            <div style="display:flex;gap:.625rem;margin-top:1.5rem">
              <button type="submit" class="btn btn-primary" style="flex:1">저장</button>
              <button type="button" class="btn btn-ghost" onclick="history.back()">취소</button>
            </div>
          </form>

          <div class="divider"></div>
          <div style="text-align:center">
            <button class="btn btn-ghost btn-sm" style="color:var(--destructive)"
                    id="withdrawBtn">회원 탈퇴</button>
          </div>

        </div>
      </div>

    </div>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<%-- 카카오 우편번호 --%>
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
  /* ── 수정 성공 알림 ── */
  <c:if test="${not empty successMsg}">
    alert('${successMsg}');
  </c:if>
  <c:if test="${not empty errorMsg}">
    alert('${errorMsg}');
  </c:if>

  /* 비밀번호 확인 */
function doVerify() {
  var pw = $('#verifyPw').val();
  if (!pw) {
    $('#verifyErr').text('비밀번호를 입력해 주세요.').show();
    return;
  }

  $('#verifyErr').hide();
  $.ajax({
    url: '${ctx}/mypage/verify',
    type: 'POST',
    contentType: 'application/json',
    data: JSON.stringify({ password: pw }),  // JSON 형태로 변환
    success: function () {
      $('#step-verify').slideUp(200, function () {
        $('#step-edit').slideDown(200);
      });
    },
    error: function (xhr) {
      $('#verifyErr').text(
        xhr.responseJSON?.message || '비밀번호가 올바르지 않습니다.'
      ).show();
    }
  });
}
  $('#verifyBtn').on('click', doVerify);
  $('#verifyPw').on('keydown', function (e) {
    if (e.key === 'Enter') { e.preventDefault(); doVerify(); }
  });

  /* 새 비밀번호 일치 확인 */
  $('#confirmPw').on('input', function () {
    var match = $('#newPw').val() === $(this).val();
    $('#pwMatchMsg').toggle(!match && $(this).val().length > 0);
  });

  /* 폼 제출 */
  $('#profileForm').on('submit', function (e) {
    if ($('#newPw').val() && $('#newPw').val() !== $('#confirmPw').val()) {
      e.preventDefault();
      Toast.error('새 비밀번호가 일치하지 않습니다.');
    }
    // 주소 변경 시 grade 변경 알림
    var newAddress = $('#address').val();
    var currentGrade = '${user.grade}';
    if (newAddress) {
        var newGrade = newAddress.includes('서울') ? 'regular' : 'associate';
        if (newGrade !== currentGrade) {
            var gradeMsg = newGrade === 'regular'
                ? '주소가 서울로 변경되어 정회원으로 변경됩니다.\n대출 가능 권수: 5권, 대출 기간: 14일'
                : '주소가 서울 외 지역으로 변경되어 준회원으로 변경됩니다.\n대출 가능 권수: 3권, 대출 기간: 7일';
            if (!confirm(gradeMsg + '\n\n계속 진행하시겠습니까?')) {
                e.preventDefault();
                return;
            }
        }
    }
  });

  /* 회원 탈퇴 */
  $('#withdrawBtn').on('click', function () {
      if (confirm('정말로 탈퇴하시겠습니까?\n모든 데이터가 삭제되며 복구할 수 없습니다.')) {
          $.ajax({ url: '${ctx}/mypage/profile', type: 'DELETE' })
              .done(function (r) {
                  alert(r.message);
                  location.href = '${ctx}/';
              })
              .fail(function (xhr) {
                  alert((xhr.responseJSON && xhr.responseJSON.message)
                      ? xhr.responseJSON.message
                      : '처리에 실패했습니다.');
              });
      }
  });

  /* 전화번호 자동 하이픈 */
  $('#phone').on('input', function () {
    var v = $(this).val().replace(/[^0-9]/g, '');
    if      (v.length <= 3)  $(this).val(v);
    else if (v.length <= 7)  $(this).val(v.slice(0,3)+'-'+v.slice(3));
    else                     $(this).val(v.slice(0,3)+'-'+v.slice(3,7)+'-'+v.slice(7,11));
  });

});
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
