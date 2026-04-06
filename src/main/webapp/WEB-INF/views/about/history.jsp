<%-- /WEB-INF/views/about/history.jsp — 피그마 History.tsx 완전 반영 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="연혁"     scope="request"/>
<c:set var="pageCss"   value="news.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<nav class="breadcrumb">
  <a href="${ctx}/">홈</a><span class="breadcrumb-sep">/</span>
  <a href="${ctx}/about/history">도서관 안내</a><span class="breadcrumb-sep">/</span>
  <span class="breadcrumb-current">연혁</span>
</nav>
<h1 class="page-hero-title">연혁</h1>

<%-- 기간 탭 (피그마: 본관 + 버튼 탭 4개) --%>
<div style="border-bottom:2px solid var(--fg);margin-top:1.5rem;margin-bottom:0">
  <p style="font-weight:var(--fw-bold);margin-bottom:1rem">본관</p>
  <div style="display:flex;gap:.5rem;margin-bottom:1rem;flex-wrap:wrap">
    <button class="btn btn-primary btn-sm"   id="btn-2000" onclick="showPeriod('2000')">2000~현재</button>
    <button class="btn btn-outline btn-sm"   id="btn-1980" onclick="showPeriod('1980')">1980~1999</button>
    <button class="btn btn-outline btn-sm"   id="btn-1960" onclick="showPeriod('1960')">1960~1979</button>
    <button class="btn btn-outline btn-sm"   id="btn-1940" onclick="showPeriod('1940')">1940~1959</button>
  </div>
</div>

<%-- 타임라인 카드 --%>
<div class="card" style="margin-top:0">
  <div style="padding:2rem 2.5rem">

    <%-- 2000~현재 --%>
    <div id="period-2000" class="period-panel">
      <div class="history-group">
        <h2 class="history-year">2024</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2024.02.06.</div><div class="history-desc">조직개편(3부 10과 1팀, 2관 6과, 1연구센터) → 2부 10과 1팀, 2관 6과, 1연구센터)</div></div>
          </div>
        </div>
      </div>
      <div class="history-group">
        <h2 class="history-year">2021</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2021.09.24.</div><div class="history-desc">온라인자료과 신설, 분관·디지털 서비스부서 통합(지식정보서비스부)(조직 개편)</div></div>
          </div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2021.04.01.</div><div class="history-desc">사서교육문화과, 디지털기획과 명칭 변경</div></div>
          </div>
        </div>
      </div>
      <div class="history-group">
        <h2 class="history-year">2019</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2019.12.18.</div><div class="history-desc">국립세종도서관 신청사 개관</div></div>
          </div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2019.08.05.</div><div class="history-desc">국립장애인도서관 지원과 신설(조직 개편)</div></div>
          </div>
        </div>
      </div>
      <div class="history-group">
        <h2 class="history-year">2016</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2016.12.30.</div><div class="history-desc">조직개편 (3부 11과 1센터 → 3부 10과 1팀 1센터)</div></div>
          </div>
        </div>
      </div>
      <div class="history-group">
        <h2 class="history-year">2013</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2013.03.23.</div><div class="history-desc">정부조직법 개정으로 문화체육관광부로 소속 변경</div></div>
          </div>
        </div>
      </div>
      <div class="history-group">
        <h2 class="history-year">2009</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2009.06.24.</div><div class="history-desc">국립어린이청소년도서관 개관</div></div>
          </div>
        </div>
      </div>
      <div class="history-group">
        <h2 class="history-year">2006</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2006.09.22.</div><div class="history-desc">디지털도서관 개관</div></div>
          </div>
        </div>
      </div>
      <div class="history-group">
        <h2 class="history-year">2001</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2001.07.23.</div><div class="history-desc">국립세종도서관 설립 근거 마련(도서관법)</div></div>
          </div>
        </div>
      </div>
    </div>

    <%-- 1980~1999 --%>
    <div id="period-1980" class="period-panel" style="display:none">
      <div class="history-group">
        <h2 class="history-year">1991</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">1991.12.18.</div><div class="history-desc">현 위치(서초구 반포동)로 이전</div></div>
          </div>
        </div>
      </div>
      <div class="history-group">
        <h2 class="history-year">1988</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">1988.10.17.</div><div class="history-desc">도서관정책자문위원회 설치</div></div>
          </div>
        </div>
      </div>
      <div class="history-group">
        <h2 class="history-year">1987</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">1987.07.01.</div><div class="history-desc">ISBN·ISSN 국가번호부여기관 지정</div></div>
          </div>
        </div>
      </div>
    </div>

    <%-- 1960~1979 --%>
    <div id="period-1960" class="period-panel" style="display:none">
      <div class="history-group">
        <h2 class="history-year">1963</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">1963.10.15.</div><div class="history-desc">국립도서관으로 개칭</div></div>
          </div>
        </div>
      </div>
    </div>

    <%-- 1940~1959 --%>
    <div id="period-1940" class="period-panel" style="display:none">
      <div class="history-group">
        <h2 class="history-year">1945</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">1945.10.15.</div><div class="history-desc">조선총독부도서관을 인수하여 국립도서관 개관</div></div>
          </div>
        </div>
      </div>
    </div>

  </div>
</div>

<style>
.history-group { display:flex; gap:2rem; margin-bottom:3rem; }
.history-year  { font-size:2.5rem; font-weight:var(--fw-bold); color:var(--primary); width:6rem; flex-shrink:0; }
.history-events{ flex:1; position:relative; }
.history-line  { position:absolute; left:.4375rem; top:.75rem; bottom:0; width:2px; background:var(--border); }
.history-event { display:flex; gap:1rem; align-items:flex-start; margin-bottom:1.5rem; position:relative; }
.history-dot   { width:1rem; height:1rem; background:var(--primary); border-radius:50%; flex-shrink:0; margin-top:.25rem; position:relative; z-index:1; }
.history-date  { color:var(--primary); font-weight:var(--fw-medium); margin-bottom:.25rem; font-size:.9375rem; }
.history-desc  { color:var(--fg); font-size:.9375rem; line-height:1.6; }
</style>

<script>
function showPeriod(key) {
  document.querySelectorAll('.period-panel').forEach(function(el){ el.style.display='none'; });
  document.getElementById('period-'+key).style.display='block';
  ['2000','1980','1960','1940'].forEach(function(k){
    var btn = document.getElementById('btn-'+k);
    btn.className = k===key ? 'btn btn-primary btn-sm' : 'btn btn-outline btn-sm';
  });
}
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
