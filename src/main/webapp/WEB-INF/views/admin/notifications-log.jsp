<%-- /WEB-INF/views/admin/notifications-log.jsp — 알림 발송 로그 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="알림 발송 로그" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div style="margin-bottom:1.5rem">
  <h1 style="font-size:1.375rem;font-weight:var(--fw-bold);margin-bottom:.25rem">알림 발송 로그</h1>
  <p style="font-size:.875rem;color:var(--muted-fg)">전체 알림 발송 내역을 확인할 수 있습니다.</p>
</div>

<div class="admin-table-card">
  <div class="admin-table-header">
    <span class="admin-table-title">발송 이력</span>
    <a href="${ctx}/admin/notifications" class="btn btn-ghost btn-sm">알림 발송으로 돌아가기</a>
  </div>

  <div class="table-wrap">
    <table class="data-table">
      <thead>
        <tr>
          <th>알림 ID</th>
          <th>회원 ID</th>
          <th>유형</th>
          <th>제목</th>
          <th>내용</th>
          <th>읽음 여부</th>
          <th>발송일시</th>
        </tr>
      </thead>
      <tbody>
        <c:choose>
          <c:when test="${not empty notificationList}">
            <c:forEach var="n" items="${notificationList}">
              <tr>
                <td style="color:var(--muted-fg)">${n.notiId}</td>
                <td>${n.userId}</td>
                <td>
                  <c:choose>
                    <c:when test="${n.TYPE eq 'loan_overdue'}">
                      <span class="badge badge-rejected">연체 알림</span>
                    </c:when>
                    <c:when test="${n.TYPE eq 'loan_due'}">
                      <span class="badge" style="background:#fef9c3;color:#92400e">반납 임박</span>
                    </c:when>
                    <c:when test="${n.TYPE eq 'loan_approved'}">
                      <span class="badge badge-available">대출 승인</span>
                    </c:when>
                    <c:when test="${n.TYPE eq 'loan_rejected'}">
                      <span class="badge badge-rejected">대출 반려</span>
                    </c:when>
                    <c:when test="${n.TYPE eq 'reserve_ready'}">
                      <span class="badge badge-approved">예약 준비</span>
                    </c:when>
                    <c:when test="${n.TYPE eq 'book_request'}">
                      <span class="badge badge-purple">희망도서</span>
                    </c:when>
                    <c:when test="${n.TYPE eq 'report_result'}">
                      <span class="badge" style="background:#fff7ed;color:#c2410c">서가부재</span>
                    </c:when>
                    <c:when test="${n.TYPE eq 'grade_change'}">
                      <span class="badge" style="background:#fce7f3;color:#9d174d">등급 변경</span>
                    </c:when>
                    <c:when test="${n.TYPE eq 'system'}">
                      <span class="badge badge-blue">시스템</span>
                    </c:when>
                    <c:otherwise>
                      <span class="badge badge-outline">${n.TYPE}</span>
                    </c:otherwise>
                  </c:choose>
                </td>
                <td>${fn:escapeXml(n.title)}</td>
                <td style="max-width:20rem;white-space:normal;word-break:break-all;font-size:.8125rem;color:var(--muted-fg)">
                  ${fn:escapeXml(n.message)}
                </td>
                <td>
                  <c:choose>
                    <c:when test="${n.isRead eq '1'}">
                      <span style="color:#16a34a;font-weight:600;">읽음</span>
                    </c:when>
                    <c:otherwise>
                      <span style="color:#f59e0b;font-weight:600;">안 읽음</span>
                    </c:otherwise>
                  </c:choose>
                </td>
                <td style="white-space:nowrap;color:var(--muted-fg);font-size:.8rem">${n.createdAt}</td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <tr>
              <td colspan="7" style="text-align:center;padding:3rem;color:var(--muted-fg)">
                발송된 알림 기록이 없습니다.
              </td>
            </tr>
          </c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>
</div>

<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
