<%-- /WEB-INF/views/mypage/reservations.jsp — 예약정보 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="예약정보" scope="request"/>
<c:set var="pageCss"   value="mypage.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<%--<c:if test="${empty sessionScope.loginUser}"><c:redirect url="/login"/></c:if>--%>

<div class="my-layout">
  <%@ include file="/WEB-INF/views/mypage/_sidebar.jsp" %>
  <div class="my-content">

    <div style="margin-bottom:1.25rem">
      <h2 style="font-size:1.5rem;font-weight:var(--fw-bold)">예약정보</h2>
      <p style="font-size:.875rem;color:var(--muted-fg);margin-top:.25rem">예약 중인 도서 ${not empty reserveList ? reserveList.size() : 0}권</p>
    </div>

    <%-- 대출 가능 알림 (status = ready) --%>
    <c:if test="${not empty readyList}">
      <div class="alert alert-info" style="margin-bottom:1.25rem">
        <svg class="alert-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
        대출 가능한 예약 도서가 <strong>${readyList.size()}권</strong> 있습니다. 빨리 대출하세요!
      </div>
    </c:if>

    <c:choose>
      <c:when test="${not empty reserveList}">
        <c:forEach var="rsv" items="${reserveList}">
          <div class="reserve-card">
            <a href="${ctx}/book/${rsv.bookId}">
              <div class="reserve-cover">
                <c:choose>
                  <c:when test="${not empty rsv.image}">
                    <img src="${fn:escapeXml(rsv.image)}" alt="" loading="lazy">
                  </c:when>
                  <c:otherwise>
                    <div class="img-ph img-ph-cover img-ph-sm" aria-hidden="true">
                      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                    </div>
                  </c:otherwise>
                </c:choose>
              </div>
            </a>
            <div class="reserve-info">
              <a href="${ctx}/book/${rsv.bookId}" class="reserve-title">${fn:escapeXml(rsv.bookTitle)}</a>
              <p style="font-size:.875rem;color:var(--muted-fg);margin-bottom:.5rem">${fn:escapeXml(rsv.author)}</p>
              <p style="font-size:.875rem;color:var(--muted-fg);margin-bottom:.625rem">예약일: ${rsv.reservedAt}</p>
              <c:if test="${not empty rsv.expiredAt}">
                <p style="font-size:.8125rem;color:var(--warning);margin-bottom:.625rem">대출 가능 기한: ${rsv.expiredAt}</p>
              </c:if>
              <div class="reserve-rank">
                <c:choose>
                  <c:when test="${rsv.status eq 'ready'}">  <span class="badge badge-available">대출 가능</span></c:when>
                  <c:when test="${rsv.status eq 'waiting'}"><span style="font-size:.875rem">대기 순서: <strong>${rsv.waitRank}번째</strong></span></c:when>
                  <c:otherwise><span class="badge badge-secondary">${rsv.status}</span></c:otherwise>
                </c:choose>
              </div>
              <div style="margin-top:.625rem;display:flex;gap:.5rem">
                <c:if test="${rsv.status eq 'ready'}">
                  <button class="btn btn-primary btn-sm" onclick="borrowReady('${rsv.reserveId}')">대출 신청</button>
                </c:if>
                <button class="btn btn-ghost btn-sm" onclick="cancelReserve('${rsv.reserveId}')">예약 취소</button>
              </div>
            </div>
          </div>
        </c:forEach>
      </c:when>
      <c:otherwise>
        <div class="empty-state">
          <div class="empty-icon"><svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg></div>
          <p class="empty-title">예약 중인 도서가 없습니다</p>
          <a href="${ctx}/search" class="btn btn-primary">도서 검색하기</a>
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
function cancelReserve(id) {
  if (!confirm('예약을 취소하시겠습니까?')) return;
  $.ajax({ url: '${ctx}/mypage/reservations/' + id, type: 'DELETE' })
    .done(function(r){ Toast.success('예약이 취소되었습니다.'); setTimeout(()=>location.reload(),1000); })
    .fail(function(){ Toast.error('처리에 실패했습니다.'); });
}
function borrowReady(id) {
  $.post('${ctx}/mypage/reservations/' + id + '/borrow')
    .done(function(r){ Toast.success('대출 신청이 완료되었습니다.'); setTimeout(()=>location.reload(),1000); })
    .fail(function(){ Toast.error('처리에 실패했습니다.'); });
}
</script>
<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
