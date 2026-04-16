
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="공지 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>

<div class="admin-table-card">
  <div class="admin-table-header">
    <span class="admin-table-title">공지 목록</span>
    <button class="btn btn-primary btn-sm" data-modal-open="noticeAddModal">+ 공지 등록</button>
  </div>

  <div class="admin-toolbar">
    <input type="text" class="form-input admin-search-input" id="searchInput"
           placeholder="공지명 검색" value="${fn:escapeXml(param.q)}">
    <button class="btn btn-secondary btn-sm" onclick="applyFilter()">검색</button>
  </div>

  <div class="table-wrap">
    <table class="data-table">
      <thead><tr><th>제목</th><th>카테고리</th><th>조회수</th><th>등록일</th><th>관리</th></tr></thead>
      <tbody>
        <c:choose>
          <c:when test="${not empty noticeList}">
            <c:forEach var="no" items="${noticeList}">
              <tr>
                <td><a href="${ctx}/notices/${no.noticeId}" style="color:var(--primary)">
                    ${fn:escapeXml(no.title)}
                </a></td>
                <td>
                <c:choose>
                  <c:when test="${no.category eq 'notice'}">      <span class="badge badge-outline">공지사항</span></c:when>
                  <c:when test="${no.category eq 'announcement'}"><span class="badge badge-outline">공고공모</span></c:when>
                  <c:otherwise><span class="badge badge-outline">${fn:escapeXml(no.category)}</span></c:otherwise>
                </c:choose>
                </td>
                <td>${no.viewCount}</td>
                <td style="color:var(--muted-fg)">${no.createdAt}</td>
                <td>
                  <div style="display:flex;gap:.375rem">
                    <button class="btn btn-outline btn-xs" onclick="location.href='${ctx}/admin/notices/${no.noticeId}/edit'">수정</button>
                    <button class="btn btn-ghost btn-xs" style="color:var(--destructive)" onclick="deleteNotice('${no.noticeId}')">삭제</button>
                  </div>
                </td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise><tr><td colspan="6" style="text-align:center;padding:3rem;color:var(--muted-fg)">공지가 없습니다.</td></tr></c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>
</div>

<%-- 공지 등록 모달 --%>
<div class="modal-backdrop admin-modal-lg" id="noticeAddModal" style="display:none">
  <div class="modal">
    <div class="modal-header"><h3 class="modal-title">공지 등록</h3><button class="modal-close" data-modal-close>✕</button></div>
    <form action="${ctx}/admin/notices" method="post" enctype="multipart/form-data">
      <div class="modal-body" style="display:flex;flex-direction:column;gap:.875rem">
        <div class="form-group" style="margin:0"><label class="form-label">공지명 <span class="form-required">*</span></label><input type="text" name="title" class="form-input" required></div>
        <div style="display:grid;grid-template-columns:1fr 1fr;gap:.625rem">
          <div class="form-group" style="margin:0"><label class="form-label">카테고리</label><select name="category" class="form-select"><option value="notice">공지</option><option value="announcement">공고</option></select></div>
          <div class="form-group" style="display: flex; flex-direction: column; gap: 6px;">
            <div style="display: flex; align-items: center; ">
              <label class="form-label" style="width: 80px; margin: 0;">상단 고정</label>
              <input type="hidden" name="isFeatured" value="0">
              <input type="checkbox" name="isFeatured" value="1" style="width: fit-content; margin: 0;">
            </div>
            <span class="form-hint" style="font-size: 0.85em; color: #666;">(체크 시 목록 최상단에 노출됩니다)</span>
          </div>
        </div>
        <div class="form-group" style="margin:0"><label class="form-label">내용</label><textarea name="description" class="form-textarea" rows="3"></textarea></div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-ghost" data-modal-close>취소</button>
        <button type="submit" class="btn btn-primary">등록</button>
<%--        <input type="text" name="title" />--%>

      </div>
    </form>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
function applyFilter(){
  var u=new URL(location.href);
  u.searchParams.set('q',$('#searchInput').val());
  location.href=u;
}
function deleteNotice(id){
  if(!confirm('정말 삭제하시겠습니까?'))
    return;
  $.ajax({
    url:'${ctx}/admin/notices/'+id,type:'DELETE'}).done(function(){Toast.success('삭제되었습니다.');
    location.reload();}).fail(function(){Toast.error('실패했습니다.');
  });
}
$('#searchInput').on('keydown',function(e){if(e.key==='Enter')applyFilter();});
</script>
<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
