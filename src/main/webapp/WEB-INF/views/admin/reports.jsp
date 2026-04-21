<%-- /WEB-INF/views/admin/reports.jsp — 신고 관리 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="신고 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>

<div class="admin-table-card">
  <div class="admin-table-header">
    <span class="admin-table-title">신고 목록</span>
  </div>
  <div class="admin-toolbar">
    <select class="form-select" style="width:7rem" id="statusFilter" onchange="applyFilter()">
      <option value="">전체 상태</option>
      <option value="pending"  ${param.status eq 'pending'  ? 'selected':''}>처리 대기</option>
      <option value="approved" ${param.status eq 'approved' ? 'selected':''}>승인</option>
      <option value="rejected" ${param.status eq 'rejected' ? 'selected':''}>반려</option>
    </select>
  </div>
  <div class="table-wrap">
    <table class="data-table">
      <thead><tr><th>신고자</th><th>대상 도서</th><th>신고 내용</th><th>상태</th><th>신고일</th><th>관리</th></tr></thead>
      <tbody>
        <c:choose>
          <c:when test="${not empty reportList}">
            <c:forEach var="r" items="${reportList}">
              <tr>
                <td>${fn:escapeXml(r.reporterName)}</td>
                <td><a href="${ctx}/admin/books?q=${r.bookTitle}" style="color:var(--primary)" target="_blank">${fn:escapeXml(r.bookTitle)}</a></td>
                <td style="max-width:16rem;overflow:hidden;text-overflow:ellipsis;white-space:nowrap">${fn:escapeXml(r.memo)}</td>
                <td>
                  <c:choose>
                    <c:when test="${r.status eq 'pending'}"> <span class="badge badge-pending">처리 대기</span></c:when>
                    <c:when test="${r.status eq 'approved'}"><span class="badge badge-approved">승인</span></c:when>
                    <c:when test="${r.status eq 'rejected'}"><span class="badge badge-rejected">반려</span></c:when>
                  </c:choose>
                </td>
                <td style="color:var(--muted-fg)">${r.createdAt}</td>
                <td>
                  <c:if test="${r.status eq 'pending'}">
                    <div style="display:flex;gap:.375rem">
                           <input type="text"
                                  id="note-${r.reportId}"
                                  placeholder="사유 입력"
                                  class="form-input"
                                  style="width:9rem;">
                      <button class="btn btn-primary btn-xs" onclick="updateReport('${r.reportId}','approved')">승인</button>
                      <button class="btn btn-outline btn-xs" style="color:var(--destructive)" onclick="updateReport('${r.reportId}','rejected')">반려</button>
                    </div>
                  </c:if>

                  <c:if test="${r.status eq 'approved'}">
                    <span style="color: var(--muted-fg)">
                      ${empty r.approveNote ? '승인 완료' : r.approveNote}
                    </span>
                  </c:if>

                  <c:if test="${r.status eq 'rejected'}">
                    <span style="color:var(--destructive)">
                      ${empty r.rejectReason ? '반려 완료' : r.rejectReason}
                    </span>
                  </c:if>
                </td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise><tr><td colspan="6" style="text-align:center;padding:3rem;color:var(--muted-fg)">신고 내역이 없습니다.</td></tr></c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
function applyFilter(){var u=new URL(location.href);u.searchParams.set('status',$('#statusFilter').val());location.href=u;}
function updateReport(id,status){
  const note = $('#note-' + id).val();

  if (status === 'rejected' && !note.trim()) {
    Toast.error("반려 사유를 입력해주세요.");
    return;
  }
  $.post('${ctx}/admin/reports/'+id+'/status',{status:status, note:note})
    .done(function(){Toast.success('처리되었습니다.');location.reload();})
    .fail(function(){Toast.error('처리에 실패했습니다.');});
}
</script>
<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
