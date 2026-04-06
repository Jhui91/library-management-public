<%-- /WEB-INF/views/admin/loans.jsp — 대출/반납 관리 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="대출/반납 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>

<div class="admin-table-card">
  <div class="admin-table-header">
    <span class="admin-table-title">대출/반납 현황</span>
    <div style="display:flex;gap:.5rem">
      <button class="btn btn-primary btn-sm" data-modal-open="manualLoanModal">+ 직접 대출</button>
    </div>
  </div>

  <%-- 연체 경고 --%>
  <c:if test="${not empty overdueCount and overdueCount gt 0}">
    <div class="alert alert-danger" style="margin:1rem 1.25rem 0">
      <svg class="alert-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
      현재 연체 도서 <strong>${overdueCount}건</strong>이 있습니다.
    </div>
  </c:if>

  <div class="admin-toolbar">
    <select class="form-select" style="width:7rem" id="loanFilter" onchange="applyFilter()">
      <option value="">전체</option>
      <option value="ACTIVE"   ${param.type eq 'ACTIVE'   ? 'selected':''}>대출 중</option>
      <option value="OVERDUE"  ${param.type eq 'OVERDUE'  ? 'selected':''}>연체</option>
      <option value="RETURNED" ${param.type eq 'RETURNED' ? 'selected':''}>반납 완료</option>
    </select>
    <input type="text" class="form-input admin-search-input" id="searchInput"
           placeholder="회원명·도서명 검색" value="${fn:escapeXml(param.q)}">
    <button class="btn btn-secondary btn-sm" onclick="applyFilter()">검색</button>
  </div>

  <div class="table-wrap">
    <table class="data-table">
      <thead><tr><th>회원</th><th>도서</th><th>대출일</th><th>반납예정일</th><th>상태</th><th>관리</th></tr></thead>
      <tbody>
        <c:choose>
          <c:when test="${not empty loanList}">
            <c:forEach var="loan" items="${loanList}">
              <tr>
                <td>${fn:escapeXml(loan.userName)}</td>
                <td>
                  <a href="${ctx}/book/${loan.bookId}" style="color:var(--primary)" target="_blank">
                    ${fn:escapeXml(loan.bookTitle)}
                  </a>
                </td>
                <td style="color:var(--muted-fg)">${loan.loanDate}</td>
                <td>
                  <span style="${loan.overdue ? 'color:var(--destructive);font-weight:var(--fw-semibold)' : ''}">${loan.dueDate}</span>
                </td>
                <td>
                  <c:choose>
                    <c:when test="${loan.overdue}">       <span class="badge badge-danger">연체</span></c:when>
                    <c:when test="${not empty loan.returnDate}"><span class="badge badge-secondary">반납</span></c:when>
                    <c:otherwise>                         <span class="badge badge-available">대출 중</span></c:otherwise>
                  </c:choose>
                </td>
                <td>
                  <c:if test="${empty loan.returnDate}">
                    <button class="btn btn-outline btn-xs" onclick="processReturn('${loan.loanId}')">반납 처리</button>
                  </c:if>
                </td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise><tr><td colspan="6" style="text-align:center;padding:3rem;color:var(--muted-fg)">대출 이력이 없습니다.</td></tr></c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>
</div>

<%-- 직접 대출 모달 --%>
<div class="modal-backdrop" id="manualLoanModal" style="display:none">
  <div class="modal" style="max-width:24rem">
    <div class="modal-header"><h3 class="modal-title">직접 대출 처리</h3><button class="modal-close" data-modal-close>✕</button></div>
    <form action="${ctx}/admin/loans" method="post">
      <div class="modal-body" style="display:flex;flex-direction:column;gap:.875rem">
        <div class="form-group" style="margin:0"><label class="form-label">회원 이메일 <span class="form-required">*</span></label><input type="email" name="userEmail" class="form-input" required placeholder="user@example.com"></div>
        <div class="form-group" style="margin:0"><label class="form-label">도서 ISBN <span class="form-required">*</span></label><input type="text" name="isbn" class="form-input" required placeholder="9780000000000"></div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-ghost" data-modal-close>취소</button>
        <button type="submit" class="btn btn-primary">대출 처리</button>
      </div>
    </form>
  </div>
</div>

<script>
function applyFilter(){var u=new URL(location.href);u.searchParams.set('q',$('#searchInput').val());u.searchParams.set('type',$('#loanFilter').val());location.href=u;}
function processReturn(id){if(!confirm('반납 처리하시겠습니까?'))return;$.post('${ctx}/admin/loans/'+id+'/return').done(function(){Toast.success('반납 처리되었습니다.');location.reload();}).fail(function(){Toast.error('처리에 실패했습니다.');});}
$('#searchInput').on('keydown',function(e){if(e.key==='Enter')applyFilter();});
</script>
<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
