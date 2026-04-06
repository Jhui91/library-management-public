<%-- /WEB-INF/views/about/hours.jsp — 피그마 Hours.tsx 완전 반영 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="이용시간"  scope="request"/>
<c:set var="pageCss"   value="news.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<nav class="breadcrumb">
  <a href="${ctx}/">홈</a><span class="breadcrumb-sep">/</span>
  <a href="${ctx}/about/hours">도서관 안내</a><span class="breadcrumb-sep">/</span>
  <span class="breadcrumb-current">이용시간</span>
</nav>
<h1 class="page-hero-title">이용시간</h1>

<div style="display:flex;flex-direction:column;gap:1.5rem;margin-top:1.5rem">

  <%-- 이용대상 --%>
  <div class="card">
    <div style="padding:2rem 2.5rem">
      <div style="display:flex;align-items:center;gap:.625rem;margin-bottom:1rem">
        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="var(--primary)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
        <h2 style="font-size:1.5rem;font-weight:var(--fw-bold)">이용대상</h2>
      </div>
      <p style="color:#334155;line-height:1.8;font-size:.9375rem">
        • 정보이용·조사·연구 등을 목적으로 소장 도서관자료를 이용하고자 하는 만
        <strong>16세 이상인 자</strong>
      </p>
      <p style="color:#334155;line-height:1.8;font-size:.9375rem;margin-top:.625rem">
        단, 만 16세 미만(초등학생 이하 제외)인 자가 조사·연구를 목적으로 도서관을 방문하였을 경우
        「청소년 자료이용 신청서」 작성 후 출입 가능(학생증, 청소년증 등 본인확인이 가능한 신분증 지참)
      </p>
    </div>
  </div>

  <%-- 이용시간 테이블 --%>
  <div class="card">
    <div style="padding:2rem 2.5rem">
      <div style="display:flex;align-items:center;gap:.625rem;margin-bottom:1.5rem">
        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="var(--primary)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>
        <h2 style="font-size:1.5rem;font-weight:var(--fw-bold)">이용시간</h2>
      </div>
      <div class="table-wrap">
        <table class="data-table" style="font-size:.9375rem">
          <thead>
            <tr style="background:var(--secondary);border-top:2px solid var(--fg);border-bottom:2px solid var(--fg)">
              <th style="padding:1rem;text-align:center;font-weight:var(--fw-bold)">자료실</th>
              <th style="padding:1rem;text-align:center;font-weight:var(--fw-bold)">이용 시간</th>
              <th style="padding:1rem;text-align:center;font-weight:var(--fw-bold)">휴관일</th>
            </tr>
          </thead>
          <tbody>
            <tr style="border-bottom:1px solid var(--border)">
              <td style="padding:1.5rem 1rem;font-weight:var(--fw-medium);vertical-align:top;white-space:pre-line">도서자료실 (인문·사회·자연과학)
연속간행물실 (잡지·신문·공공간행물)
문학실
장애인정보누리터
고문헌실</td>
              <td style="padding:1.5rem 1rem;color:#334155;vertical-align:top;white-space:pre-line">월요일~일요일 09:00~18:00
[수요일] 야간도서관 운영 09:00~21:00
[서지자료 신청시간] 방문당일 00:00~17:00</td>
              <td style="padding:1.5rem 1rem;color:var(--muted-fg);font-size:.875rem;vertical-align:top;white-space:pre-line">- 정기 휴관 : 매월 둘째·넷째 월요일
- 일요일을 제외한 관공서의 공휴일
(※ 설 연휴와 추석 연휴 기간 중의 일요일은 휴관)
- 기타 관장이 필요하다고 인정하는 날</td>
            </tr>
            <tr style="border-bottom:1px solid var(--border)">
              <td style="padding:1.5rem 1rem;font-weight:var(--fw-medium);vertical-align:top">복합자료센터</td>
              <td style="padding:1.5rem 1rem;color:#334155;vertical-align:top;white-space:pre-line">월~화, 목~토 : 09:00~18:00
수 : 09:00~21:00</td>
              <td style="padding:1.5rem 1rem;color:var(--muted-fg);font-size:.875rem;vertical-align:top">- 정기휴관 : 매월 둘째·넷째 월요일 / 공휴일</td>
            </tr>
            <tr>
              <td style="padding:1.5rem 1rem;font-weight:var(--fw-medium);vertical-align:top;white-space:pre-line">디지털도서관
(디지털자료실, 미디어창작실)</td>
              <td style="padding:1.5rem 1rem;color:#334155;vertical-align:top">월요일~일요일 09:00~18:00</td>
              <td style="padding:1.5rem 1rem;color:var(--muted-fg);font-size:.875rem;vertical-align:top;white-space:pre-line">- 정기 휴관 : 매월 둘째·넷째 월요일
- 일요일을 제외한 관공서의 공휴일
- 기타 관장이 필요하다고 인정하는 날</td>
            </tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <%-- 이용 절차 --%>
  <div class="card">
    <div style="padding:2rem 2.5rem">
      <div style="display:flex;align-items:center;gap:.625rem;margin-bottom:1.5rem">
        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="var(--primary)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="9 11 12 14 22 4"/><path d="M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11"/></svg>
        <h2 style="font-size:1.5rem;font-weight:var(--fw-bold)">이용 절차</h2>
      </div>

      <%-- 자료 이용 6단계 --%>
      <h3 style="font-weight:var(--fw-bold);margin-bottom:1rem">• 자료 이용</h3>
      <div style="display:grid;grid-template-columns:repeat(2,1fr);gap:1rem;margin-bottom:2rem">
        <style>@media(min-width:768px){.steps-3{grid-template-columns:repeat(3,1fr)!important}}</style>
        <div style="display:grid;grid-template-columns:repeat(2,1fr);gap:1rem" class="steps-3">
          <c:forEach items="01,02,03,04,05,06" var="n" varStatus="st">
            <c:set var="titles" value="홈페이지 회원가입,이용증 발급,소지품 보관,게이트 통과,자료실 이용,외출 ① 이용증로 ② 이용증료"/>
            <div style="border:1px solid var(--border);border-radius:var(--radius);overflow:hidden">
              <div style="background:var(--primary);color:#fff;text-align:center;padding:.5rem;font-weight:var(--fw-bold)">${n}</div>
              <div style="padding:1rem">
                <c:choose>
                  <c:when test="${st.index eq 0}"><p style="font-weight:var(--fw-bold);text-align:center;font-size:.9375rem">홈페이지 회원가입</p><p style="font-size:.8125rem;color:var(--muted-fg);margin-top:.5rem">최초 이용 시</p></c:when>
                  <c:when test="${st.index eq 1}"><p style="font-weight:var(--fw-bold);text-align:center;font-size:.9375rem">이용증 발급</p></c:when>
                  <c:when test="${st.index eq 2}"><p style="font-weight:var(--fw-bold);text-align:center;font-size:.9375rem">소지품 보관</p><p style="font-size:.8125rem;color:var(--muted-fg);margin-top:.5rem;line-height:1.6">휴대가 허용되는 물품(노트북, 필기구 등)을 제외한 개인 소지품은 물품보관함에 보관</p></c:when>
                  <c:when test="${st.index eq 3}"><p style="font-weight:var(--fw-bold);text-align:center;font-size:.9375rem">게이트 통과</p><p style="font-size:.8125rem;color:var(--muted-fg);margin-top:.5rem">정기·일일이용증으로 출구문 인증</p></c:when>
                  <c:when test="${st.index eq 4}"><p style="font-weight:var(--fw-bold);text-align:center;font-size:.9375rem">자료실 이용</p></c:when>
                  <c:when test="${st.index eq 5}"><p style="font-weight:var(--fw-bold);text-align:center;font-size:.9375rem">출구 이용증 반납</p><p style="font-size:.8125rem;color:var(--muted-fg);margin-top:.5rem">출구문 투입구에 일일이용증 반납</p></c:when>
                </c:choose>
              </div>
            </div>
          </c:forEach>
        </div>
      </div>

      <%-- 방문 및 회의 참석 4단계 --%>
      <h3 style="font-weight:var(--fw-bold);margin-bottom:1rem;margin-top:2rem">• 방문 및 회의 참석</h3>
      <div style="display:grid;grid-template-columns:repeat(2,1fr);gap:1rem">
        <style>@media(min-width:768px){.steps-4{grid-template-columns:repeat(4,1fr)!important}}</style>
        <div style="display:grid;grid-template-columns:repeat(2,1fr);gap:1rem" class="steps-4">
          <c:forEach items="방문신청서 작성,방문증 수령,도서관 출입,방문증 반납(이용증료)" var="step" varStatus="st">
            <div style="border:1px solid var(--border);border-radius:var(--radius);overflow:hidden">
              <div style="background:var(--primary);color:#fff;text-align:center;padding:.5rem;font-weight:var(--fw-bold)">0${st.index+1}</div>
              <div style="padding:1rem;text-align:center"><p style="font-weight:var(--fw-bold);font-size:.9375rem">${step}</p></div>
            </div>
          </c:forEach>
        </div>
      </div>

      <%-- 도서관 견학 --%>
      <h3 style="font-weight:var(--fw-bold);margin-bottom:.75rem;margin-top:2rem">• 도서관 견학</h3>
      <p style="color:#334155;font-size:.875rem">- 별도의 이용증 발급절차 없이 직원의 안내를 받아 출입구 통과</p>
    </div>
  </div>

  <%-- 자료이용 --%>
  <div class="card">
    <div style="padding:2rem 2.5rem">
      <div style="display:flex;align-items:center;gap:.625rem;margin-bottom:1.5rem">
        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="var(--primary)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
        <h2 style="font-size:1.5rem;font-weight:var(--fw-bold)">자료이용</h2>
      </div>
      <div style="display:grid;grid-template-columns:1fr;gap:1.5rem;margin-bottom:2rem">
        <style>@media(min-width:768px){.mat-grid{grid-template-columns:repeat(2,1fr)!important}}</style>
        <div style="display:grid;gap:1.5rem" class="mat-grid">
          <div style="border:1px solid var(--border);border-radius:var(--radius);padding:1.5rem">
            <h3 style="font-weight:var(--fw-bold);text-align:center;background:var(--secondary);padding:.5rem;border-radius:var(--radius-sm);margin-bottom:.75rem">개가제 자료</h3>
            <p style="font-size:.875rem;color:#334155;line-height:1.7">직접 검색·열람 가능<br>문학실, 연속간행물실, 도서자료실, 고문헌실 내 비치자료</p>
          </div>
          <div style="border:1px solid var(--border);border-radius:var(--radius);padding:1.5rem">
            <h3 style="font-weight:var(--fw-bold);text-align:center;background:var(--secondary);padding:.5rem;border-radius:var(--radius-sm);margin-bottom:.75rem">폐가제 자료</h3>
            <p style="font-size:.875rem;color:#334155;line-height:1.7">자료검색 ⇒ 자료단말시청 ⇒ 자료 수령 후 열람<br>서고자료 및 보존용자료</p>
          </div>
        </div>
      </div>
      <div style="display:flex;flex-direction:column;gap:.625rem;font-size:.875rem;color:var(--muted-fg);line-height:1.7">
        <p>※ 보존용 자료 및 자료실명(보존)으로 표기된 자료는 자료단말시청, 금요일에 주말예약 후 이용가능</p>
        <p>※ 자료 복사는 해당 자료실내에 설치되어 있는 복사기에서 가능(저작권법에 따라 부분 복사만 가능)</p>
        <p>※ 국립중앙도서관 소장자료는 도서관내에서 이용 가능(관외 대출 불가)</p>
        <p>※ 디지털도서관 미디어자료이용석으로 표기된 자료는 디지털도서관 예약시스템에서 예약 후 이용가능</p>
      </div>
    </div>
  </div>

</div>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
