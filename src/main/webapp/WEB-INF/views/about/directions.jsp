<%-- /WEB-INF/views/about/directions.jsp — 피그마 Directions.tsx 완전 반영 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="찾아오시는 길" scope="request"/>
<c:set var="pageCss"   value="news.css"      scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<nav class="breadcrumb">
  <a href="${ctx}/">홈</a><span class="breadcrumb-sep">/</span>
  <a href="${ctx}/about/directions">도서관 안내</a><span class="breadcrumb-sep">/</span>
  <span class="breadcrumb-current">찾아오시는 길</span>
</nav>
<h1 class="page-hero-title">찾아오시는 길</h1>

<div style="display:flex;flex-direction:column;gap:1.5rem;margin-top:1.5rem">

  <%-- 지도 + 주소 카드 --%>
  <div class="card">
    <div style="padding:2rem 2.5rem">

      <%-- 지도 --%>
      <div style="margin-bottom:1.5rem;border-radius:var(--radius);overflow:hidden">
        <div id="map" style="width:100%;height:350px;"></div>
      </div>

      <%-- 주소 · 전화 --%>
      <div style="display:flex;flex-direction:column;gap:1rem;margin-bottom:1.5rem">
        <div style="display:flex;align-items:flex-start;gap:.75rem">
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="var(--primary)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="flex-shrink:0;margin-top:.125rem"><path d="M21 10c0 7-9 13-9 13s-9-6-9-13a9 9 0 0 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>
          <div>
            <h3 style="font-weight:var(--fw-bold);margin-bottom:.25rem">주소</h3>
            <p style="color:#334155;font-size:.9375rem">(06579) 서울특별시 서초구 반포대로 201 국립중앙도서관</p>
          </div>
        </div>
        <div style="display:flex;align-items:flex-start;gap:.75rem">
          <div style="width:1.25rem;flex-shrink:0"></div>
          <div>
            <h3 style="font-weight:var(--fw-bold);margin-bottom:.25rem">전화</h3>
            <p style="color:#334155;font-size:.9375rem">02-590-0500</p>
          </div>
        </div>
      </div>

      <%-- 지도 외부 링크 --%>
      <div style="display:flex;gap:.625rem;flex-wrap:wrap">
        <a href="https://map.kakao.com/?q=국립중앙도서관" target="_blank" rel="noopener"
           class="btn btn-outline btn-sm" style="gap:.375rem">
          카카오 지도로 보기
          <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"/><polyline points="15 3 21 3 21 9"/><line x1="10" y1="14" x2="21" y2="3"/></svg>
        </a>
        <a href="https://map.naver.com/p/entry/place/11591186?c=15.00,0,0,0,dh&placePath=/home?from=map&fromPanelNum=1&additionalHeight=76&timestamp=202604081459&locale=ko&svcName=map_pcv5" target="_blank" rel="noopener"
           class="btn btn-outline btn-sm" style="gap:.375rem">
          네이버 지도로 보기
          <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"/><polyline points="15 3 21 3 21 9"/><line x1="10" y1="14" x2="21" y2="3"/></svg>
        </a>
      </div>
    </div>
  </div>

  <%-- 교통 2열 --%>
  <div style="display:grid;grid-template-columns:1fr;gap:1.5rem">
    <style>@media(min-width:768px){.transport-2{grid-template-columns:repeat(2,1fr)!important}}</style>
    <div style="display:grid;gap:1.5rem" class="transport-2">

      <%-- 지하철 --%>
      <div class="card">
        <div style="padding:1.5rem">
          <div style="display:flex;align-items:center;gap:.75rem;margin-bottom:1.5rem">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="var(--primary)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="5" y="2" width="14" height="20" rx="2" ry="2"/><line x1="12" y1="18" x2="12.01" y2="18"/><path d="M9 6h6"/></svg>
            <h3 style="font-size:1.25rem;font-weight:var(--fw-bold)">지하철 이용</h3>
          </div>

          <div style="display:flex;flex-direction:column;gap:1.5rem">
            <%-- 2호선 --%>
            <div>
              <div style="display:flex;align-items:center;gap:.75rem;margin-bottom:.625rem">
                <div style="width:2rem;height:2rem;border-radius:50%;background:#3ab449;color:#fff;display:flex;align-items:center;justify-content:center;font-weight:var(--fw-bold);font-size:.875rem;flex-shrink:0">2</div>
                <span style="font-weight:var(--fw-bold)">호선</span>
              </div>
              <div style="padding-left:2.75rem">
                <p style="font-weight:var(--fw-medium);font-size:.9375rem;margin-bottom:.25rem">서초역 하차</p>
                <p style="font-size:.875rem;color:var(--muted-fg)">서초역 6번 출구에서 도보 10분</p>
              </div>
            </div>
            <%-- 3·7·9호선 --%>
            <div>
              <div style="display:flex;align-items:center;gap:.375rem;margin-bottom:.625rem">
                <div style="width:2rem;height:2rem;border-radius:50%;background:#ef7c1c;color:#fff;display:flex;align-items:center;justify-content:center;font-weight:var(--fw-bold);font-size:.875rem;flex-shrink:0">3</div>
                <div style="width:2rem;height:2rem;border-radius:50%;background:#747f00;color:#fff;display:flex;align-items:center;justify-content:center;font-weight:var(--fw-bold);font-size:.875rem;flex-shrink:0">7</div>
                <div style="width:2rem;height:2rem;border-radius:50%;background:#d4aa00;color:#fff;display:flex;align-items:center;justify-content:center;font-weight:var(--fw-bold);font-size:.875rem;flex-shrink:0">9</div>
                <span style="font-weight:var(--fw-bold)">호선</span>
              </div>
              <div style="padding-left:2.75rem">
                <p style="font-weight:var(--fw-medium);font-size:.9375rem;margin-bottom:.25rem">고속터미널역 하차</p>
                <p style="font-size:.875rem;color:var(--muted-fg)">고속터미널역 5번 출구에서 좌측으로 도보 10분</p>
              </div>
            </div>
          </div>
        </div>
      </div>

      <%-- 버스 (피그마 실제 노선 데이터) --%>
      <div class="card">
        <div style="padding:1.5rem">
          <div style="display:flex;align-items:center;gap:.75rem;margin-bottom:1.5rem">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="var(--primary)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M8 6v6"/><path d="M15 6v6"/><path d="M2 12h19.6"/><path d="M18 18h3s.5-1.7.8-2.8c.1-.4.2-.8.2-1.2 0-.4-.1-.8-.2-1.2l-1.4-5C20.1 6.8 19.1 6 18 6H4a2 2 0 0 0-1.967 1.635L.5 12v3a2 2 0 0 0 2 2h1"/><circle cx="7" cy="18" r="2"/><path d="M9 18h5"/><circle cx="16" cy="18" r="2"/></svg>
            <h3 style="font-size:1.25rem;font-weight:var(--fw-bold)">버스 이용</h3>
          </div>

          <div style="display:flex;flex-direction:column;gap:1.25rem">

            <%-- 405 --%>
            <div style="display:flex;align-items:flex-start;gap:.625rem">
              <div style="min-width:3rem;height:2rem;background:#2563eb;color:#fff;border-radius:var(--radius-sm);display:flex;align-items:center;justify-content:center;font-weight:var(--fw-bold);font-size:.875rem;flex-shrink:0">405</div>
              <p style="font-size:.875rem;color:#334155;line-height:1.6">영국도동구룡사 - 양재역 - 서초역 서울성모병원(하차) - 시청앞</p>
            </div>

            <%-- 740 --%>
            <div style="display:flex;align-items:flex-start;gap:.625rem">
              <div style="min-width:3rem;height:2rem;background:#2563eb;color:#fff;border-radius:var(--radius-sm);display:flex;align-items:center;justify-content:center;font-weight:var(--fw-bold);font-size:.875rem;flex-shrink:0">740</div>
              <p style="font-size:.875rem;color:#334155;line-height:1.6">고양시 덕은동장산 서울성모병원(하차) 서초역 - 무역센터삼성역</p>
            </div>

            <%-- 5413 --%>
            <div style="display:flex;align-items:flex-start;gap:.625rem">
              <div style="min-width:3rem;height:2rem;background:#059669;color:#fff;border-radius:var(--radius-sm);display:flex;align-items:center;justify-content:center;font-weight:var(--fw-bold);font-size:.875rem;flex-shrink:0">5413</div>
              <p style="font-size:.875rem;color:#334155;line-height:1.6">범일운수종점 - 서초역 서울성모병원(하차) - 고속터미널</p>
            </div>

            <%-- 마을버스 서초13 --%>
            <div>
              <div style="display:flex;align-items:center;gap:.625rem;margin-bottom:.375rem">
                <div style="min-width:3.5rem;height:2rem;background:#166534;color:#fff;border-radius:var(--radius-sm);display:flex;align-items:center;justify-content:center;font-weight:var(--fw-bold);font-size:.8125rem;flex-shrink:0">마을</div>
                <span style="font-weight:var(--fw-bold);font-size:.9375rem">서초13</span>
              </div>
              <p style="font-size:.875rem;color:#334155;line-height:1.6;padding-left:.25rem">이수역 2번출구 - 서울성모병원 국립중앙도서관(하차)</p>
              <p style="font-size:.875rem;color:var(--muted-fg);padding-left:.25rem">- 방배역</p>
            </div>

            <%-- 마을버스 서초21 --%>
            <div>
              <div style="display:flex;align-items:center;gap:.625rem;margin-bottom:.375rem">
                <div style="min-width:3.5rem;height:2rem;background:#166534;color:#fff;border-radius:var(--radius-sm);display:flex;align-items:center;justify-content:center;font-weight:var(--fw-bold);font-size:.8125rem;flex-shrink:0">마을</div>
                <span style="font-weight:var(--fw-bold);font-size:.9375rem">서초21</span>
              </div>
              <p style="font-size:.875rem;color:var(--muted-fg);line-height:1.6;padding-left:.25rem">양재역 4번출구 - 서초역2번출구 국립중앙도서관(하차) - 방배역</p>
            </div>

          </div>
        </div>
      </div>

    </div>
  </div>

</div>
<script type="text/javascript" src="//dapi.kakao.com/v2/maps/sdk.js?appkey=${kakaoMapKey}&autoload=false"></script>
<script>
  kakao.maps.load(function() {
    var mapContainer = document.getElementById('map'), // 지도를 표시할 div
        mapOption = {
            center: new kakao.maps.LatLng(37.497420, 127.003221), // 지도의 중심좌표
            level: 3 // 지도의 확대 레벨
        };

    var map = new kakao.maps.Map(mapContainer, mapOption); // 지도를 생성합니다

    // 마커가 표시될 위치입니다
    var markerPosition  = new kakao.maps.LatLng(37.497420, 127.003221);

    // 마커를 생성합니다
    var marker = new kakao.maps.Marker({
        position: markerPosition
    });

    // 마커가 지도 위에 표시되도록 설정합니다
    marker.setMap(map);
  });
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
