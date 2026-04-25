<%-- /WEB-INF/views/admin/dashboard.jsp — 관리자 대시보드 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="대시보드" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>

<style>
.bar-chart{
  height: 220px;
  display: flex;
  align-items: flex-end;
  gap: 12px;
  padding: 12px 0 0;
}

.bar-wrap{
  flex: 1;
  height: 100%;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: flex-end;
}

.bar-value{
  font-size: 13px;
  color: #64748b;
  margin-bottom: 6px;
  font-weight: 600;
}

.bar-fill{
  width: 100%;
  max-width: 82px;
  border-radius: 8px 8px 0 0;
  transition: height .6s ease;

  height: 0;
}

.bar-label{
  margin-top: 8px;
  font-size: 13px;
  color: #64748b;
  text-align: center;
}
</style>
<div style="margin-bottom:1.5rem">
  <h1 style="font-size:1.5rem;font-weight:var(--fw-bold);margin-bottom:.25rem">대시보드</h1>
  <p style="font-size:.875rem;color:var(--muted-fg)">도서관 운영 현황을 한눈에 확인하세요</p>
</div>

<%-- 통계 카드 4개 --%>
<div class="admin-stats-grid">
  <div class="admin-stat-card" onclick="location.href='${ctx}/admin/books'" style="cursor: pointer;">
    <div class="admin-stat-header">
      <span class="admin-stat-label">전체 장서</span>
      <div class="admin-stat-icon blue"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg></div>
    </div>
    <div class="admin-stat-value">${not empty totalBooks ? totalBooks : 0}</div>
    <div class="admin-stat-change up">↑ 이번 달 ${not empty newBooksThisMonth ? newBooksThisMonth : 0}권 추가</div>
  </div>
  <div class="admin-stat-card" onclick="location.href='${ctx}/admin/loans'" style="cursor: pointer;">
    <div class="admin-stat-header">
      <span class="admin-stat-label">대출 중</span>
      <div class="admin-stat-icon green"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/><path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/></svg></div>
    </div>
    <div class="admin-stat-value">${not empty currentLoans ? currentLoans : 0}</div>
    <div class="admin-stat-change" style="color:var(--muted-fg)">연체 ${not empty overdueCount ? overdueCount : 0}건</div>
  </div>
  <div class="admin-stat-card" onclick="location.href='${ctx}/admin/users'" style="cursor: pointer;">
    <div class="admin-stat-header">
      <span class="admin-stat-label">전체 회원</span>
      <div class="admin-stat-icon amber"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg></div>
    </div>
    <div class="admin-stat-value">${not empty totalUsers ? totalUsers : 0}</div>
    <div class="admin-stat-change up">↑ 이번 달 ${not empty newUsersThisMonth ? newUsersThisMonth : 0}명</div>
  </div>
  <div class="admin-stat-card" onclick="location.href='${ctx}/admin/reports'" style="cursor: pointer;">
    <div class="admin-stat-header">
      <span class="admin-stat-label">처리 대기</span>
      <div class="admin-stat-icon red"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"/><line x1="12" y1="9" x2="12" y2="13"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg></div>
    </div>
    <div class="admin-stat-value">${not empty pendingCount ? pendingCount : 0}</div>
    <div class="admin-stat-change" style="color:var(--muted-fg)">신고·희망도서 합산</div>
  </div>
</div>

<%-- 차트 영역 --%>
<div class="admin-chart-grid">

  <%-- 카테고리별 도서 현황 --%>
  <div class="admin-chart-card">
    <div class="admin-chart-title">카테고리별 도서 현황</div>
    <div class="bar-chart" id="categoryChart">
      <%-- JS로 채움 --%>
    </div>
  </div>

  <%-- 등급별 이용자 수 --%>
  <div class="admin-chart-card">
    <div class="admin-chart-title">등급별 이용자 수</div>
    <div class="bar-chart" id="gradeChart">
    </div>
  </div>

</div>

<%-- 하단 2열 --%>
<div style="display:grid;grid-template-columns:1fr;gap:1.25rem">
  <style>@media(min-width:1024px){.admin-bottom-grid{grid-template-columns:1fr 1fr!important}}</style>
  <div style="display:grid;gap:1.25rem" class="admin-bottom-grid">

    <%-- 최근 신규 도서 --%>
    <div class="admin-table-card">
      <div class="admin-table-header">
        <span class="admin-table-title">최근 신규 도서</span>
        <a href="${ctx}/admin/books" class="btn btn-ghost btn-sm">전체보기</a>
      </div>
      <div class="table-wrap">
        <table class="data-table">
          <thead><tr><th>표지</th><th>제목</th><th>저자</th><th>등록일</th></tr></thead>
          <tbody>
            <c:choose>
              <c:when test="${not empty recentBooks}">
                <c:forEach var="b" items="${recentBooks}" begin="0" end="3">
                  <tr>
                    <td class="td-cover">
                      <c:choose>
                        <c:when test="${not empty b.image}"><img src="${fn:escapeXml(b.image)}" alt=""></c:when>
                        <c:otherwise><div class="img-ph img-ph-cover" style="width:2.5rem;height:3.25rem;border-radius:var(--radius-sm)" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg></div></c:otherwise>
                      </c:choose>
                    </td>
                    <td><a href="${ctx}/book/${b.bookId}/view" style="color:var(--primary)">${fn:escapeXml(b.title)}</a></td>
                    <td style="color:var(--muted-fg)">${fn:escapeXml(b.author)}</td>
                    <td style="color:var(--muted-fg)">${b.createdAt.substring(0,10)}</td>
                  </tr>
                </c:forEach>
              </c:when>
              <c:otherwise>
                <tr><td colspan="4" style="text-align:center;color:var(--muted-fg);padding:2rem">등록된 도서가 없습니다.</td></tr>
              </c:otherwise>
            </c:choose>
          </tbody>
        </table>
      </div>
    </div>

    <%-- 최근 공지사항 --%>
    <div class="admin-table-card">
      <div class="admin-table-header">
        <span class="admin-table-title">최근 공지사항</span>
        <a href="${ctx}/admin/notices" class="btn btn-ghost btn-sm">전체보기</a>
      </div>
      <div class="table-wrap">
        <table class="data-table">
          <thead><tr><th></th><th>제목</th><th>카테고리</th><th>조회수</th><th>작성일</th></tr></thead>
          <tbody>
            <c:choose>
              <c:when test="${not empty recentNotices}">
                <c:forEach var="n" items="${recentNotices}" begin="0" end="3">
                  <tr>
                    <td>
                      <c:if test="${n.isFeatured == 1}">
                        <svg viewBox="0 0 16 16" width="14" height="14" fill="currentColor" style="color:#3b5bdb;flex-shrink:0;vertical-align:text-bottom;margin-right:.1rem" title="상단 고정">
                          <path d="M4.146.146A.5.5 0 0 1 4.5 0h7a.5.5 0 0 1 .5.5c0 .68-.342 1.174-.646 1.479-.126.125-.25.224-.354.298v4.431l.078.048c.203.127.476.314.751.555C12.36 7.775 13 8.527 13 9.5a.5.5 0 0 1-.5.5h-4v4.5c0 .276-.224 1.5-.5 1.5s-.5-1.224-.5-1.5V10h-4a.5.5 0 0 1-.5-.5c0-.973.64-1.725 1.17-2.189A5.921 5.921 0 0 1 5 6.708V2.277a2.77 2.77 0 0 1-.354-.298C4.342 1.674 4 1.179 4 .5a.5.5 0 0 1 .146-.354z"/>
                        </svg>
                      </c:if>
                    </td>
                    <td><a href="${ctx}/notices/${n.noticeId}" style="color:var(--primary)">${fn:escapeXml(n.title)}</a></td>
                    <td style="color:var(--muted-fg)">
                      <c:choose>
                        <c:when test="${n.category eq 'notice'}">      <span class="badge badge-outline">공지사항</span></c:when>
                        <c:when test="${n.category eq 'announcement'}"><span class="badge badge-outline">공고공모</span></c:when>
                        <c:otherwise><span class="badge badge-outline">${fn:escapeXml(n.category)}</span></c:otherwise>
                      </c:choose>
                    </td>
                    <td style="color:var(--muted-fg)">${n.viewCount}</td>
                    <td style="color:var(--muted-fg)">${n.createdAt.toString().substring(0,10)}</td>
                  </tr>
                </c:forEach>
              </c:when>
              <c:otherwise>
                <tr><td colspan="4" style="text-align:center;color:var(--muted-fg);padding:2rem">등록된 공지사항이 없습니다.</td></tr>
              </c:otherwise>
            </c:choose>
          </tbody>
        </table>
      </div>
    </div>

  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
/* 간단 CSS 막대 차트 */
function renderBarChart(containerId, data, color) {
  var max = Math.max.apply(null, data.map(function(d){ return d.value; }));
  var $c = $('#' + containerId).empty();
  data.forEach(function(d) {
    var pct = max > 0 ? Math.round(d.value / max * 100) : 0;
    $c.append(
      '<div class="bar-wrap">' +
        '<div class="bar-value">' + d.value + '</div>' +
        '<div class="bar-fill" style="height:' + pct + '%;background:' + (color||'var(--primary)') + '"></div>' +
        '<div class="bar-label">' + d.name + '</div>' +
      '</div>'
    );
  });
}

$(function () {
  var category = [
    <c:forEach var="item" items="${booksByCategory}" varStatus="vs">
      {name:'${fn:escapeXml(item.name)}', value:${item.value}}<c:if test="${!vs.last}">,</c:if>
    </c:forEach>
  ];
  var grade = [
    <c:forEach var="item" items="${usersByGrade}" varStatus="vs">
      {name:'${fn:escapeXml(item.name)}', value:${item.value}}<c:if test="${!vs.last}">,</c:if>
    </c:forEach>
  ];
  renderBarChart('categoryChart', category);
  renderBarChart('gradeChart', grade, '#8b5cf6');
});
</script>

<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
