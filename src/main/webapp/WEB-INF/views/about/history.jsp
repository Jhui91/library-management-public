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
  </div>
</div>

<%-- 타임라인 카드 --%>
<div class="card" style="margin-top:0">
  <div style="padding:2rem 2.5rem">

    <%-- 2000~현재 --%>
    <div id="period-2000" class="period-panel">
      <div class="history-group">
        <h2 class="history-year">2022</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2022.02.14.</div><div class="history-desc">제3대 서울도서관장 오지은 취임</div></div>
          </div>
        </div>
      </div>

      <div class="history-group">
        <h2 class="history-year">2021</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2021.10.07.</div><div class="history-desc">서울 스마트도서관 개관</div></div>
          </div>
        </div>
      </div>

      <div class="history-group">
        <h2 class="history-year">2017</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2017.01.05.</div><div class="history-desc">제2대 서울도서관장 이정수 취임</div></div>
          </div>
        </div>
      </div>

      <div class="history-group">
        <h2 class="history-year">2012</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2012.11.22.</div><div class="history-desc">제1대 서울도서관장 이용훈 취임</div></div>
          </div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2012.10.26.</div><div class="history-desc">서울도서관 개관(종합자료관 통합)</div></div>
          </div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2012.09.28.</div><div class="history-desc">서울도서관 사업소 설립</div></div>
          </div>
        </div>
      </div>

      <div class="history-group">
        <h2 class="history-year">2009</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2009.07.31.</div><div class="history-desc">대표도서관 건립 추진반 구성</div></div>
          </div>
        </div>
      </div>

      <div class="history-group">
        <h2 class="history-year">2008</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2008.03.</div><div class="history-desc">옛 서울시청사 리모델링 시작</div></div>
          </div>
        </div>
      </div>

      <div class="history-group">
        <h2 class="history-year">2007</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2007.10.29.<br>~ 2008.06.17.</div><div class="history-desc">서울대표도서관 건립 기본계획을 위한 학술용역 실시</div></div>
          </div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">2007.09.20.</div><div class="history-desc">서소문별관1동 다산플라자 지하 이전<br>도서관법 공포(지역대표도서관 운영 의무화)</div></div>
          </div>
        </div>
      </div>
    </div>

    <%-- 1980~1999 --%>
    <div id="period-1980" class="period-panel" style="display:none">
      <div class="history-group">
        <h2 class="history-year">1997</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">1997.09.20.</div><div class="history-desc">을지로별관으로 이전 서울특별시 종합자료관으로 개관</div></div>
          </div>
        </div>
      </div>

      <div class="history-group">
        <h2 class="history-year">1991</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">1991.10.08.</div><div class="history-desc">서울특별시 청사내 시정자료실 개관</div></div>
          </div>
        </div>
      </div>

      <div class="history-group">
        <h2 class="history-year">1980</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">1980.05.01.</div><div class="history-desc">서울특별시 종합자료실로 개칭</div></div>
          </div>
        </div>
      </div>
    </div>

    <%-- 1960~1979 --%>
    <div id="period-1960" class="period-panel" style="display:none">
      <div class="history-group">
        <h2 class="history-year">1971</h2>
        <div class="history-events">
          <div class="history-line"></div>
          <div class="history-event">
            <div class="history-dot"></div>
            <div><div class="history-date">1971.04.26.</div><div class="history-desc">도시개발 자료센터 설립</div></div>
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
  ['2000','1980','1960'].forEach(function(k){
    var btn = document.getElementById('btn-'+k);
    btn.className = k===key ? 'btn btn-primary btn-sm' : 'btn btn-outline btn-sm';
  });
}
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
