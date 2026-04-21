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
      <button class="btn btn-outline btn-sm" onclick="document.getElementById('userImportForm').style.display=document.getElementById('userImportForm').style.display==='none'?'flex':'none'">회원 엑셀 업로드</button>
    </div>
  </div>

  <div id="userImportForm" style="display:none;align-items:center;gap:.5rem;padding:.75rem 1rem;background:var(--surface-alt,#f8f9fa);border-radius:.5rem;margin:.5rem 1rem">
    <span style="font-size:.875rem;font-weight:var(--fw-medium)">회원 엑셀 업로드</span>
    <input type="file" id="userFile" accept=".xlsx" class="form-input" style="max-width:260px">
    <button class="btn btn-primary btn-sm" onclick="importExcel('users')">가져오기</button>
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
                <td style="font-weight:var(--fw-medium)">${fn:escapeXml(u.name)}</td>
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

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
var CTX = '${ctx}';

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
  $.post(CTX + '/admin/users/' + userId + '/status', {status: status})
    .done(function() { Toast.success('변경되었습니다.'); location.reload(); })
    .fail(function() { Toast.error('처리에 실패했습니다.'); });
}

function withdrawUser(userId) {
  if (!confirm('강제탈퇴 처리하시겠습니까? 이 작업은 되돌릴 수 없습니다.')) return;
  $.post(CTX + '/admin/users/' + userId + '/status', {status: 'withdrawn'})
    .done(function() { Toast.success('탈퇴 처리되었습니다.'); location.reload(); })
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

$('#searchInput').on('keydown', function(e) { if (e.key === 'Enter') applyFilter(); });
</script>
<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>