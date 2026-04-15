<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="예약 관리" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="admin-wrap">
  <h1 style="margin-bottom:1rem;">예약 관리</h1>

  <c:choose>
    <c:when test="${not empty waitingReservationList}">
      <div style="display:flex; flex-direction:column; gap:1rem;">
        <c:forEach var="r" items="${waitingReservationList}">
          <div style="border:1px solid #ddd; border-radius:12px; padding:1rem;">
            <div style="display:flex; gap:1rem;">
              <div style="width:90px; flex-shrink:0;">
                <c:choose>
                  <c:when test="${not empty r.image}">
                    <img src="${fn:escapeXml(r.image)}"
                         alt="${fn:escapeXml(r.title)}"
                         style="width:90px; height:120px; object-fit:cover; border-radius:8px;">
                  </c:when>
                  <c:otherwise>
                    <div style="width:90px; height:120px; background:#f3f3f3; border-radius:8px; display:flex; align-items:center; justify-content:center;">
                      표지 없음
                    </div>
                  </c:otherwise>
                </c:choose>
              </div>

              <div style="flex:1;">
                <h3 style="margin:0 0 .5rem 0;">${fn:escapeXml(r.title)}</h3>
                <p style="margin:0 0 .35rem 0;">${fn:escapeXml(r.author)}</p>
                <p style="margin:0 0 .35rem 0;">예약자 ID: ${r.userId}</p>
                <p style="margin:0 0 .75rem 0;">예약일: ${r.reservedAt}</p>

                <button type="button"
                        class="readyReservationBtn"
                        data-reserve-id="${r.reserveId}"
                        style="padding:.55rem .9rem; margin-right:.5rem;">
                  준비 완료(ready)
                </button>

                <button type="button"
                        class="completeReservationBtn"
                        data-reserve-id="${r.reserveId}"
                        style="padding:.55rem .9rem;">
                  완료 처리
                </button>
              </div>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:when>
    <c:otherwise>
      <div style="padding:1rem; border:1px solid #eee; border-radius:12px; color:#777;">
        현재 대기 중인 예약이 없습니다.
      </div>
    </c:otherwise>
  </c:choose>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
  $(function () {
    $('.readyReservationBtn').on('click', function () {
      const reserveId = $(this).data('reserve-id');

      $.post('${ctx}/admin/reservations/' + reserveId + '/ready')
        .done(function (res) {
          alert(res.message || '예약 도서를 준비 상태로 변경했습니다.');
          location.reload();
        })
        .fail(function () {
          alert('ready 처리에 실패했습니다.');
        });
    });

    $('.completeReservationBtn').on('click', function () {
      const reserveId = $(this).data('reserve-id');

      $.post('${ctx}/admin/reservations/' + reserveId + '/complete')
        .done(function (res) {
          alert(res.message || '완료 처리되었습니다.');
          location.reload();
        })
        .fail(function () {
          alert('완료 처리에 실패했습니다.');
        });
    });
  });
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>