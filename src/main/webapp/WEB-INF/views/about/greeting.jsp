<%-- /WEB-INF/views/about/greeting.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="인사말"   scope="request"/>
<c:set var="pageCss"   value="news.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<nav class="breadcrumb">
  <a href="${ctx}/">홈</a><span class="breadcrumb-sep">/</span>
  <a href="${ctx}/about/greeting">도서관 안내</a><span class="breadcrumb-sep">/</span>
  <span class="breadcrumb-current">인사말</span>
</nav>
<h1 class="page-hero-title">인사말</h1>

<div class="card" style="margin-top:1.5rem">
  <div style="padding:3rem">

    <div style="margin-bottom:3rem">
      <h2 style="font-size:1.875rem;font-weight:var(--fw-bold);color:var(--primary);margin-bottom:2rem">안녕하십니까?</h2>
      <p style="font-size:1.25rem;color:var(--fg);line-height:1.7">국립중앙도서관 홈페이지를 방문해 주신 여러분을 진심으로 환영합니다</p>
    </div>

    <div style="display:grid;grid-template-columns:1fr;gap:3rem;align-items:center">
      <style>@media(min-width:1024px){.g-grid{grid-template-columns:1fr 1fr!important}}</style>
      <div style="display:grid;gap:3rem;align-items:center" class="g-grid">

        <div style="display:flex;flex-direction:column;gap:1.5rem;font-size:.9375rem;line-height:1.9;color:#334155">
          <p>국립중앙도서관은 대한민국을 대표하는 지식과<br>문화의 요람으로서,</p>
          <p>우리나라의 소중한 문화유산과 지식자원을 보존하고<br>널리 알리는 데 앞장서고 있습니다.</p>
          <p>우리 도서관은 다양한 자료와 정보를 통해 지식의<br>나눔과 학문의 발전을 도모하고, 모든 국민이<br>자유롭게 지식에 접근할 수 있는 환경을 제공하기<br>위해 최선을 다하고 있습니다.</p>
          <p>우리 도서관은 수많은 도서와 디지털 자료, 희귀 문헌<br>등을 소장하고 있으며,</p>
          <p>이를 바탕으로 다양한 연구와 교육 프로그램을 운영하고 있습니다.</p>
        </div>

        <div style="display:flex;justify-content:center">
          <div style="width:100%;max-width:50rem;border-radius:var(--radius-lg);overflow:hidden;box-shadow:var(--shadow-lg)">
            <c:choose>
              <c:when test="${not empty greetingImageUrl}">
                <img src="${greetingImageUrl}" alt="국립중앙도서관" style="width:100%;display:block">
              </c:when>
              <c:otherwise>
                <div class="img-ph img-ph-generic img-ph-xl" style="aspect-ratio:4/3;width:100%" aria-hidden="true">
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                  <span>도서관 이미지</span>
                </div>
              </c:otherwise>
            </c:choose>
          </div>
        </div>

      </div>
    </div>

  </div>
</div>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
