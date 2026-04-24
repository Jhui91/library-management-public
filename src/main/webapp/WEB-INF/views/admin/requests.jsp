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
      <option value="pending"   ${param.status eq 'pending'   ? 'selected':''}>검토 중</option>
      <option value="approved"  ${param.status eq 'approved'  ? 'selected':''}>승인</option>
      <option value="ordered"   ${param.status eq 'ordered'   ? 'selected':''}>발주 중</option>
      <option value="completed" ${param.status eq 'completed' ? 'selected':''}>구비 완료</option>
      <option value="rejected"  ${param.status eq 'rejected'  ? 'selected':''}>반려</option>
    </select>
    <input type="text" class="form-input admin-search-input" id="searchInput"
           placeholder="도서명·신청자 검색" value="${fn:escapeXml(param.q)}">
    <button class="btn btn-secondary btn-sm" onclick="applyFilter()">검색</button>
  </div>
  <div class="table-wrap">
    <table class="data-table">
      <thead><tr><th>신청자</th><th>도서명</th><th>저자</th><th>출판사</th><th>구분</th><th>신청 사유</th><th>상태</th><th>신청일</th><th>관리</th></tr></thead>
      <tbody>
        <c:choose>
          <c:when test="${not empty requestList}">
            <c:forEach var="r" items="${requestList}">
              <tr>
                <td>${fn:escapeXml(r.userName)}</td>
                <%-- DB: title 컬럼 --%>
                <td style="font-weight:var(--fw-medium)">${fn:escapeXml(r.title)}</td>
                <%-- DB: author 컬럼 --%>
                <td style="color:var(--muted-fg)">${fn:escapeXml(r.author)}</td>
                <%-- DB: publisher 컬럼 --%>
                <td style="color:var(--muted-fg)">${fn:escapeXml(r.publisher)}</td>
                <td>
                  <c:choose>
                    <c:when test="${not empty r.existingBookId}">
                      <span style="display:inline-block;padding:.2rem .55rem;background:#d1e7dd;color:#0f5132;border-radius:999px;font-size:.8rem;font-weight:600;white-space:nowrap;">수량 추가</span>
                    </c:when>
                    <c:otherwise>
                      <span style="display:inline-block;padding:.2rem .55rem;background:#cfe2ff;color:#084298;border-radius:999px;font-size:.8rem;font-weight:600;white-space:nowrap;">신규 등록</span>
                    </c:otherwise>
                  </c:choose>
                </td>
                <td style="max-width:12rem;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;color:var(--muted-fg)">${fn:escapeXml(r.reason)}</td>
                <td>
                  <c:choose>
                    <c:when test="${r.status eq 'pending'}">  <span class="badge badge-pending">검토 중</span></c:when>
                    <c:when test="${r.status eq 'approved'}"> <span class="badge badge-approved">승인</span></c:when>
                    <c:when test="${r.status eq 'ordered'}">  <span class="badge badge-blue">발주 중</span></c:when>
                    <c:when test="${r.status eq 'completed'}"><span class="badge badge-available">구비 완료</span></c:when>
                    <c:when test="${r.status eq 'rejected'}"> <span class="badge badge-rejected">반려</span></c:when>
                  </c:choose>
                </td>
                <%-- DB: created_at 컬럼 --%>
                <td style="color:var(--muted-fg)">${r.createdAt.toString().substring(1,10)}</td>
                <td>
                  <c:if test="${r.status eq 'pending'}">
                    <div style="display:flex;gap:.375rem">
                      <input type="text"
                      id="note-${r.requestId}"
                      placeholder="사유 입력"
                       class="form-input"
                        style="width:9rem;">
                      <button class="btn btn-primary btn-xs" onclick="updateRequest('${r.requestId}','approved')">승인</button>
                      <button class="btn btn-ghost btn-xs" style="color:var(--destructive)" onclick="updateRequest('${r.requestId}','rejected')">반려</button>
                    </div>
                  </c:if>
                  <c:if test="${r.status eq 'approved'}">
                    <button class="btn btn-outline btn-xs" onclick="updateRequest('${r.requestId}','ordered')">발주</button>
                  </c:if>
                  <c:if test="${r.status eq 'ordered'}">
                    <button class="btn btn-outline btn-xs" onclick="updateRequest('${r.requestId}','completed')">구비완료</button>
                  </c:if>
                   <c:if test="${r.status eq 'rejected' or r.status eq 'completed'}">
                     <span style="color:var(--muted-fg)">
                       ${empty r.adminNote ? '—' : r.adminNote}
                     </span>
                   </c:if>

                </td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise><tr><td colspan="9" style="text-align:center;padding:3rem;color:var(--muted-fg)">신청 내역이 없습니다.</td></tr></c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
function applyFilter(){
  var url =new URL(location.href);
  url.searchParams.set('q',$('#searchInput').val());
  url.searchParams.set('status',$('#statusFilter').val());
  location.href=url;
}
function updateRequest(id,status){
  const note = $('#note-' + id).val();

  if(status === 'rejected' && !note.trim()){
    Toast.error('반려 사유를 입력해주세요.');
    return;
  }

  $.post('${ctx}/admin/requests/'+id+'/status',{status:status, adminNote: note})
    .done(function(){Toast.success('처리되었습니다.');location.reload();})
    .fail(function(){Toast.error('처리에 실패했습니다.');});
}
</script>
<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
