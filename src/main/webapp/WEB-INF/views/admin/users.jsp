<%-- /WEB-INF/views/admin/users.jsp — 회원 관리 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="회원 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>

<div class="admin-table-card">
  <div class="admin-table-header">
    <span class="admin-table-title">회원 목록 (${not empty totalCount ? totalCount : 0}명)</span>
  </div>
  <div class="admin-toolbar">
    <select class="form-select" style="width:7rem" id="roleFilter" onchange="applyFilter()">
      <option value="">전체 등급</option>
      <option value="USER"  ${param.role eq 'USER'  ? 'selected':''}>일반회원</option>
      <option value="ADMIN" ${param.role eq 'ADMIN' ? 'selected':''}>관리자</option>
    </select>
    <select class="form-select" style="width:7rem" id="statusFilter" onchange="applyFilter()">
      <option value="">전체 상태</option>
      <option value="ACTIVE"   ${param.status eq 'ACTIVE'   ? 'selected':''}>정상</option>
      <option value="SUSPENDED"${param.status eq 'SUSPENDED'? 'selected':''}>정지</option>
    </select>
    <input type="text" class="form-input admin-search-input" id="searchInput"
           placeholder="이름·이메일 검색" value="${fn:escapeXml(param.q)}">
    <button class="btn btn-secondary btn-sm" onclick="applyFilter()">검색</button>
  </div>
  <div class="table-wrap">
    <table class="data-table">
      <thead><tr><th>이름</th><th>이메일</th><th>등급</th><th>상태</th><th>대출 수</th><th>가입일</th><th>관리</th></tr></thead>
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
                    <c:when test="${u.status eq 'active'}">    <span class="badge badge-available">정상</span></c:when>
                    <c:when test="${u.status eq 'suspended'}"> <span class="badge badge-danger">정지</span></c:when>
                    <c:otherwise><span class="badge badge-secondary">${u.status}</span></c:otherwise>
                  </c:choose>
                </td>
                <td>${not empty u.loanCount ? u.loanCount : 0}</td>
                <td style="color:var(--muted-fg)">${u.createdAt}</td>
                <td>
                  <div style="display:flex;gap:.375rem">
                    <button class="btn btn-outline btn-xs" onclick="toggleStatus('${u.userId}','${u.status}')">
                      ${u.status eq 'active' ? '정지' : '활성화'}
                    </button>
                  </div>
                </td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise><tr><td colspan="7" style="text-align:center;padding:3rem;color:var(--muted-fg)">회원이 없습니다.</td></tr></c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
function applyFilter(){var u=new URL(location.href);u.searchParams.set('q',$('#searchInput').val());u.searchParams.set('role',$('#roleFilter').val());u.searchParams.set('status',$('#statusFilter').val());u.searchParams.set('page','1');location.href=u;}
function toggleStatus(id,cur){
  var next=cur==='ACTIVE'?'SUSPENDED':'ACTIVE';
  if(!confirm('상태를 변경하시겠습니까?'))return;
  $.post('${ctx}/admin/users/'+id+'/status',{status:next})
    .done(function(){Toast.success('변경되었습니다.');location.reload();})
    .fail(function(){Toast.error('처리에 실패했습니다.');});
}
$('#searchInput').on('keydown',function(e){if(e.key==='Enter')applyFilter();});
</script>
<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
