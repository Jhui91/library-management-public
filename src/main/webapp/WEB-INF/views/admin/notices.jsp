
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="공지 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>

<style>
  /* 고정 아이콘 공통 스타일 */
  .pin-icon {
    cursor: pointer;
    transition: all 0.2s ease;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 2px;
  }

  /* 고정 해제 상태 (기울어짐, 회색) */
  .pin-icon.unfixed {
    transform: rotate(45deg);
    color: var(--muted-fg, #adb5bd);
  }

  /* 고정 상태 (똑바로 섬, 파란색) */
  .pin-icon.fixed {
    transform: rotate(0deg);
    color: #3b5bdb;
  }

  /* 호버 시 시각적 효과 */
  .pin-icon:hover {
    transform: scale(1.2) rotate(0deg);
    color: #3b5bdb;
  }
</style>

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
                <td>
                  <div style="display:inline-flex; align-items:center; gap:.3rem;">
                    <span class="pin-icon ${no.isFeatured == 1 ? 'fixed' : 'unfixed'}" onclick="toggleFeature('${no.noticeId}', ${no.isFeatured})" title="${no.isFeatured == 1 ? '고정 해제' : '상단 고정'}">
                      <svg viewBox="0 0 16 16" width="14" height="14" fill="currentColor">
                        <path d="M4.146.146A.5.5 0 0 1 4.5 0h7a.5.5 0 0 1 .5.5c0 .68-.342 1.174-.646 1.479-.126.125-.25.224-.354.298v4.431l.078.048c.203.127.476.314.751.555C12.36 7.775 13 8.527 13 9.5a.5.5 0 0 1-.5.5h-4v4.5c0 .276-.224 1.5-.5 1.5s-.5-1.224-.5-1.5V10h-4a.5.5 0 0 1-.5-.5c0-.973.64-1.725 1.17-2.189A5.921 5.921 0 0 1 5 6.708V2.277a2.77 2.77 0 0 1-.354-.298C4.342 1.674 4 1.179 4 .5a.5.5 0 0 1 .146-.354z"/>
                      </svg>
                    </span>

                    <a href="${ctx}/notices/${no.noticeId}" style="color:var(--primary);display:inline-flex;align-items:center;gap:.3rem;">
                      ${fn:escapeXml(no.title)}
                    </a>
                  </div>
                </td>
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
          <div class="form-group">
            <label class="form-label">메인 노출</label>
            <select name="isFeatured" class="form-select">
                <option value="0">미노출</option>
                <option value="1">노출</option>
            </select>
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
function toggleFeature(id, currentStatus) {
  // 현재 1이면 0으로, 0이면 1로 변경
  const newStatus = (currentStatus === 1) ? 0 : 1;
  const msg = newStatus === 1 ? '상단에 고정하시겠습니까?' : '고정을 해제하시겠습니까?';

  if (!confirm(msg)) return;

  $.ajax({
    url: '${ctx}/admin/notices/' + id + '/toggle-feature',
    type: 'POST',
    data: { isFeatured: newStatus }
  }).done(function() {
    Toast.success('상태가 변경되었습니다.');
    location.reload(); // 화면 갱신
  }).fail(function() {
    Toast.error('상태 변경에 실패했습니다.');
  });
}
$('#searchInput').on('keydown',function(e){if(e.key==='Enter')applyFilter();});
</script>
<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
