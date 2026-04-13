<%-- /WEB-INF/views/admin/chatbot/stats.jsp — 챗봇 통계 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="챗봇 통계" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<%-- 상단 통계 카드 4개 --%>
<div style="display:grid;grid-template-columns:repeat(2,1fr);gap:1rem;margin-bottom:1.5rem">
  <style>@media(min-width:640px){.cs-grid{grid-template-columns:repeat(4,1fr)!important}}</style>
  <div style="display:grid;grid-template-columns:repeat(2,1fr);gap:1rem;grid-column:1/-1" class="cs-grid">

    <div class="admin-stat-card">
      <div class="admin-stat-header">
        <span class="admin-stat-label">전체 대화 수</span>
        <svg class="admin-stat-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
          <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/>
        </svg>
      </div>
      <div class="admin-stat-value">${not empty chatStats.totalMessages ? chatStats.totalMessages : 0}</div>
      <div class="admin-stat-sub">사용자 메시지 ${not empty chatStats.userMessages ? chatStats.userMessages : 0}건</div>
    </div>

    <div class="admin-stat-card">
      <div class="admin-stat-header">
        <span class="admin-stat-label">오늘 대화</span>
        <svg class="admin-stat-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
          <circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/>
        </svg>
      </div>
      <div class="admin-stat-value" style="color:var(--primary)">${not empty chatStats.todayMessages ? chatStats.todayMessages : 0}</div>
      <div class="admin-stat-sub">금일 기준</div>
    </div>

    <div class="admin-stat-card">
      <div class="admin-stat-header">
        <span class="admin-stat-label">누적 이용자</span>
        <svg class="admin-stat-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
          <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/>
          <path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/>
        </svg>
      </div>
      <div class="admin-stat-value" style="color:var(--success)">${not empty chatStats.totalUsers ? chatStats.totalUsers : 0}</div>
      <div class="admin-stat-sub">고유 사용자 수</div>
    </div>

    <div class="admin-stat-card">
      <div class="admin-stat-header">
        <span class="admin-stat-label" style="color:#92400e">미처리 미응답</span>
        <svg class="admin-stat-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
          <circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/>
        </svg>
      </div>
      <div class="admin-stat-value" style="color:#d97706">${not empty chatStats.unresolvedCount ? chatStats.unresolvedCount : 0}</div>
      <div class="admin-stat-sub">
        <a href="${ctx}/admin/chatbot/unanswered?is_resolved=0"
           style="color:var(--primary);font-size:.75rem">처리하러 가기 →</a>
      </div>
    </div>

  </div>
</div>

<%-- 2단 레이아웃: 일별 대화 차트 + 인기 키워드 --%>
<div style="display:grid;grid-template-columns:1fr;gap:1.25rem">
  <style>@media(min-width:900px){.cs-2col{grid-template-columns:3fr 2fr!important}}</style>
  <div style="display:grid;gap:1.25rem" class="cs-2col">

    <%-- 일별 대화 건수 차트 (최근 14일) --%>
    <div class="card">
      <div style="padding:1.25rem 1.5rem;border-bottom:1px solid var(--border)">
        <h2 style="font-size:1rem;font-weight:var(--fw-bold)">일별 대화 건수 (최근 14일)</h2>
        <p style="font-size:.8125rem;color:var(--muted-fg);margin-top:.125rem">사용자 메시지 기준</p>
      </div>
      <div style="padding:1.25rem 1.5rem">
        <c:choose>
          <c:when test="${not empty dailyStats}">
            <div style="display:flex;align-items:flex-end;gap:.375rem;height:10rem;overflow-x:auto">
              <c:forEach var="d" items="${dailyStats}">
                <c:set var="barH" value="${d.cnt}" />
                <div style="display:flex;flex-direction:column;align-items:center;gap:.25rem;flex-shrink:0;min-width:2.25rem">
                  <span style="font-size:.6875rem;color:var(--muted-fg)">${d.cnt}</span>
                  <div style="width:1.75rem;background:var(--primary);border-radius:.25rem .25rem 0 0;
                              height:calc(${d.cnt} * 1px + 4px);min-height:4px;
                              transition:height .3s;cursor:default"
                       title="${d.day}: ${d.cnt}건"></div>
                  <span style="font-size:.625rem;color:var(--muted-fg);white-space:nowrap">${d.day}</span>
                </div>
              </c:forEach>
            </div>
          </c:when>
          <c:otherwise>
            <div class="empty-state" style="padding:3rem 0">
              <p class="empty-desc">아직 대화 데이터가 없습니다.</p>
            </div>
          </c:otherwise>
        </c:choose>
      </div>
    </div>

    <%-- 인기 키워드 TOP 20 --%>
    <div class="card">
      <div style="padding:1.25rem 1.5rem;border-bottom:1px solid var(--border)">
        <h2 style="font-size:1rem;font-weight:var(--fw-bold)">미응답 질문 인기 키워드</h2>
        <p style="font-size:.8125rem;color:var(--muted-fg);margin-top:.125rem">최근 미응답 200개 기준 TOP 20</p>
      </div>
      <div style="padding:1rem 1.5rem">
        <c:choose>
          <c:when test="${not empty keywords}">
            <%-- 최대값 계산용 JS --%>
            <div id="kwContainer" style="display:flex;flex-direction:column;gap:.5rem">
              <c:set var="maxVal" value="1"/>
              <%-- 첫 번째 항목이 최대값 (LinkedHashMap이라 정렬됨) --%>
              <c:forEach var="kw" items="${keywords}" varStatus="st">
                <c:if test="${st.index eq 0}"><c:set var="maxVal" value="${kw.value}"/></c:if>
                <div style="display:flex;align-items:center;gap:.625rem">
                  <%-- 순위 배지 --%>
                  <span style="width:1.5rem;text-align:right;font-size:.75rem;
                               font-weight:var(--fw-bold);
                               color:${st.index lt 3 ? 'var(--primary)' : 'var(--muted-fg)'}">
                    ${st.index+1}
                  </span>
                  <%-- 키워드 --%>
                  <span style="width:5rem;font-size:.875rem;font-weight:var(--fw-medium);
                               overflow:hidden;text-overflow:ellipsis;white-space:nowrap">
                    ${fn:escapeXml(kw.key)}
                  </span>
                  <%-- 바 --%>
                  <div style="flex:1;background:var(--secondary);border-radius:999px;height:.75rem;overflow:hidden">
                    <div style="height:100%;border-radius:999px;
                                background:${st.index lt 3 ? 'var(--primary)' : '#94a3b8'};
                                width:calc(${kw.value} * 100% / ${maxVal})"></div>
                  </div>
                  <%-- 건수 --%>
                  <span style="width:2rem;text-align:right;font-size:.75rem;color:var(--muted-fg)">
                    ${kw.value}
                  </span>
                </div>
              </c:forEach>
            </div>
            <p style="font-size:.75rem;color:var(--muted-fg);margin-top:.875rem;padding-top:.625rem;border-top:1px solid var(--border)">
              💡 자주 등장하는 키워드를 FAQ로 등록하면 응답률이 높아집니다.
              <a href="${ctx}/admin/chatbot/faq" style="color:var(--primary)">FAQ 관리 →</a>
            </p>
          </c:when>
          <c:otherwise>
            <div class="empty-state" style="padding:2rem 0">
              <p class="empty-desc">아직 미응답 질문 데이터가 없습니다.</p>
            </div>
          </c:otherwise>
        </c:choose>
      </div>
    </div>

  </div>
</div>

<%-- FAQ 클릭 현황 (향후 확장용 안내) --%>
<div class="card" style="margin-top:1.25rem">
  <div style="padding:1.25rem 1.5rem;display:flex;align-items:center;justify-content:space-between">
    <div>
      <h2 style="font-size:1rem;font-weight:var(--fw-bold)">빠른 이동</h2>
      <p style="font-size:.8125rem;color:var(--muted-fg);margin-top:.25rem">챗봇 관리 메뉴</p>
    </div>
  </div>
  <div style="padding:0 1.5rem 1.5rem;display:grid;grid-template-columns:repeat(3,1fr);gap:.75rem">
    <style>@media(max-width:600px){.cs-links{grid-template-columns:1fr!important}}</style>
    <div style="display:grid;grid-template-columns:repeat(3,1fr);gap:.75rem;grid-column:1/-1" class="cs-links">
      <a href="${ctx}/admin/chatbot/faq"
         style="display:flex;align-items:center;gap:.75rem;padding:1rem;
                border:1px solid var(--border);border-radius:var(--radius);
                text-decoration:none;color:var(--fg);transition:border-color .15s"
         onmouseover="this.style.borderColor='var(--primary)'"
         onmouseout="this.style.borderColor='var(--border)'">
        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="var(--primary)" stroke-width="2"><circle cx="12" cy="12" r="10"/><path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
        <div>
          <p style="font-weight:var(--fw-semibold);font-size:.9375rem">FAQ 관리</p>
          <p style="font-size:.75rem;color:var(--muted-fg)">퀵버튼 답변 등록·수정</p>
        </div>
      </a>
      <a href="${ctx}/admin/chatbot/unanswered"
         style="display:flex;align-items:center;gap:.75rem;padding:1rem;
                border:1px solid var(--border);border-radius:var(--radius);
                text-decoration:none;color:var(--fg);transition:border-color .15s"
         onmouseover="this.style.borderColor='var(--primary)'"
         onmouseout="this.style.borderColor='var(--border)'">
        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="var(--primary)" stroke-width="2"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/></svg>
        <div>
          <p style="font-weight:var(--fw-semibold);font-size:.9375rem">미응답 질문</p>
          <p style="font-size:.75rem;color:var(--muted-fg)">미처리 질문 → FAQ 등록</p>
        </div>
      </a>
      <a href="${ctx}/admin/chatbot/quickmenu"
         style="display:flex;align-items:center;gap:.75rem;padding:1rem;
                border:1px solid var(--border);border-radius:var(--radius);
                text-decoration:none;color:var(--fg);transition:border-color .15s"
         onmouseover="this.style.borderColor='var(--primary)'"
         onmouseout="this.style.borderColor='var(--border)'">
        <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="var(--primary)" stroke-width="2"><rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/></svg>
        <div>
          <p style="font-weight:var(--fw-semibold);font-size:.9375rem">퀵메뉴 관리</p>
          <p style="font-size:.75rem;color:var(--muted-fg)">바로가기 링크 설정</p>
        </div>
      </a>
    </div>
  </div>
</div>

<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
