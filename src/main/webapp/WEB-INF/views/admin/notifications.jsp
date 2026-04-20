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
    연체 회원에게 자동 알림을 발송하거나, 전체/개별 공지 알림을 보낼 수 있습니다.
  </p>
</div>

<div style="display:grid;grid-template-columns:1fr 1fr;gap:1.5rem">
  <style>
    @media(max-width:900px){
      .noti-grid{grid-template-columns:1fr!important}
    }
  </style>

  <div class="noti-grid" style="display:grid;grid-template-columns:1fr 1fr;gap:1.5rem;grid-column:1/-1">

    <%-- 연체 알림 발송 --%>
<div class="admin-table-card">
  <div class="admin-table-header">
    <span class="admin-table-title">연체 알림 발송</span>
  </div>

  <div style="padding:1.5rem">

    <!-- 안내 박스 -->
    <div style="
      background:#f8fafc;
      border:1px solid #e2e8f0;
      border-radius:0.75rem;
      padding:1.25rem;
      margin-bottom:1.25rem;
    ">
      <div style="font-weight:600;margin-bottom:.25rem">
        📢 연체 회원 알림
      </div>
      <div style="font-size:.9rem;color:#64748b;line-height:1.6">
        연체된 도서가 있는 회원에게 알림을 발송합니다.<br/>
        발송된 알림은 시스템에 자동으로 기록됩니다.
      </div>
    </div>

    <!-- 버튼 영역 -->
    <div style="display:flex;justify-content:space-between;align-items:center">

      <div style="font-size:.8rem;color:#94a3b8">
        ※ 중복 발송에 주의하세요
      </div>

      <button type="button"
              class="btn btn-primary"
              style="padding:.6rem 1.2rem;border-radius:.5rem"
              onclick="sendOverdueNotifications()">
        연체 알림 발송
      </button>
    <a href="${ctx}/admin/notifications/log" class="btn btn-ghost btn-sm">발송 로그 보기</a>
    </div>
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
          <textarea id="noticeMessage" class="form-input" rows="6" placeholder="알림 내용을 입력하세요"></textarea>
        </div>

        <div style="display:flex;justify-content:flex-end">
          <button type="button" class="btn btn-primary" id="systemBtn" onclick="sendSystemNotification()">
            알림 발송
          </button>
        </div>
      </div>
    </div>

  </div>
</div>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"></script>
<script>
function toggleTargetUser() {
  const type = $('#targetType').val();
  if (type === 'one') {
    $('#targetUserWrap').show();
  } else {
    $('#targetUserWrap').hide();
    $('#targetUserId').val('');
  }
}

function sendOverdueNotifications() {
  const $btn = $('#overdueBtn');
  $btn.prop('disabled', true).text('발송 중...');

  $.post('${ctx}/admin/notifications/overdue')
    .done(function() {
      Toast.success('연체 알림이 발송되었습니다.');
    })
    .fail(function() {
      Toast.error('연체 알림 발송에 실패했습니다.');
    })
    .always(function() {
      $btn.prop('disabled', false).text('연체 알림 발송');
    });
}

function sendSystemNotification() {
  const targetType = $('#targetType').val();
  const userId = $('#targetUserId').val().trim();
  const title = $('#noticeTitle').val().trim();
  const message = $('#noticeMessage').val().trim();

  if (!title) {
    Toast.error('제목을 입력해주세요.');
    return;
  }

  if (!message) {
    Toast.error('내용을 입력해주세요.');
    return;
  }

  if (targetType === 'one' && !userId) {
    Toast.error('회원 ID를 입력해주세요.');
    return;
  }

  const $btn = $('#systemBtn');
  $btn.prop('disabled', true).text('발송 중...');

  const data = {
    title: title,
    message: message
  };

  if (targetType === 'one') {
    data.userId = userId;
  }

  $.post('${ctx}/admin/notifications', data)
    .done(function() {
      Toast.success(targetType === 'one' ? '개별 알림이 발송되었습니다.' : '전체 알림이 발송되었습니다.');
      $('#noticeTitle').val('');
      $('#noticeMessage').val('');
      $('#targetUserId').val('');
      $('#targetType').val('all');
      toggleTargetUser();
    })
    .fail(function() {
      Toast.error('알림 발송에 실패했습니다.');
    })
    .always(function() {
      $btn.prop('disabled', false).text('알림 발송');
    });
}
</script>

<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>