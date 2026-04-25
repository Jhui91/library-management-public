<%-- /WEB-INF/views/mypage/notifications.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="알림" scope="request"/>
<c:set var="pageCss"   value="mypage.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx"  value="${pageContext.request.contextPath}"/>

<div class="my-layout">
<%@ include file="/WEB-INF/views/mypage/_sidebar.jsp" %>
<div class="my-content">
  <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:1.5rem;">
    <h1 style="margin:0;">알림</h1>
    <button type="button" id="readAllBtn"
            style="padding:.4rem .9rem;border:1px solid #ccc;border-radius:8px;background:#fff;cursor:pointer;font-size:.875rem;color:#555;">
      전체 읽음
    </button>
  </div>

  <c:choose>
    <c:when test="${not empty notifications}">
      <div id="notiList">
        <c:forEach var="n" items="${notifications}">
          <div class="noti-item ${n.isRead eq '0' ? 'noti-unread' : ''}"
               data-noti-id="${n.notiId}"
               style="padding:1rem 1.25rem; margin-bottom:.75rem; border:1px solid ${n.isRead eq '0' ? '#bfdbfe' : '#e5e7eb'};
                      border-radius:12px; background:${n.isRead eq '0' ? '#eff6ff' : '#fff'};
                      cursor:pointer; transition:background .15s;">
            <div style="display:flex;gap:.75rem;align-items:flex-start;">
              <%-- 타입 아이콘 --%>
              <div style="flex-shrink:0;width:36px;height:36px;border-radius:50%;display:flex;align-items:center;justify-content:center;
                          background:${n.TYPE eq 'loan_overdue' ? '#fee2e2' : n.TYPE eq 'loan_due' ? '#fef9c3' : n.TYPE eq 'reserve_ready' ? '#dcfce7' : n.TYPE eq 'book_request' ? '#ede9fe' : n.TYPE eq 'grade_change' ? '#fce7f3' : '#e0f2fe'};">
                <c:choose>
                  <c:when test="${n.TYPE eq 'loan_overdue'}">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#dc2626" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
                  </c:when>
                  <c:when test="${n.TYPE eq 'loan_due'}">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#ca8a04" stroke-width="2"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
                  </c:when>
                  <c:when test="${n.TYPE eq 'reserve_ready'}">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#16a34a" stroke-width="2"><path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/></svg>
                  </c:when>
                  <c:when test="${n.TYPE eq 'book_request'}">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#7c3aed" stroke-width="2"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/></svg>
                  </c:when>
                  <c:when test="${n.TYPE eq 'grade_change'}">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#db2777" stroke-width="2"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></svg>
                  </c:when>
                  <c:otherwise>
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#0284c7" stroke-width="2"><path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/><path d="M13.73 21a2 2 0 0 1-3.46 0"/></svg>
                  </c:otherwise>
                </c:choose>
              </div>

              <div style="flex:1;min-width:0;">
                <div style="display:flex;align-items:center;gap:.5rem;margin-bottom:.25rem;">
                  <strong style="font-size:.9375rem;">${fn:escapeXml(n.title)}</strong>
                  <c:if test="${n.isRead eq '0'}">
                    <span style="width:7px;height:7px;border-radius:50%;background:#3b82f6;flex-shrink:0;"></span>
                  </c:if>
                </div>
                <p style="margin:0 0 .375rem;font-size:.875rem;color:#374151;white-space:pre-line;">${fn:escapeXml(n.message)}</p>
                <span style="font-size:.8rem;color:#9ca3af;">${n.createdAt}</span>
              </div>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:when>
    <c:otherwise>
      <div style="padding:3rem;text-align:center;color:#9ca3af;border:1px solid #e5e7eb;border-radius:12px;">
        알림이 없습니다.
      </div>
    </c:otherwise>
  </c:choose>
</div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
  $(function () {
    // 개별 클릭 → 읽음 처리
    $('.noti-item').on('click', function () {
      var $item = $(this);
      var notiId = $item.data('noti-id');
      if ($item.hasClass('noti-unread')) {
        $.post('${ctx}/mypage/notifications/' + notiId + '/read')
          .done(function () {
            $item.removeClass('noti-unread')
                 .css({'background':'#fff','border-color':'#e5e7eb'});
            $item.find('span[style*="border-radius:50%"][style*="#3b82f6"]').remove();
            updateHeaderBadge();
          });
      }
    });

    // 전체 읽음
    $('#readAllBtn').on('click', function () {
      $.post('${ctx}/mypage/notifications/read-all')
        .done(function () {
          $('.noti-item.noti-unread').each(function () {
            $(this).removeClass('noti-unread')
                   .css({'background':'#fff','border-color':'#e5e7eb'});
            $(this).find('span[style*="border-radius:50%"][style*="#3b82f6"]').remove();
          });
          updateHeaderBadge(0);
        });
    });

    function updateHeaderBadge(forceCnt) {
      var badge = document.getElementById('notiCount');
      if (!badge) return;
      if (forceCnt === 0) { badge.style.display = 'none'; return; }
      var cnt = $('.noti-item.noti-unread').length;
      if (cnt <= 0) { badge.style.display = 'none'; }
      else { badge.textContent = cnt > 99 ? '99+' : cnt; badge.style.display = ''; }
    }
  });
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>