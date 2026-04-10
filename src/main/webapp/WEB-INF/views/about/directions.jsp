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
            <p style="color:#334155;font-size:.9375rem">(04524) 서울 중구 세종대로 110 서울도서관</p>
          </div>
        </div>
        <div style="display:flex;align-items:flex-start;gap:.75rem">
          <div style="width:1.25rem;flex-shrink:0"></div>
          <div>
            <h3 style="font-weight:var(--fw-bold);margin-bottom:.25rem">전화</h3>
            <p style="color:#334155;font-size:.9375rem">02-2133-0300</p>
          </div>
        </div>
      </div>

      <%-- 지도 외부 링크 --%>
      <div style="display:flex;gap:.625rem;flex-wrap:wrap">
        <a href="https://map.kakao.com/?q=서울도서관" target="_blank" rel="noopener"
           class="btn btn-outline btn-sm" style="gap:.375rem">
          카카오 지도로 보기
          <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"/><polyline points="15 3 21 3 21 9"/><line x1="10" y1="14" x2="21" y2="3"/></svg>
        </a>
        <a href="https://map.naver.com/p/search/%EC%84%9C%EC%9A%B8%EB%8F%84%EC%84%9C%EA%B4%80/place/12784837?c=10.00,0,0,0,dh&placePath=/home?entry=bmp&from=map&fromPanelNum=2&timestamp=202604091256&locale=ko&svcName=map_pcv5&searchText=%EC%84%9C%EC%9A%B8%EB%8F%84%EC%84%9C%EA%B4%80" target="_blank" rel="noopener"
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
            <%-- 1·2호선 --%>
            <div>
              <div style="display:flex;align-items:center;gap:.75rem;margin-bottom:.625rem">
                <div style="width:2rem;height:2rem;border-radius:50%;background:#0052a4;color:#fff;display:flex;align-items:center;justify-content:center;font-weight:var(--fw-bold);font-size:.875rem;flex-shrink:0">1</div>
                <div style="width:2rem;height:2rem;border-radius:50%;background:#3ab449;color:#fff;display:flex;align-items:center;justify-content:center;font-weight:var(--fw-bold);font-size:.875rem;flex-shrink:0">2</div>
                <span style="font-weight:var(--fw-bold)">호선</span>
              </div>
              <div style="padding-left:2.75rem">
                <p style="font-weight:var(--fw-medium);font-size:.9375rem;margin-bottom:.25rem">시청역 하차</p>
                <p style="font-size:.875rem;color:var(--muted-fg)">시청역 5번 출구에서 도보 1분</p>
              </div>
            </div>
            <%-- 2호선 --%>
            <div>
              <div style="display:flex;align-items:center;gap:.375rem;margin-bottom:.625rem">
                <div style="width:2rem;height:2rem;border-radius:50%;background:#3ab449;color:#fff;display:flex;align-items:center;justify-content:center;font-weight:var(--fw-bold);font-size:.875rem;flex-shrink:0">2</div>
                <span style="font-weight:var(--fw-bold)">호선</span>
              </div>
              <div style="padding-left:2.75rem">
                <p style="font-weight:var(--fw-medium);font-size:.9375rem;margin-bottom:.25rem">을지로입구역 하차</p>
                <p style="font-size:.875rem;color:var(--muted-fg)">을지로입구역 1-1번 출구에서 좌측으로 도보 5분</p>
              </div>
            </div>
          </div>
        </div>
      </div>

      <%-- 버스 (피그마 실제 노선 데이터) --%>
      <div class="card">
        <div style="padding:1.5rem">
          <%-- 제목 영역 --%>
          <div style="display:flex;align-items:center;gap:.75rem;margin-bottom:1.5rem">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="var(--primary)" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
              <path d="M8 6v6"/><path d="M15 6v6"/><path d="M2 12h19.6"/><path d="M18 18h3s.5-1.7.8-2.8c.1-.4.2-.8.2-1.2 0-.4-.1-.8-.2-1.2l-1.4-5C20.1 6.8 19.1 6 18 6H4a2 2 0 0 0-1.967 1.635L.5 12v3a2 2 0 0 0 2 2h1"/><circle cx="7" cy="18" r="2"/><path d="M9 18h5"/><circle cx="16" cy="18" r="2"/>
            </svg>
            <h3 style="font-size:1.25rem;font-weight:var(--fw-bold)">버스정보</h3>
          </div>

          <%-- 버스 정보 리스트 --%>
          <div style="display:flex;flex-direction:column;gap:1.25rem">

            <%-- 1번 정류장 --%>
            <div>
              <div style="font-weight:var(--fw-bold);font-size:.9375rem;margin-bottom:.375rem;color:#1e293b">시청ㆍ서울신문사 (02706)</div>
              <p style="font-size:.875rem;color:#334155;line-height:1.6;padding-left:1.25rem;word-break:keep-all">
                <span style="color:#0284c7;font-weight:var(--fw-bold)">[공항]</span> 6005
              </p>
            </div>

            <%-- 2번 정류장 --%>
            <div>
              <div style="font-weight:var(--fw-bold);font-size:.9375rem;margin-bottom:.375rem;color:#1e293b">프레스센터 (02507)</div>
              <p style="font-size:.875rem;color:#334155;line-height:1.6;padding-left:1.25rem;word-break:keep-all">
                <span style="color:#166534;font-weight:var(--fw-bold)">[마을]</span> 종로09, 종로11<br>
                <span style="color:#2563eb;font-weight:var(--fw-bold)">[간선]</span> 402, N75(심야)<br>
                <span style="color:#dc2626;font-weight:var(--fw-bold)">[경기]</span> 799고양<br>
                <span style="color:#0284c7;font-weight:var(--fw-bold)">[공항]</span> 6701
              </p>
            </div>

            <%-- 3번 정류장 --%>
            <div>
              <div style="font-weight:var(--fw-bold);font-size:.9375rem;margin-bottom:.375rem;color:#1e293b">시청앞ㆍ덕수궁 (02286)</div>
              <p style="font-size:.875rem;color:#334155;line-height:1.6;padding-left:1.25rem;word-break:keep-all">
                <span style="color:#2563eb;font-weight:var(--fw-bold)">[간선]</span> 401, 402, 406, N16(심야), N51(심야), N75(심야)<br>
                <span style="color:#059669;font-weight:var(--fw-bold)">[지선]</span> 1711, 7016, 7022<br>
                <span style="color:#dc2626;font-weight:var(--fw-bold)">[경기]</span> 790고양, 799고양
              </p>
            </div>

            <%-- 4번 정류장 --%>
            <div>
              <div style="font-weight:var(--fw-bold);font-size:.9375rem;margin-bottom:.375rem;color:#1e293b">서울광장 (02641)</div>
              <p style="font-size:.875rem;color:#334155;line-height:1.6;padding-left:1.25rem;word-break:keep-all">
                <span style="color:#2563eb;font-weight:var(--fw-bold)">[간선]</span> 172, 405, 472, N62(심야), N73(심야)
              </p>
            </div>

            <%-- 5번 정류장 --%>
            <div>
              <div style="font-weight:var(--fw-bold);font-size:.9375rem;margin-bottom:.375rem;color:#1e293b">시청역 (02503)</div>
              <p style="font-size:.875rem;color:#334155;line-height:1.6;padding-left:1.25rem;word-break:keep-all">
                <span style="color:#166534;font-weight:var(--fw-bold)">[마을]</span> 종로09, 종로11
              </p>
            </div>

            <%-- 6번 정류장 --%>
            <div>
              <div style="font-weight:var(--fw-bold);font-size:.9375rem;margin-bottom:.375rem;color:#1e293b">시청덕수궁 (02662)</div>
              <p style="font-size:.875rem;color:#334155;line-height:1.6;padding-left:1.25rem;word-break:keep-all">
                <span style="color:#0284c7;font-weight:var(--fw-bold)">[공항]</span> 6005
              </p>
            </div>

            <%-- 7번 정류장 --%>
            <div>
              <div style="font-weight:var(--fw-bold);font-size:.9375rem;margin-bottom:.375rem;color:#1e293b">을지로입구역롯데호텔 (02639)</div>
              <p style="font-size:.875rem;color:#334155;line-height:1.6;padding-left:1.25rem;word-break:keep-all">
                <span style="color:#0284c7;font-weight:var(--fw-bold)">[공항]</span> 6701, N6701(심야)
              </p>
            </div>

            <%-- 8번 정류장 --%>
            <div>
              <div style="font-weight:var(--fw-bold);font-size:.9375rem;margin-bottom:.375rem;color:#1e293b">시청역더플라자호텔 (02699)</div>
              <p style="font-size:.875rem;color:#334155;line-height:1.6;padding-left:1.25rem;word-break:keep-all">
                <span style="color:#0284c7;font-weight:var(--fw-bold)">[공항]</span> 6701
              </p>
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
            center: new kakao.maps.LatLng(37.566309, 126.977818), // 지도의 중심좌표
            level: 3 // 지도의 확대 레벨
        };

    var map = new kakao.maps.Map(mapContainer, mapOption); // 지도를 생성합니다

    // 마커가 표시될 위치입니다
    var markerPosition  = new kakao.maps.LatLng(37.566309, 126.977818);

    // 마커를 생성합니다
    var marker = new kakao.maps.Marker({
        position: markerPosition
    });

    // 마커가 지도 위에 표시되도록 설정합니다
    marker.setMap(map);
  });
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
