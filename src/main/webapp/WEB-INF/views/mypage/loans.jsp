<%-- /WEB-INF/views/mypage/loans.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="내 대출 목록" scope="request"/>
<c:set var="pageCss" value="mypage.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="my-layout">
<%@ include file="/WEB-INF/views/mypage/_sidebar.jsp" %>
<div class="my-content">
  <h1 style="margin-bottom:1.5rem;">내 대출 목록</h1>

  <%-- 승인 대기 섹션 --%>
  <section style="margin-bottom:2rem;">
    <h2 style="margin-bottom:1rem;">대출 신청 대기</h2>

    <c:choose>
      <c:when test="${not empty pendingLoans}">
        <div class="card-list">
          <c:forEach var="loan" items="${pendingLoans}">
            <div class="card" style="padding:1rem; margin-bottom:1rem; border:1px solid #ddd; border-radius:12px;">
              <div style="display:flex; gap:1rem;">
                <div style="width:90px; flex-shrink:0;">
                  <c:choose>
                    <c:when test="${not empty loan.image}">
                      <img src="${fn:escapeXml(loan.image)}" alt="${fn:escapeXml(loan.title)}"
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
                  <h3 style="margin:0 0 .5rem 0;">${fn:escapeXml(loan.title)}</h3>
                  <p style="margin:0 0 .5rem 0; color:#666;">${fn:escapeXml(loan.author)}</p>
                  <p style="margin:0 0 .5rem 0;">
                    <span style="display:inline-block; padding:.25rem .5rem; background:#fff3cd; color:#856404; border-radius:999px; font-size:.875rem;">
                      승인 대기 중
                    </span>
                  </p>
                  <p style="margin:0; color:#888; font-size:.9rem;">
                    관리자 승인 후 대출이 시작됩니다.
                  </p>
                </div>
              </div>
            </div>
          </c:forEach>
        </div>
      </c:when>
      <c:otherwise>
        <div style="padding:1rem; border:1px solid #eee; border-radius:12px; color:#777;">
          대출 신청 대기 중인 도서가 없습니다.
        </div>
      </c:otherwise>
    </c:choose>
  </section>

  <%-- 대출 중 / 연체 섹션 --%>
  <section>
    <h2 style="margin-bottom:1rem;">대출 중인 도서</h2>

    <c:choose>
      <c:when test="${not empty borrowingLoans}">
        <div class="card-list">
          <c:forEach var="loan" items="${borrowingLoans}">
            <div class="card" style="padding:1rem; margin-bottom:1rem; border:1px solid #ddd; border-radius:12px;">
              <div style="display:flex; gap:1rem;">
                <div style="width:90px; flex-shrink:0;">
                  <c:choose>
                    <c:when test="${not empty loan.image}">
                      <img src="${fn:escapeXml(loan.image)}" alt="${fn:escapeXml(loan.title)}"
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
                  <h3 style="margin:0 0 .5rem 0;">${fn:escapeXml(loan.title)}</h3>
                  <p style="margin:0 0 .5rem 0; color:#666;">${fn:escapeXml(loan.author)}</p>

                  <%-- 반납예정일 + 상태 배지 --%>
                  <p style="margin:0 0 .4rem 0;">
                    <strong>반납예정일:</strong>
                    <c:choose>
                      <c:when test="${loan.status eq 'overdue'}">
                        <span style="color:#842029; font-weight:600;">${loan.dueDate}</span>
                      </c:when>
                      <c:when test="${loan.remainingDays le 3}">
                        <span style="color:#c05300; font-weight:600;">${loan.dueDate}</span>
                      </c:when>
                      <c:otherwise>${loan.dueDate}</c:otherwise>
                    </c:choose>
                  </p>

                  <p style="margin:0 0 .5rem 0;">
                    <c:choose>
                      <c:when test="${loan.status eq 'overdue'}">
                        <span style="display:inline-block; padding:.25rem .6rem; background:#f8d7da; color:#842029; border-radius:999px; font-size:.875rem; font-weight:600;">
                          연체 ${loan.overdueDays}일
                        </span>
                      </c:when>
                      <c:when test="${loan.remainingDays eq 0}">
                        <span style="display:inline-block; padding:.25rem .6rem; background:#fff3cd; color:#856404; border-radius:999px; font-size:.875rem; font-weight:600;">
                          오늘 반납 마감
                        </span>
                      </c:when>
                      <c:when test="${loan.remainingDays le 3}">
                        <span style="display:inline-block; padding:.25rem .6rem; background:#fff3cd; color:#856404; border-radius:999px; font-size:.875rem; font-weight:600;">
                          반납 임박 (D-${loan.remainingDays})
                        </span>
                      </c:when>
                      <c:otherwise>
                        <span style="display:inline-block; padding:.25rem .6rem; background:#d1e7dd; color:#0f5132; border-radius:999px; font-size:.875rem;">
                          대출 중 (D-${loan.remainingDays})
                        </span>
                      </c:otherwise>
                    </c:choose>
                  </p>

                  <div style="display:flex; gap:.5rem; align-items:center; flex-wrap:wrap;">
                    <c:if test="${loan.status eq 'active' and loan.extended eq 0}">
                      <button type="button"
                              class="extend-btn"
                              data-loan-id="${loan.loanId}"
                              style="padding:.55rem .9rem; border:none; border-radius:8px; background:#0d6efd; color:white; cursor:pointer;">
                        7일 연장
                      </button>
                    </c:if>

                    <c:if test="${loan.extended eq 1 and loan.status eq 'active'}">
                      <span style="font-size:.9rem; color:#888;">이미 연장한 도서입니다.</span>
                    </c:if>

                    <c:if test="${loan.status eq 'overdue'}">
                      <span style="font-size:.9rem; color:#c00; font-weight:600;">⚠ 연체 중 — 반납만 가능합니다.</span>
                    </c:if>

                    <%-- 반납 버튼 --%>
                    <button type="button"
                            class="return-btn"
                            data-loan-id="${loan.loanId}"
                            style="padding:.55rem .9rem; border:none; border-radius:8px; background:#6c757d; color:white; cursor:pointer;">
                      반납
                    </button>
                  </div>
                </div>
              </div>
            </div>
          </c:forEach>
        </div>
      </c:when>
      <c:otherwise>
        <div style="padding:1rem; border:1px solid #eee; border-radius:12px; color:#777;">
          현재 대출 중인 도서가 없습니다.
        </div>
      </c:otherwise>
    </c:choose>
  </section>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
  $(function () {
    $('.extend-btn').on('click', function () {
      const loanId = $(this).data('loan-id');
      $.post('${ctx}/mypage/loans/' + loanId + '/extend')
        .done(function (res) {
          alert(res.message || '대출 연장이 완료되었습니다.');
          location.reload();
        })
        .fail(function (xhr) {
          alert(xhr.responseJSON?.message || '대출 연장에 실패했습니다.');
        });
    });

    $('.return-btn').on('click', function () {
      if (!confirm('반납 처리하시겠습니까?')) return;
      const loanId = $(this).data('loan-id');
      $.post('${ctx}/mypage/loans/' + loanId + '/return')
        .done(function (res) {
          alert(res.message || '반납 처리가 완료되었습니다.');
          location.reload();
        })
        .fail(function (xhr) {
          alert(xhr.responseJSON?.message || '반납 처리에 실패했습니다.');
        });
    });
  });
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>