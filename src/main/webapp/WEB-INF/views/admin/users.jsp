<%-- /WEB-INF/views/admin/users.jsp — 회원 관리 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="회원 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>

<div class="admin-table-card">
  <div class="admin-table-header" style="flex-wrap:wrap;gap:.75rem">
    <span class="admin-table-title">회원 목록 (${not empty totalCount ? totalCount : 0}명)</span>
    <div style="display:flex;gap:.5rem;align-items:center">
      <a href="${ctx}/admin/excel/users" class="btn btn-secondary btn-sm">회원 엑셀 다운로드</a>
      <button class="btn btn-outline btn-sm" onclick="toggleUserImport()">회원 엑셀 업로드</button>
    </div>
  </div>

  <div id="userImportForm" style="display:none;align-items:center;gap:.5rem;padding:.75rem 1rem;background:var(--surface-alt,#f8f9fa);border-radius:.5rem;margin:.5rem 1rem">
    <span style="font-size:.875rem;font-weight:var(--fw-medium)">회원 엑셀 업로드</span>
    <input type="file" id="userFile" accept=".xlsx" class="form-input" style="max-width:260px">
    <button class="btn btn-primary btn-sm" onclick="importExcel('users')">가져오기</button>
  </div>

  <div id="userExcelGuide"
     style="display:none;margin:.25rem 1rem .75rem;padding:.875rem 1rem;
            background:var(--surface-alt,#f8f9fa);border-radius:.5rem;
            font-size:.8125rem;line-height:1.6;color:var(--fg)">
    <div style="font-weight:var(--fw-medium);margin-bottom:.5rem">
        <h3>회원 엑셀 업로드 안내</h3>
    </div>
    <table style="width:100%;border-collapse:collapse;font-size:.8rem">
        <thead>
            <tr style="background:var(--surface,#eee)">
                <th style="padding:.35rem .6rem;border:1px solid var(--border,#ddd);text-align:left">컬럼</th>
                <th style="padding:.35rem .6rem;border:1px solid var(--border,#ddd);text-align:center;width:5rem">수정 가능</th>
                <th style="padding:.35rem .6rem;border:1px solid var(--border,#ddd);text-align:left">수정 시 발생하는 일</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">user_id</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">X</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);color:var(--muted-fg)">식별자 — 변경 불가 (이 값으로 회원을 찾습니다)</td>
            </tr>
            <tr>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">이름 / 이메일</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">X</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);color:var(--muted-fg)">개인정보 — 엑셀 업로드 시 무시됩니다. (다운로드 시 마스킹 처리됨)</td>
            </tr>
            <tr>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">전화번호</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">O</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">회원 연락처가 즉시 변경됩니다.</td>
            </tr>
            <tr>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">주소</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">O</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">
                    주소가 변경됩니다.<br>
                    <span style="color:#0369a1;font-weight:500">ℹ 주소에 <b>"서울"</b>이 포함되면 등급이 <b>regular</b>로, 그 외는 <b>associate</b>로 자동 변경됩니다.</span>
                </td>
            </tr>
            <tr>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">role</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">O</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">guest / member / admin 중 하나. 관리자 권한 부여·회수에 주의하세요.</td>
            </tr>
            <tr>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">status</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">O</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">
                    active / dormant / suspended 변경 가능.<br>
                    <span style="color:#b45309;font-weight:500">⚠ <b>withdrawn</b> 설정 시: 대출 중인 도서가 없어야만 처리됩니다.</span>
                    <br>처리되면 예약 취소 → 관심도서 삭제 → 계정 비활성화(is_deleted=1)가 순서대로 실행됩니다.
                    <br>대출 중인 도서가 있으면 해당 행은 업데이트되지 않습니다.
                </td>
            </tr>
            <tr>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">grade</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">X</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);color:var(--muted-fg)">주소 기반으로 자동 결정 — 엑셀의 grade 값은 무시됩니다.</td>
            </tr>
            <tr>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">terms_agreed / privacy_agreed</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">O</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">true / false 값으로 동의 여부가 변경됩니다.</td>
            </tr>
            <tr style="background:var(--surface,#f3f3f3)">
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">현재대출수 / sns_provider</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">X</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);color:var(--muted-fg)">시스템이 자동 관리 — 엑셀 업로드 시 무시됩니다.</td>
            </tr>
            <tr style="background:var(--surface,#f3f3f3)">
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">삭제여부 / 가입일</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">X</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);color:var(--muted-fg)">변경 불가 — 엑셀 업로드 시 무시됩니다.</td>
            </tr>
        </tbody>
    </table>
    <div style="margin-top:.6rem;color:var(--muted-fg);font-size:.775rem">
        * 컬럼은 엑셀에 표시되지만 업로드 시 반영되지 않습니다. &nbsp;|&nbsp;
        * user_id(A열) 기준으로 해당 회원을 찾아 업데이트합니다.
    </div>
  </div>

  <div class="admin-toolbar">
    <select class="form-select" style="width:7rem" id="roleFilter" onchange="applyFilter()">
      <option value="">전체 역할</option>
      <option value="user"  ${param.role eq 'user'  ? 'selected':''}>일반회원</option>
      <option value="admin" ${param.role eq 'admin' ? 'selected':''}>관리자</option>
    </select>
    <select class="form-select" style="width:7rem" id="statusFilter" onchange="applyFilter()">
      <option value="">전체 상태</option>
      <option value="active"    ${param.status eq 'active'    ? 'selected':''}>정상</option>
      <option value="suspended" ${param.status eq 'suspended' ? 'selected':''}>정지</option>
      <option value="dormant"   ${param.status eq 'dormant'   ? 'selected':''}>휴면</option>
    </select>
    <input type="text" class="form-input admin-search-input" id="searchInput"
           placeholder="이름·이메일 검색" value="${fn:escapeXml(param.q)}">
    <button class="btn btn-secondary btn-sm" onclick="applyFilter()">검색</button>
  </div>

  <div class="table-wrap">
    <table class="data-table">
      <thead><tr>
        <th>이름</th><th>이메일</th><th>역할</th><th>상태</th>
        <th>현재대출</th><th>가입일</th><th>관리</th>
      </tr></thead>
      <tbody>
        <c:choose>
          <c:when test="${not empty userList}">
            <c:forEach var="u" items="${userList}">
              <tr>
                <td style="font-weight:var(--fw-medium)">${fn:escapeXml(u.name)}
                <input type="hidden"
                       id="real-name-${u.userId}"
                       value="${u.name}">
                </td>
                <td style="color:var(--muted-fg)">${fn:escapeXml(u.email)}</td>
                <td>
                  <c:choose>
                    <c:when test="${u.role eq 'admin'}"><span class="badge badge-primary">관리자</span></c:when>
                    <c:otherwise><span class="badge badge-secondary">일반</span></c:otherwise>
                  </c:choose>
                </td>
                <td>
                  <c:choose>
                    <c:when test="${u.status eq 'active'}">   <span class="badge badge-available">정상</span></c:when>
                    <c:when test="${u.status eq 'suspended'}"><span class="badge badge-danger">정지</span></c:when>
                    <c:when test="${u.status eq 'dormant'}">  <span class="badge badge-secondary">휴면</span></c:when>
                    <c:otherwise><span class="badge badge-secondary">${fn:escapeXml(u.status)}</span></c:otherwise>
                  </c:choose>
                </td>
                <td>${not empty u.currentLoanCount ? u.currentLoanCount : 0}</td>
                <td style="color:var(--muted-fg)">${u.createdAt}</td>
                <td>
                  <div style="display:flex;gap:.25rem;flex-wrap:wrap">
                    <button class="btn btn-outline btn-xs btn-edit-toggle"
                            onclick="toggleEdit('${u.userId}', this)">수정</button>
                    <c:if test="${u.status ne 'active'}">
                      <button class="btn btn-outline btn-xs" onclick="changeStatus('${u.userId}','active')">활성화</button>
                    </c:if>
                    <c:if test="${u.status ne 'suspended'}">
                      <button class="btn btn-outline btn-xs" style="color:var(--danger,#e11d48)" onclick="changeStatus('${u.userId}','suspended')">정지</button>
                    </c:if>
                    <c:if test="${u.status ne 'dormant'}">
                      <button class="btn btn-outline btn-xs" onclick="changeStatus('${u.userId}','dormant')">휴면</button>
                    </c:if>
                    <button class="btn btn-outline btn-xs" style="color:var(--danger,#e11d48)"
                            onclick="withdrawUser('${u.userId}')">강제탈퇴</button>
                  </div>
                </td>
              </tr>
               <%-- 인라인 수정 행 --%>
                <tr id="edit-${u.userId}" style="display:none">
                  <td colspan="7" style="padding:0">
                    <div style="padding:1.25rem 1.5rem;background:var(--secondary);border-bottom:1px solid var(--border)">
                      <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:1rem;margin-bottom:1rem">

                        <div class="form-group" style="margin:0">
                          <label class="form-label">이름</label>
                          <input type="text" class="form-input" id="edit-name-${u.userId}" value="${u.realName}">
                        </div>

                        <div class="form-group" style="margin:0">
                          <label class="form-label">전화번호</label>
                          <input type="text" class="form-input" id="edit-phone-${u.userId}" value="${u.realPhone}">
                        </div>

                        <div class="form-group" style="margin:0">
                          <label class="form-label">이메일</label>
                          <input type="email" class="form-input" id="edit-email-${u.userId}"
                                 value="${u.realEmail}" readonly
                                 style="background:var(--secondary);cursor:not-allowed">
                        </div>

                        <%-- 주소 — 전체 너비 --%>
                        <div class="form-group" style="margin:0;grid-column:span 3">
                          <label class="form-label">주소</label>
                          <div class="input-group">
                            <input type="text" class="form-input" id="edit-address-${u.userId}"
                                   value="${u.address}" readonly placeholder="주소 검색 버튼을 눌러주세요">
                            <button type="button" class="btn btn-secondary btn-sm"
                                    onclick="execAdminPostcode('${u.userId}')"
                                    style="white-space:nowrap;flex-shrink:0">주소찾기</button>
                          </div>
                          <input type="text" class="form-input" id="edit-address2-${u.userId}"
                                 placeholder="상세주소 (동/호수 등)" style="margin-top:.5rem">
                        </div>

                        <div class="form-group" style="margin:0">
                          <label class="form-label">역할</label>
                          <select class="form-select" id="edit-role-${u.userId}">
                            <option value="guest"  ${u.role eq 'guest'  ? 'selected' : ''}>guest</option>
                            <option value="member" ${u.role eq 'member' ? 'selected' : ''}>member</option>
                            <option value="admin"  ${u.role eq 'admin'  ? 'selected' : ''}>admin</option>
                          </select>
                        </div>

                        <div class="form-group" style="margin:0">
                          <label class="form-label">상태</label>
                          <select class="form-select" id="edit-status-${u.userId}">
                            <option value="active"    ${u.status eq 'active'    ? 'selected' : ''}>정상</option>
                            <option value="dormant"   ${u.status eq 'dormant'   ? 'selected' : ''}>휴면</option>
                            <option value="suspended" ${u.status eq 'suspended' ? 'selected' : ''}>정지</option>
                          </select>
                        </div>

                        <div class="form-group" style="margin:0">
                          <label class="form-label">등급</label>
                          <select class="form-select" id="edit-grade-${u.userId}">
                            <option value="associate" ${u.grade eq 'associate' ? 'selected' : ''}>준회원</option>
                            <option value="regular"   ${u.grade eq 'regular'   ? 'selected' : ''}>정회원</option>
                          </select>
                        </div>

                      </div>
                      <div style="display:flex;gap:.5rem;justify-content:flex-end">
                        <button class="btn btn-primary btn-sm" onclick="saveUser('${u.userId}')">저장</button>
                        <button class="btn btn-ghost btn-sm" onclick="toggleEdit('${u.userId}')">취소</button>
                      </div>
                    </div>
                  </td>
                </tr>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <tr><td colspan="7" style="text-align:center;padding:3rem;color:var(--muted-fg)">회원이 없습니다.</td></tr>
          </c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>

  <%-- 페이지네이션 --%>
  <c:if test="${totalPages > 1}">
    <div class="pagination" style="padding:1rem;display:flex;justify-content:center;gap:.25rem">
      <c:if test="${currentPage > 1}">
        <a href="?q=${fn:escapeXml(param.q)}&role=${fn:escapeXml(param.role)}&status=${fn:escapeXml(param.status)}&page=${currentPage-1}"
           class="btn btn-outline btn-sm">이전</a>
      </c:if>
      <c:forEach var="p" begin="1" end="${totalPages}">
        <a href="?q=${fn:escapeXml(param.q)}&role=${fn:escapeXml(param.role)}&status=${fn:escapeXml(param.status)}&page=${p}"
           class="btn btn-sm ${p eq currentPage ? 'btn-primary' : 'btn-outline'}">${p}</a>
      </c:forEach>
      <c:if test="${currentPage < totalPages}">
        <a href="?q=${fn:escapeXml(param.q)}&role=${fn:escapeXml(param.role)}&status=${fn:escapeXml(param.status)}&page=${currentPage+1}"
           class="btn btn-outline btn-sm">다음</a>
      </c:if>
    </div>
  </c:if>
</div>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script src="//t1.kakaocdn.net/mapjsapi/bundle/postcode/prod/postcode.v2.js"></script>
<script>
var CTX = '${ctx}';

function toggleEdit(userId, btn) {
  var $edit = $('#edit-' + userId);
  var isOpen = $edit.is(':visible');
  // 전부 닫기
  $('[id^="edit-"]').css('display', 'none');
  $('.btn-edit-toggle').text('수정');
  if (!isOpen) {
    $edit.css('display', 'table-row');
    $edit.find('input, select').css('display', '');
    if (btn) $(btn).text('닫기');
  }
}

function execAdminPostcode(userId) {
  new kakao.Postcode({
    oncomplete: function(data) {
      $('#edit-address-' + userId).val(data.address);
      $('#edit-address2-' + userId).focus();
    }
  }).open();
}

function saveUser(userId) {
  var address = $('#edit-address-' + userId).val();
  var address2 = $('#edit-address2-' + userId).val();
  var fullAddress = address2 ? address + ' ' + address2 : address;

  var data = {
    name:    $('#edit-name-'   + userId).val(),
    phone:   $('#edit-phone-'  + userId).val(),
    address: fullAddress,
    role:    $('#edit-role-'   + userId).val(),
    status:  $('#edit-status-' + userId).val(),
    grade:   $('#edit-grade-'  + userId).val()
  };
  $.ajax({
    url: CTX + '/admin/users/' + userId,
    type: 'POST',
    contentType: 'application/json',
    data: JSON.stringify(data)
  })
  .done(function () { alert('수정되었습니다.'); location.reload(); })
  .fail(function () { alert('수정에 실패했습니다.'); });
}

function applyFilter() {
  var u = new URL(location.href);
  u.searchParams.set('q', $('#searchInput').val());
  u.searchParams.set('role', $('#roleFilter').val());
  u.searchParams.set('status', $('#statusFilter').val());
  u.searchParams.set('page', '1');
  location.href = u;
}

function changeStatus(userId, status) {
  if (!confirm('상태를 [' + statusLabel(status) + ']으로 변경하시겠습니까?')) return;
    $.post(CTX + '/admin/users/' + userId + '/status', { status: status })
        .done(function(res) {
            if (res.success) { Toast.success(res.message); location.reload(); }
            else             { Toast.error(res.message); }
        })
        .fail(function() { Toast.error('처리에 실패했습니다.'); });
}

function withdrawUser(userId) {
  if (!confirm('강제탈퇴 처리하시겠습니까? 이 작업은 되돌릴 수 없습니다.')) return;
    $.post(CTX + '/admin/users/' + userId + '/status', { status: 'withdrawn' })
        .done(function(res) {
            if (res.success) { Toast.success(res.message); location.reload(); }
            else             { Toast.error(res.message); }  // 대출 중 차단 메시지 표시
        })
        .fail(function() { Toast.error('처리에 실패했습니다.'); });
}

function statusLabel(s) {
  return {active:'정상', suspended:'정지', dormant:'휴면', withdrawn:'강제탈퇴'}[s] || s;
}

function importExcel(type) {
  var fileInput = document.getElementById(type === 'users' ? 'userFile' : 'bookFile');
  if (!fileInput.files.length) { Toast.error('파일을 선택해주세요.'); return; }
  var fd = new FormData();
  fd.append('file', fileInput.files[0]);
  $.ajax({
    url: CTX + '/admin/excel/import/' + type,
    method: 'POST',
    data: fd,
    processData: false,
    contentType: false
  }).done(function(res) {
    if (res.success) { Toast.success(res.message); location.reload(); }
    else { Toast.error(res.message); }
  }).fail(function() { Toast.error('업로드에 실패했습니다.'); });
}

function toggleUserImport() {
    var form  = document.getElementById('userImportForm');
    var guide = document.getElementById('userExcelGuide');
    var show  = form.style.display === 'none' ? 'flex' : 'none';
    form.style.display  = show;
    guide.style.display = show === 'flex' ? 'block' : 'none';
}

$('#searchInput').on('keydown', function(e) { if (e.key === 'Enter') applyFilter(); });
</script>
<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>