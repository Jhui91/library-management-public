<%-- /WEB-INF/views/mypage/reservations.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="내 예약 목록" scope="request"/>
<c:set var="pageCss" value="mypage.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="my-layout">
<%@ include file="/WEB-INF/views/mypage/_sidebar.jsp" %>
<div class="my-content">
  <h1 style="margin-bottom:1.5rem;">내 예약 목록</h1>

  <c:choose>
    <c:when test="${not empty reservationList}">
      <div class="card-list">
        <c:forEach var="r" items="${reservationList}">
          <div class="card" style="padding:1rem; margin-bottom:1rem; border:1px solid #ddd; border-radius:12px;">
            <div style="display:flex; gap:1rem;">
              <div style="width:90px; flex-shrink:0;">
                <c:choose>
                  <c:when test="${not empty r.image}">
                    <img src="${fn:escapeXml(r.image)}" alt="${fn:escapeXml(r.title)}"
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
                <p style="margin:0 0 .5rem 0; color:#666;">${fn:escapeXml(r.author)}</p>

                <c:choose>
                  <c:when test="${r.status eq 'waiting'}">
                    <p style="margin:0 0 .5rem 0;">
                      <span style="display:inline-block; padding:.25rem .5rem; background:#fff3cd; color:#856404; border-radius:999px; font-size:.875rem;">
                        예약 대기
                      </span>
                    </p>
                    <p style="margin:0 0 .5rem 0; font-size:.95rem;">
                      대기 순번: <strong>${r.waitRank}</strong>번
                    </p>

                    <button type="button"
                            class="cancel-reserve-btn"
                            data-reserve-id="${r.reserveId}"
                            style="padding:.55rem .9rem; border:none; border-radius:8px; background:#dc3545; color:white; cursor:pointer;">
                      예약 취소
                    </button>
                  </c:when>

                  <c:when test="${r.status eq 'ready'}">
                    <p style="margin:0 0 .5rem 0;">
                      <span style="display:inline-block; padding:.25rem .5rem; background:#d1e7dd; color:#0f5132; border-radius:999px; font-size:.875rem;">
                        대출 가능
                      </span>
                    </p>
                    <p style="margin:0 0 .75rem 0; font-size:.95rem;">
                      만료 기한: <strong>${r.expiredAt}</strong>
                    </p>

                    <div style="display:flex; gap:.5rem;">
                      <button type="button"
                              class="borrow-ready-btn"
                              data-reserve-id="${r.reserveId}"
                              style="padding:.55rem .9rem; border:none; border-radius:8px; background:#0d6efd; color:white; cursor:pointer;">
                        대출 신청
                      </button>
                      <button type="button"
                              class="cancel-reserve-btn"
                              data-reserve-id="${r.reserveId}"
                              style="padding:.55rem .9rem; border:none; border-radius:8px; background:#dc3545; color:white; cursor:pointer;">
                        예약 취소
                      </button>
                    </div>
                  </c:when>
                </c:choose>
              </div>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:when>
    <c:otherwise>
      <div style="padding:1rem; border:1px solid #eee; border-radius:12px; color:#777;">
        현재 예약 중인 도서가 없습니다.
      </div>
    </c:otherwise>
  </c:choose>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
  $(function () {
    $('.cancel-reserve-btn').on('click', function () {
      const $btn = $(this);
      const reserveId = $btn.data('reserve-id');
      // ready 상태일 경우 같은 카드의 대출 신청 버튼도 함께 비활성화
      const $card = $btn.closest('.card');
      $card.find('.cancel-reserve-btn, .borrow-ready-btn').prop('disabled', true);

      $.post('${ctx}/mypage/reservations/' + reserveId)
        .done(function (res) {
          alert(res.message || '예약이 취소되었습니다.');
          location.reload();
        })
        .fail(function (xhr) {
          $card.find('.cancel-reserve-btn, .borrow-ready-btn').prop('disabled', false);
          alert(xhr.responseJSON?.message || '예약 취소에 실패했습니다.');
        });
    });

    $('.borrow-ready-btn').on('click', function () {
      const $btn = $(this);
      const reserveId = $btn.data('reserve-id');
      const $card = $btn.closest('.card');
      $card.find('.cancel-reserve-btn, .borrow-ready-btn').prop('disabled', true);

      $.post('${ctx}/mypage/reservations/' + reserveId + '/borrow')
        .done(function (res) {
          alert(res.message || '대출 신청이 완료되었습니다.');
          location.reload();
        })
        .fail(function (xhr) {
          $card.find('.cancel-reserve-btn, .borrow-ready-btn').prop('disabled', false);
          alert(xhr.responseJSON?.message || '대출 신청에 실패했습니다.');
        });
    });
  });
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>