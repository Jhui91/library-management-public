<%-- /WEB-INF/views/admin/loans.jsp — 대출/반납 관리 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="대출/반납 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<%-- 통계 카드 4개 --%>
<div style="display:grid;grid-template-columns:repeat(2,1fr);gap:1rem;margin-bottom:1.5rem">
  <style>@media(min-width:768px){.loan-stats{grid-template-columns:repeat(4,1fr)!important}}</style>
  <div style="display:grid;grid-template-columns:repeat(2,1fr);gap:1rem;margin-bottom:0;grid-column:1/-1" class="loan-stats">
    <div class="admin-stat-card"><div class="admin-stat-header"><span class="admin-stat-label">전체</span></div><div class="admin-stat-value">${not empty stats.total ? stats.total : 0}</div></div>
    <div class="admin-stat-card"><div class="admin-stat-header"><span class="admin-stat-label" style="color:#92400e">신청 대기</span></div><div class="admin-stat-value" style="color:#d97706">${not empty stats.pending ? stats.pending : 0}</div></div>
    <div class="admin-stat-card"><div class="admin-stat-header"><span class="admin-stat-label" style="color:#166534">대출 중</span></div><div class="admin-stat-value" style="color:var(--success)">${not empty stats.active ? stats.active : 0}</div></div>
    <div class="admin-stat-card"><div class="admin-stat-header"><span class="admin-stat-label" style="color:#991b1b">연체 중</span></div><div class="admin-stat-value" style="color:var(--destructive)">${not empty stats.overdue ? stats.overdue : 0}</div></div>
  </div>
</div>

<%-- 검색 --%>
<div class="admin-table-card" style="margin-bottom:1.25rem">
  <div class="admin-toolbar">
    <select class="form-select" style="width:7rem" id="statusFilter" onchange="applyFilter()">
      <option value="">전체</option>
      <option value="active"   ${param.status eq 'active'   ? 'selected':''}>대출 중</option>
      <option value="overdue"  ${param.status eq 'overdue'  ? 'selected':''}>연체</option>
      <option value="returned" ${param.status eq 'returned' ? 'selected':''}>반납 완료</option>
    </select>
    <input type="text" class="form-input admin-search-input" id="searchInput"
           placeholder="회원명·도서명·ISBN" value="${fn:escapeXml(param.q)}">
    <button class="btn btn-secondary btn-sm" onclick="applyFilter()">검색</button>
    <div style="margin-left:auto">
      <button class="btn btn-primary btn-sm" data-modal-open="manualLoanModal">+ 직접 대출</button>
    </div>
  </div>
</div>

<%-- 대출 신청 대기 (status = pending) --%>
<c:if test="${not empty pendingList}">
  <div class="admin-table-card" style="margin-bottom:1.25rem;border:1px solid #fde68a">
    <div class="admin-table-header" style="background:#fffbeb">
      <span class="admin-table-title" style="color:#92400e;display:flex;align-items:center;gap:.5rem">
        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
        대출 신청 대기 (${pendingList.size()}건)
      </span>
    </div>
    <div class="table-wrap">
      <table class="data-table">
        <thead><tr><th>신청일시</th><th>회원</th><th>도서명</th><th>저자</th><th>ISBN</th><th>처리</th></tr></thead>
        <tbody>
          <c:forEach var="loan" items="${pendingList}">
            <tr>
              <td style="white-space:nowrap;color:var(--muted-fg)">${loan.createdAt}</td>
              <td style="font-weight:var(--fw-medium)">${fn:escapeXml(loan.userName)}</td>
              <td><a href="${ctx}/book/${loan.bookId}/view" style="color:var(--primary)" target="_blank">${fn:escapeXml(loan.bookTitle)}</a></td>
              <td style="color:var(--muted-fg)">${fn:escapeXml(loan.author)}</td>
              <td><code style="font-size:.8125rem">${fn:escapeXml(loan.isbn)}</code></td>
              <td>
                <div style="display:flex;gap:.375rem">
                  <button class="btn btn-primary btn-xs" onclick="approveLoan('${loan.loanId}')">승인</button>
                  <button class="btn btn-ghost btn-xs" style="color:var(--destructive)" onclick="rejectLoan('${loan.loanId}')">거절</button>
                </div>
              </td>
            </tr>
          </c:forEach>
        </tbody>
      </table>
    </div>
  </div>
</c:if>

<%-- 대출 중 / 전체 목록 --%>
<div class="admin-table-card">
  <div class="admin-table-header">
    <span class="admin-table-title">
      <c:choose>
        <c:when test="${param.status eq 'returned'}">반납 완료 목록</c:when>
        <c:when test="${param.status eq 'overdue'}">연체 목록</c:when>
        <c:when test="${param.status eq 'active'}">대출 중 목록</c:when>
        <c:otherwise>대출 현황</c:otherwise>
      </c:choose>
    </span>
  </div>
  <div class="table-wrap">
    <table class="data-table">
      <thead><tr>
        <th>회원</th><th>도서명</th><th>대출일</th>
        <th>반납(예정)일</th>
        <th>기한정보</th><th>상태</th><th>관리</th>
      </tr></thead>
      <tbody>
        <c:choose>
          <c:when test="${not empty loanList}">
            <c:forEach var="loan" items="${loanList}">
              <tr style="${loan.status eq 'overdue' ? 'background:#fff5f5' : ''}">
                <td>${fn:escapeXml(loan.userName)}</td>
                <td><a href="${ctx}/book/${loan.bookId}/view" style="color:var(--primary)" target="_blank">${fn:escapeXml(loan.bookTitle)}</a></td>
                <td style="color:var(--muted-fg)">${loan.loanDate}</td>
                <td>
                  <c:choose>
                    <c:when test="${loan.status eq 'overdue'}">
                      <span style="color:var(--destructive);font-weight:var(--fw-semibold)">${loan.dueDate}</span><br>
                    </c:when>
                    <c:when test="${loan.status eq 'active' and loan.remainingDays eq 0}">
                      <span>${loan.dueDate}</span><br>
                    </c:when>
                    <c:when test="${loan.status eq 'active' and loan.remainingDays le 3}">
                      <span>${loan.dueDate}</span><br>
                    </c:when>
                    <c:when test="${loan.status eq 'active'}">
                      <span>${loan.dueDate}</span><br>
                    </c:when>
                    <c:when test="${loan.status eq 'returned'}">
                      <span style="color:var(--success);font-weight:var(--fw-semibold)">${loan.returnDate}</span><br>
                    </c:when>
                    <c:otherwise>${loan.dueDate}</c:otherwise>
                  </c:choose>
                </td>
                <td>
                  <c:choose>
                    <c:when test="${loan.status eq 'overdue'}">
                      <span  class="badge badge-red" style="font-size:.8rem;color:var(--destructive)">연체 ${loan.overdueDays}일</span>
                    </c:when>
                    <c:when test="${loan.status eq 'active' and loan.remainingDays eq 0}">
                      <span class="badge badge-red" style="font-size:.8rem;color:#c05300;font-weight:600">오늘 마감</span>
                    </c:when>
                    <c:when test="${loan.status eq 'active' and loan.remainingDays le 3}">
                      <span class="badge badge-red" style="font-size:.8rem;color:#c05300;font-weight:600">D-${loan.remainingDays}</span>
                    </c:when>
                    <c:when test="${loan.status eq 'active'}">
                      <span class="badge badge-gray" style="font-size:.8rem;color:var(--muted-fg)">D-${loan.remainingDays}</span>
                    </c:when>
                  </c:choose>
                </td>
                <td>
                  <c:choose>
                    <c:when test="${loan.status eq 'active' and loan.remainingDays le 3 and loan.remainingDays ge 0}">
                      <span class="badge badge-available" style="background:#fff3cd;color:#856404">반납 임박</span>
                    </c:when>
                    <c:when test="${loan.status eq 'active'}"><span class="badge badge-available">대출 중</span></c:when>
                    <c:when test="${loan.status eq 'overdue'}"><span class="badge badge-red">연체</span></c:when>
                    <c:when test="${loan.status eq 'returned'}"><span class="badge badge-secondary">반납</span></c:when>
                  </c:choose>
                </td>
                <td>
                  <c:if test="${loan.status eq 'active' or loan.status eq 'overdue'}">
                    <button class="btn btn-outline btn-xs" onclick="processReturn('${loan.loanId}')">반납 처리</button>
                  </c:if>
                </td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <tr><td colspan="7" style="text-align:center;padding:3rem;color:var(--muted-fg)">해당 대출 내역이 없습니다.</td></tr>
          </c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>
</div>

<%-- 직접 대출 모달 (이메일 + ISBN) --%>
<div class="modal-backdrop" id="manualLoanModal" style="display:none">
  <div class="modal" style="max-width:24rem">
    <div class="modal-header"><h3 class="modal-title">직접 대출 처리</h3><button class="modal-close" data-modal-close>✕</button></div>
    <form action="${ctx}/admin/loans" method="post">
      <div class="modal-body" style="display:flex;flex-direction:column;gap:.875rem">
        <div class="form-group" style="margin:0">
          <label class="form-label">회원 이메일 <span class="form-required">*</span></label>
          <input type="email" name="userEmail" class="form-input" required placeholder="user@example.com">
        </div>
        <div class="form-group" style="margin:0">
          <label class="form-label">도서 ISBN <span class="form-required">*</span></label>
          <input type="text" name="isbn" class="form-input" required placeholder="9780000000000">
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-ghost" data-modal-close>취소</button>
        <button type="submit" class="btn btn-primary">대출 처리</button>
      </div>
    </form>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
function applyFilter() {
  var url = new URL(location.href);
  url.searchParams.set('q', $('#searchInput').val());
  url.searchParams.set('status', $('#statusFilter').val());
  location.href = url;
}
function approveLoan(id) {
  if (!confirm('대출 신청을 승인하시겠습니까?\n(반납예정일: 회원 등급에 따라 7일/14일 후)')) return;
  $.post('${ctx}/admin/loans/' + id + '/approve')
    .done(function(r){ Toast.success(r.message || '승인되었습니다.'); setTimeout(()=>location.reload(),1000); })
    .fail(function(xhr){ Toast.error(xhr.responseJSON?.message || '처리에 실패했습니다.'); });
}
function rejectLoan(id) {
  if (!confirm('대출 신청을 거절하시겠습니까?')) return;
  $.post('${ctx}/admin/loans/' + id + '/reject')
    .done(function(r){ Toast.success('거절되었습니다.'); setTimeout(()=>location.reload(),1000); })
    .fail(function(){ Toast.error('처리에 실패했습니다.'); });
}
function processReturn(id) {
  if (!confirm('반납 처리하시겠습니까?')) return;
  $.post('${ctx}/admin/loans/' + id + '/return')
    .done(function(r){ Toast.success('반납 처리되었습니다.'); setTimeout(()=>location.reload(),1000); })
    .fail(function(){ Toast.error('처리에 실패했습니다.'); });
}
$('#searchInput').on('keydown', function(e){ if(e.key==='Enter') applyFilter(); });
</script>
<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
