<%-- /WEB-INF/views/admin/notifications.jsp — 알림 발송 관리 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="알림 발송" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div style="margin-bottom:1.5rem">
  <h1 style="font-size:1.375rem;font-weight:var(--fw-bold);margin-bottom:.25rem">알림 발송</h1>
  <p style="font-size:.875rem;color:var(--muted-fg)">
    연체 회원에게 알림을 발송하거나, 전체/개별 공지 알림을 보낼 수 있습니다.
  </p>
</div>

<div style="display:grid;grid-template-columns:1fr 1fr;gap:1.5rem" class="noti-grid">
  <style>@media(max-width:900px){.noti-grid{grid-template-columns:1fr!important}}</style>

  <%-- 연체 알림 발송 --%>
  <div class="admin-table-card">
    <div class="admin-table-header">
      <span class="admin-table-title">연체 알림 발송</span>
      <a href="${ctx}/admin/notifications/log" class="btn btn-ghost btn-sm">발송 로그</a>
    </div>
    <div style="padding:1.25rem 1.5rem">

      <c:choose>
        <c:when test="${not empty overdueUsers}">
          <div style="margin-bottom:1rem;font-size:.875rem;color:var(--muted-fg)">
            현재 연체 회원 <strong style="color:var(--destructive)">${fn:length(overdueUsers)}명</strong>
            — 선택하여 개별 발송하거나 전체 발송하세요.
          </div>
          <div style="border:1px solid #e5e7eb;border-radius:8px;overflow:hidden;margin-bottom:1rem;">
            <table class="data-table" style="margin:0">
              <thead>
                <tr>
                  <th style="width:2rem"><input type="checkbox" id="selectAll"></th>
                  <th>회원명</th>
                  <th>이메일</th>
                  <th>연체 건수</th>
                </tr>
              </thead>
              <tbody>
                <c:forEach var="u" items="${overdueUsers}">
                  <tr>
                    <td><input type="checkbox" class="overdue-chk" value="${u.userId}"></td>
                    <td>${fn:escapeXml(u.name)}</td>
                    <td style="color:var(--muted-fg);font-size:.8rem">${fn:escapeXml(u.email)}</td>
                    <td><span style="color:var(--destructive);font-weight:600">${u.overdueCount}건</span></td>
                  </tr>
                </c:forEach>
              </tbody>
            </table>
          </div>
          <div style="display:flex;gap:.5rem;justify-content:flex-end">
            <button type="button" class="btn btn-outline btn-sm" onclick="sendOverdueSelected()">선택 발송</button>
            <button type="button" class="btn btn-primary btn-sm" onclick="sendOverdueAll()">전체 발송</button>
          </div>
        </c:when>
        <c:otherwise>
          <div style="text-align:center;padding:2rem;color:var(--muted-fg)">
            현재 연체 중인 회원이 없습니다.
          </div>
        </c:otherwise>
      </c:choose>
    </div>
  </div>

  <%-- 전체 / 개별 알림 발송 --%>
  <div class="admin-table-card">
    <div class="admin-table-header">
      <span class="admin-table-title">전체 / 개별 알림 발송</span>
    </div>
    <div style="padding:1.25rem 1.5rem">
      <div class="form-group" style="margin:0 0 1rem 0">
        <label class="form-label">발송 대상</label>
        <select id="targetType" class="form-select" onchange="toggleTargetUser()">
          <option value="all">전체 회원</option>
          <option value="one">개별 회원</option>
        </select>
      </div>
      <div class="form-group" id="targetUserWrap" style="margin:0 0 1rem 0;display:none">
        <label class="form-label">회원 ID</label>
        <input type="text" id="targetUserId" class="form-input" placeholder="예: 89">
      </div>
      <div class="form-group" style="margin:0 0 1rem 0">
        <label class="form-label">제목</label>
        <input type="text" id="noticeTitle" class="form-input" placeholder="알림 제목을 입력하세요">
      </div>
      <div class="form-group" style="margin:0 0 1rem 0">
        <label class="form-label">내용</label>
        <textarea id="noticeMessage" class="form-input" rows="5" placeholder="알림 내용을 입력하세요"></textarea>
      </div>
      <div style="display:flex;justify-content:flex-end">
        <button type="button" class="btn btn-primary" id="systemBtn" onclick="sendSystemNotification()">알림 발송</button>
      </div>
    </div>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
// 전체 선택
$('#selectAll').on('change', function(){
  $('.overdue-chk').prop('checked', this.checked);
});

function toggleTargetUser() {
  if ($('#targetType').val() === 'one') {
    $('#targetUserWrap').show();
  } else {
    $('#targetUserWrap').hide();
    $('#targetUserId').val('');
  }
}

function sendOverdueAll() {
  if (!confirm('전체 연체 회원에게 알림을 발송하시겠습니까?')) return;
  $.ajax({
    url: '${ctx}/admin/notifications/overdue',
    method: 'POST',
    contentType: 'application/json',
    data: JSON.stringify({})
  }).done(function(r){
    Toast.success('전체 연체 알림이 발송되었습니다.');
  }).fail(function(){
    Toast.error('발송에 실패했습니다.');
  });
}

function sendOverdueSelected() {
  var selected = [];
  $('.overdue-chk:checked').each(function(){ selected.push($(this).val()); });
  if (selected.length === 0) { Toast.error('발송할 회원을 선택하세요.'); return; }
  if (!confirm(selected.length + '명에게 연체 알림을 발송하시겠습니까?')) return;
  $.ajax({
    url: '${ctx}/admin/notifications/overdue',
    method: 'POST',
    contentType: 'application/json',
    data: JSON.stringify({ userIds: selected })
  }).done(function(r){
    Toast.success('선택 회원에게 알림이 발송되었습니다.');
  }).fail(function(){
    Toast.error('발송에 실패했습니다.');
  });
}

function sendSystemNotification() {
  var targetType = $('#targetType').val();
  var userId  = $('#targetUserId').val().trim();
  var title   = $('#noticeTitle').val().trim();
  var message = $('#noticeMessage').val().trim();
  if (!title)   { Toast.error('제목을 입력해주세요.'); return; }
  if (!message) { Toast.error('내용을 입력해주세요.'); return; }
  if (targetType === 'one' && !userId) { Toast.error('회원 ID를 입력해주세요.'); return; }
  var $btn = $('#systemBtn');
  $btn.prop('disabled', true).text('발송 중...');
  var data = { title: title, message: message };
  if (targetType === 'one') data.userId = userId;
  $.post('${ctx}/admin/notifications', data)
    .done(function() {
      Toast.success(targetType === 'one' ? '개별 알림이 발송되었습니다.' : '전체 알림이 발송되었습니다.');
      $('#noticeTitle, #noticeMessage, #targetUserId').val('');
      $('#targetType').val('all');
      toggleTargetUser();
    })
    .fail(function(){ Toast.error('발송에 실패했습니다.'); })
    .always(function(){ $btn.prop('disabled', false).text('알림 발송'); });
}
</script>

<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>