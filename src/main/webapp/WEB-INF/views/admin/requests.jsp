<%-- /WEB-INF/views/admin/requests.jsp — 희망도서 관리 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="희망도서 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>

<div class="admin-table-card">
  <div class="admin-table-header">
    <span class="admin-table-title">희망도서 신청 목록</span>
  </div>
  <div class="admin-toolbar">
    <select class="form-select" style="width:7rem" id="statusFilter" onchange="applyFilter()">
      <option value="">전체 상태</option>
      <option value="PENDING"   ${param.status eq 'PENDING'   ? 'selected':''}>검토 중</option>
      <option value="APPROVED"  ${param.status eq 'APPROVED'  ? 'selected':''}>승인</option>
      <option value="REJECTED"  ${param.status eq 'REJECTED'  ? 'selected':''}>반려</option>
      <option value="COMPLETED" ${param.status eq 'COMPLETED' ? 'selected':''}>구비 완료</option>
    </select>
    <input type="text" class="form-input admin-search-input" id="searchInput"
           placeholder="도서명·신청자 검색" value="${fn:escapeXml(param.q)}">
    <button class="btn btn-secondary btn-sm" onclick="applyFilter()">검색</button>
  </div>
  <div class="table-wrap">
    <table class="data-table">
      <thead><tr><th>신청자</th><th>도서명</th><th>저자</th><th>출판사</th><th>신청 사유</th><th>상태</th><th>신청일</th><th>관리</th></tr></thead>
      <tbody>
        <c:choose>
          <c:when test="${not empty requestList}">
            <c:forEach var="r" items="${requestList}">
              <tr>
                <td>${fn:escapeXml(r.userName)}</td>
                <td style="font-weight:var(--fw-medium)">${fn:escapeXml(r.bookTitle)}</td>
                <td style="color:var(--muted-fg)">${fn:escapeXml(r.bookAuthor)}</td>
                <td style="color:var(--muted-fg)">${fn:escapeXml(r.bookPublisher)}</td>
                <td style="max-width:12rem;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;color:var(--muted-fg)">${fn:escapeXml(r.reason)}</td>
                <td>
                  <c:choose>
                    <c:when test="${r.status eq 'PENDING'}">  <span class="badge badge-pending">검토 중</span></c:when>
                    <c:when test="${r.status eq 'APPROVED'}"> <span class="badge badge-approved">승인</span></c:when>
                    <c:when test="${r.status eq 'REJECTED'}"> <span class="badge badge-rejected">반려</span></c:when>
                    <c:when test="${r.status eq 'COMPLETED'}"><span class="badge badge-completed">구비 완료</span></c:when>
                  </c:choose>
                </td>
                <td style="color:var(--muted-fg)">${r.requestDate}</td>
                <td>
                  <c:if test="${r.status eq 'PENDING'}">
                    <div style="display:flex;gap:.375rem">
                      <button class="btn btn-primary btn-xs" onclick="updateRequest('${r.requestId}','APPROVED')">승인</button>
                      <button class="btn btn-ghost btn-xs" style="color:var(--destructive)" onclick="updateRequest('${r.requestId}','REJECTED')">반려</button>
                    </div>
                  </c:if>
                  <c:if test="${r.status eq 'APPROVED'}">
                    <button class="btn btn-outline btn-xs" onclick="updateRequest('${r.requestId}','COMPLETED')">구비완료</button>
                  </c:if>
                </td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise><tr><td colspan="8" style="text-align:center;padding:3rem;color:var(--muted-fg)">신청 내역이 없습니다.</td></tr></c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>
</div>

<script>
function applyFilter(){var u=new URL(location.href);u.searchParams.set('q',$('#searchInput').val());u.searchParams.set('status',$('#statusFilter').val());location.href=u;}
function updateRequest(id,status){
  $.post('${ctx}/admin/requests/'+id+'/status',{status:status})
    .done(function(){Toast.success('처리되었습니다.');location.reload();})
    .fail(function(){Toast.error('처리에 실패했습니다.');});
}
$('#searchInput').on('keydown',function(e){if(e.key==='Enter')applyFilter();});
</script>
<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
