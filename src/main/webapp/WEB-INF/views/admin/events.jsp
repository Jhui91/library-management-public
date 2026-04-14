<%-- /WEB-INF/views/admin/events.jsp — 행사 관리 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="행사 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>

<div class="admin-table-card">
  <div class="admin-table-header">
    <span class="admin-table-title">행사 목록</span>
    <button class="btn btn-primary btn-sm" data-modal-open="eventAddModal">+ 행사 등록</button>
  </div>

  <div class="admin-toolbar">
    <input type="text" class="form-input admin-search-input" id="searchInput"
           placeholder="행사명 검색"  name="q"
       value="${keyword}">
    <button class="btn btn-secondary btn-sm" onclick="applyFilter()">검색</button>
  </div>

  <div class="table-wrap">
    <table class="data-table">
      <thead><tr><th>썸네일</th><th>제목</th><th>카테고리</th><th>기간</th><th>정원/신청</th><th>관리</th></tr></thead>
      <tbody>
        <c:choose>
          <c:when test="${not empty eventList}">
            <c:forEach var="ev" items="${eventList}">
              <tr>
                <td>
                  <div style="width:4rem;height:2.5rem;border-radius:var(--radius-sm);overflow:hidden;background:var(--secondary)">
                    <c:choose>
                      <c:when test="${not empty ev.posterImage}"><img src="${fn:escapeXml(ev.posterImage)}" alt="" style="width:100%;height:100%;object-fit:cover"></c:when>
                      <c:otherwise><div class="img-ph img-ph-event" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" style="width:1.25rem;height:1.25rem"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg></div></c:otherwise>
                    </c:choose>
                  </div>
                </td>
                <td><a href="${ctx}/events/${ev.eventId}" style="color:var(--primary)" target="_blank">${fn:escapeXml(ev.title)}</a></td>
                <td><span class="badge badge-blue">${fn:escapeXml(ev.category)}</span></td>
                <td style="color:var(--muted-fg)">${ev.startAt} ~ ${ev.endAt}</td>
                <td>${not empty ev.currentApply ? ev.currentApply : 0} / ${not empty ev.capacity ? ev.capacity : '무제한'}</td>
                <td>
                  <div style="display:flex;gap:.375rem">
                    <button class="btn btn-outline btn-xs"
        onclick="location.href='${ctx}/admin/events/<c:out value="${ev.eventId}"/>/edit'">수정</button>
                    <button class="btn btn-ghost btn-xs" style="color:var(--destructive)" onclick="deleteEvent('${ev.eventId}')">삭제</button>
                  </div>
                </td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise><tr><td colspan="6" style="text-align:center;padding:3rem;color:var(--muted-fg)">행사가 없습니다.</td></tr></c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>
</div>

<%-- 행사 등록 모달 --%>
<div class="modal-backdrop admin-modal-lg" id="eventAddModal" style="display:none">
  <div class="modal">
    <div class="modal-header"><h3 class="modal-title">행사 등록</h3><button class="modal-close" data-modal-close>✕</button></div>
    <form action="${ctx}/admin/events" method="post" enctype="multipart/form-data">
      <div class="modal-body" style="display:flex;flex-direction:column;gap:.875rem">
        <div class="form-group" style="margin:0"><label class="form-label">행사명 <span class="form-required">*</span></label><input type="text" name="title" class="form-input" required></div>
        <div style="display:grid;grid-template-columns:1fr 1fr;gap:.625rem">
          <div class="form-group" style="margin:0"><label class="form-label">시작일 <span class="form-required">*</span></label><input type="date" name="startAt" class="form-input" required></div>
          <div class="form-group" style="margin:0"><label class="form-label">종료일 <span class="form-required">*</span></label><input type="date" name="endAt" class="form-input" required></div>
        </div>
        <div style="display:grid;grid-template-columns:1fr 1fr;gap:.625rem">
          <div class="form-group" style="margin:0"><label class="form-label">카테고리</label><select name="category" class="form-select"><option value="exhibition">전시</option><option value="education">교육·강좌</option><option value="culture">문화행사</option><option value="etc">기타</option></select></div>
          <div class="form-group" style="margin:0"><label class="form-label">정원</label><input type="number" name="capacity" class="form-input" min="0"></div>
        </div>
        <div class="form-group" style="margin:0"><label class="form-label">장소</label><input type="text" name="location" class="form-input"></div>
        <div class="form-group" style="margin:0"><label class="form-label">내용</label><textarea name="description" class="form-textarea" rows="3"></textarea></div>
        <div class="form-group" style="margin:0"><label class="form-label">썸네일 이미지 URL</label><input type="text" name="posterImage" class="form-input" placeholder="https://..."></div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-ghost" data-modal-close>취소</button>
        <button type="submit" class="btn btn-primary">등록</button>
      </div>
    </form>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
function submitNotice() {
  const payload = {
    title:       $('#noticeTitle').val(),
    description: $('#noticeContent').val(),
    category:    $('#noticeCategory').val(),
    isFeatured:  $('#isFeatured').is(':checked') ? 1 : 0
  };

  $.ajax({
    url:         '${ctx}/admin/notices',
    type:        'POST',
    contentType: 'application/json',
    data:        JSON.stringify(payload),
    headers: {
      'X-CSRF-TOKEN': $('meta[name="_csrf"]').attr('content')
    }
  })
  .done(function() {
    Toast.success('등록되었습니다.');
    location.reload();
  })
  .fail(function(xhr) {
    console.error(xhr.status, xhr.responseText);
    Toast.error('등록에 실패했습니다.');
  });
}
  function applyFilter(){
    var u=new URL(location.href);
    u.searchParams.set('q',$('#searchInput').val());
    location.href=u;
  }
  function deleteEvent(id){
    if(!confirm('정말 삭제하시겠습니까?'))
      return;
    $.ajax({url:'${ctx}/admin/events/'+id,type:'DELETE'})
    .done(function(){Toast.success('삭제되었습니다.');
      location.reload();})
    .fail(function(){Toast.error('실패했습니다.');});}
$('#searchInput').on('keydown',function(e){if(e.key==='Enter')applyFilter();});

</script>
<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
