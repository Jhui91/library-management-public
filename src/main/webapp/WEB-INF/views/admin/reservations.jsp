<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="예약 관리" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="admin-wrap">
  <h1 style="margin-bottom:1.5rem;">예약 관리</h1>
  <p style="margin-bottom:1.5rem; color:#666; font-size:.9rem;">도서별 예약 현황 (대기 중 / 준비 완료)</p>

  <c:choose>
    <c:when test="${not empty reservationList}">

      <c:set var="prevBookId" value="-1"/>
      <c:forEach var="r" items="${reservationList}" varStatus="vs">

        <%-- 도서가 바뀔 때 새 카드 헤더 출력 --%>
        <c:if test="${r.bookId ne prevBookId}">
          <%-- 이전 카드 닫기 (첫 번째 제외) --%>
          <c:if test="${prevBookId ne -1}">
            </div><%-- .book-reserve-group --%>
          </c:if>

          <div class="book-reserve-group" style="border:1px solid #ddd; border-radius:12px; margin-bottom:1.5rem; overflow:hidden;">
            <%-- 도서 헤더 --%>
            <div style="display:flex; gap:1rem; padding:1rem; background:#f8f9fa; border-bottom:1px solid #eee; align-items:center;">
              <div style="width:60px; flex-shrink:0;">
                <c:choose>
                  <c:when test="${not empty r.image}">
                    <img src="${fn:escapeXml(r.image)}" alt="${fn:escapeXml(r.title)}"
                         style="width:60px; height:80px; object-fit:cover; border-radius:6px;">
                  </c:when>
                  <c:otherwise>
                    <div style="width:60px; height:80px; background:#e9ecef; border-radius:6px; display:flex; align-items:center; justify-content:center; font-size:.75rem; color:#999;">없음</div>
                  </c:otherwise>
                </c:choose>
              </div>
              <div>
                <h3 style="margin:0 0 .25rem 0; font-size:1rem;">${fn:escapeXml(r.title)}</h3>
                <p style="margin:0; color:#666; font-size:.875rem;">${fn:escapeXml(r.author)}</p>
              </div>
            </div>

            <%-- 예약자 목록 헤더 --%>
            <div style="padding:.5rem 1rem; background:#fff; border-bottom:1px solid #f0f0f0;">
              <table style="width:100%; border-collapse:collapse; font-size:.875rem;">
                <thead>
                  <tr style="color:#888; font-weight:600;">
                    <th style="padding:.4rem .5rem; text-align:left;">순위</th>
                    <th style="padding:.4rem .5rem; text-align:left;">예약자</th>
                    <th style="padding:.4rem .5rem; text-align:left;">예약일</th>
                    <th style="padding:.4rem .5rem; text-align:left;">상태</th>
                    <th style="padding:.4rem .5rem; text-align:left;">만료일</th>
                    <th style="padding:.4rem .5rem; text-align:left;">작업</th>
                  </tr>
                </thead>
                <tbody id="tbody-book-${r.bookId}">
          <c:set var="prevBookId" value="${r.bookId}"/>
        </c:if>

          <%-- 예약자 행 --%>
          <tr style="border-top:1px solid #f5f5f5;">
            <td style="padding:.6rem .5rem;">
              <c:choose>
                <c:when test="${r.status eq 'waiting'}">
                  <span style="font-weight:700; color:#0d6efd;">${r.waitRank}순위</span>
                </c:when>
                <c:otherwise>
                  <span style="color:#198754; font-weight:700;">준비완료</span>
                </c:otherwise>
              </c:choose>
            </td>
            <td style="padding:.6rem .5rem;">${fn:escapeXml(r.userName)}</td>
            <td style="padding:.6rem .5rem; font-size:.8rem; color:#666;">${r.reservedAt}</td>
            <td style="padding:.6rem .5rem;">
              <c:choose>
                <c:when test="${r.status eq 'waiting'}">
                  <span style="display:inline-block; padding:.2rem .6rem; background:#fff3cd; color:#856404; border-radius:999px; font-size:.8rem;">대기 중</span>
                </c:when>
                <c:when test="${r.status eq 'ready'}">
                  <span style="display:inline-block; padding:.2rem .6rem; background:#d1e7dd; color:#0f5132; border-radius:999px; font-size:.8rem;">대출 가능</span>
                </c:when>
              </c:choose>
            </td>
            <td style="padding:.6rem .5rem; font-size:.8rem; color:#666;">
              <c:choose>
                <c:when test="${not empty r.expiredAt}">${r.expiredAt}</c:when>
                <c:otherwise>—</c:otherwise>
              </c:choose>
            </td>
            <td style="padding:.6rem .5rem;">
              <c:if test="${r.status eq 'waiting' and r.waitRank eq 1}">
                <button type="button"
                        class="readyReservationBtn"
                        data-reserve-id="${r.reserveId}"
                        style="padding:.35rem .7rem; border:1px solid #0d6efd; background:white; color:#0d6efd; border-radius:6px; cursor:pointer; font-size:.8rem;">
                  준비 완료
                </button>
              </c:if>
              <c:if test="${r.status eq 'ready'}">
                <button type="button"
                        class="completeReservationBtn"
                        data-reserve-id="${r.reserveId}"
                        style="padding:.35rem .7rem; border:1px solid #198754; background:white; color:#198754; border-radius:6px; cursor:pointer; font-size:.8rem;">
                  완료 처리
                </button>
              </c:if>
            </td>
          </tr>

      </c:forEach>

      <%-- 마지막 카드 닫기 --%>
      <c:if test="${not empty reservationList}">
                </tbody>
              </table>
            </div>
          </div><%-- .book-reserve-group --%>
      </c:if>

    </c:when>
    <c:otherwise>
      <div style="padding:2rem; border:1px solid #eee; border-radius:12px; color:#777; text-align:center;">
        현재 예약 중인 도서가 없습니다.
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
          alert('준비 완료 처리에 실패했습니다.');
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
