<%-- /WEB-INF/views/mypage/loans.jsp — 대출정보 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="대출정보" scope="request"/>
<c:set var="pageCss"   value="mypage.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx"  value="${pageContext.request.contextPath}"/>
<c:set var="user" value="${sessionScope.loginUser}"/>
<%--<c:if test="${empty user}"><c:redirect url="/login"/></c:if>--%>

<div class="my-layout">
  <%@ include file="/WEB-INF/views/mypage/_sidebar.jsp" %>

  <div class="my-content">

    <%-- 페이지 헤더 --%>
    <div style="margin-bottom:1.25rem">
      <h2 style="font-size:1.5rem;font-weight:var(--fw-bold)">대출 중인 도서</h2>
      <p style="font-size:.875rem;color:var(--muted-fg);margin-top:.25rem">현재 대출 중인 도서 ${not empty loanList ? loanList.size() : 0}권</p>
    </div>

    <%-- 연체 경고 --%>
    <c:if test="${not empty overdueList && overdueList.size() > 0}">
      <div class="alert alert-danger" style="margin-bottom:1.25rem">
        <svg class="alert-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
        <div>
          <strong>연체 알림</strong><br>
          반납 기한이 지난 도서가 <strong>${overdueList.size()}권</strong> 있습니다. 빠른 시일 내에 반납해 주세요.
        </div>
      </div>
    </c:if>

    <%-- 대출 목록 --%>
    <c:choose>
      <c:when test="${not empty loanList}">
        <c:forEach var="loan" items="${loanList}">
          <div class="loan-card ${loan.overdue ? 'overdue' : ''}">
            <%-- 표지 — 이미지 없어도 크기 유지 --%>
            <a href="${ctx}/book/${loan.bookId}">
              <div class="loan-cover">
                <c:choose>
                  <c:when test="${not empty loan.coverImage}">
                    <img src="${fn:escapeXml(loan.coverImage)}" alt="${fn:escapeXml(loan.bookTitle)}" loading="lazy">
                  </c:when>
                  <c:otherwise>
                    <div class="img-ph img-ph-cover img-ph-sm" aria-hidden="true">
                      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                    </div>
                  </c:otherwise>
                </c:choose>
              </div>
            </a>

            <div class="loan-info">
              <a href="${ctx}/book/${loan.bookId}" class="loan-title">${fn:escapeXml(loan.bookTitle)}</a>
              <p class="loan-author">${fn:escapeXml(loan.author)}</p>
              <div class="loan-due ${loan.overdue ? 'overdue' : (loan.daysLeft <= 3 ? 'soon' : 'ok')}">
                <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                반납일: ${loan.dueDate}
                <c:choose>
                  <c:when test="${loan.overdue}"> (<span>D+${-loan.daysLeft}</span> 연체)</c:when>
                  <c:when test="${loan.daysLeft eq 0}"> (오늘 반납)</c:when>
                  <c:otherwise> (D-${loan.daysLeft})</c:otherwise>
                </c:choose>
              </div>
              <div class="loan-actions">
                <button class="btn btn-outline btn-sm" onclick="extendLoan('${loan.loanId}')"
                        ${loan.extended ? 'disabled' : ''}>
                  ${loan.extended ? '연장 완료' : '대출 연장'}
                </button>
                <button class="btn btn-ghost btn-sm" onclick="returnBook('${loan.loanId}')">반납 처리</button>
              </div>
            </div>
          </div>
        </c:forEach>
      </c:when>
      <c:otherwise>
        <div class="empty-state">
          <div class="empty-icon"><svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg></div>
          <p class="empty-title">대출 중인 도서가 없습니다</p>
          <p class="empty-desc">도서관에서 책을 대출해 보세요</p>
          <a href="${ctx}/search" class="btn btn-primary">도서 검색하기</a>
        </div>
      </c:otherwise>
    </c:choose>

  </div>
</div>

<script>
function extendLoan(id) {
  if (!confirm('대출 기간을 7일 연장하시겠습니까?')) return;
  $.post('${ctx}/mypage/loans/' + id + '/extend')
    .done(function(r){ Toast.success(r.message || '연장되었습니다.'); setTimeout(()=>location.reload(),1000); })
    .fail(function(xhr){ Toast.error(xhr.responseJSON?.message || '연장에 실패했습니다.'); });
}
function returnBook(id) {
  if (!confirm('반납 처리를 하시겠습니까?')) return;
  $.post('${ctx}/mypage/loans/' + id + '/return')
    .done(function(r){ Toast.success(r.message || '반납 처리되었습니다.'); setTimeout(()=>location.reload(),1000); })
    .fail(function(xhr){ Toast.error(xhr.responseJSON?.message || '처리에 실패했습니다.'); });
}
</script>
<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
