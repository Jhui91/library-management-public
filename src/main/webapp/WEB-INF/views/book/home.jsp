<%-- /WEB-INF/views/book/home.jsp
     피그마 BookList.tsx + HeroSlider.tsx + QuickMenu.tsx 기반
     섹션: HeroSlider → QuickMenu → 도서관소식(탭+달력) → 신작자료 → 사서추천
     이미지 없는 모든 공간 → .img-ph-* 클래스로 공간 유지
--%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="" scope="request"/>
<c:set var="pageCss"   value="home.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>

<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="home-sections">

<%-- ═══════════════════════════════════════════════
     1. HERO SLIDER
     피그마: h-[220px] md:h-[400px] · 5초 자동전환
             색상 그라디언트 + 배경이미지 mix-blend
     ═══════════════════════════════════════════════ --%>
<section aria-label="메인 배너">
  <div class="hero-slider" id="heroSlider">

    <%-- 슬라이드 1 --%>
    <div class="slide active" data-idx="0">
      <div class="slide-overlay slide-bg-1"></div>
      <div class="slide-img" style="background-image:url('https://images.unsplash.com/photo-1507842217343-583bb7270b66?w=1200&h=500&fit=crop')"></div>
      <div class="slide-content">
        <div>
          <div class="slide-subtitle">해설이 있는 K-컬처</div>
          <h2 class="slide-title">서울작은도서관<br>삼삼 체험관</h2>
          <p class="slide-desc">신기술이 융합된 도서관만의 특별 콘텐츠를 전시 체험과 공개 출판보물소</p>
        </div>
        <div class="slide-decor" aria-hidden="true">
          <div class="slide-decor-circle" style="background:#facc15"></div>
          <div class="slide-decor-circle" style="background:#60a5fa"></div>
          <div class="slide-decor-circle" style="background:#c084fc"></div>
          <div class="slide-decor-circle" style="background:#fb7185"></div>
        </div>
      </div>
    </div>

    <%-- 슬라이드 2 --%>
    <div class="slide" data-idx="1">
      <div class="slide-overlay slide-bg-2"></div>
      <div class="slide-img" style="background-image:url('https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=1200&h=500&fit=crop')"></div>
      <div class="slide-content">
        <div>
          <div class="slide-subtitle">언제 어디서나 편리하게</div>
          <h2 class="slide-title">디지털 도서관<br>서비스</h2>
          <p class="slide-desc">다양한 전자책과 오디오북을 온라인으로 이용하세요</p>
        </div>
        <div class="slide-decor" aria-hidden="true">
          <div class="slide-decor-circle" style="background:#34d399"></div>
          <div class="slide-decor-circle" style="background:#38bdf8"></div>
          <div class="slide-decor-circle" style="background:#818cf8"></div>
          <div class="slide-decor-circle" style="background:#fbbf24"></div>
        </div>
      </div>
    </div>

    <%-- 좌우 화살표 --%>
    <button class="slider-arrow slider-prev" id="sliderPrev" aria-label="이전 슬라이드">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"
           stroke-linecap="round" stroke-linejoin="round">
        <polyline points="15 18 9 12 15 6"/>
      </svg>
    </button>
    <button class="slider-arrow slider-next" id="sliderNext" aria-label="다음 슬라이드">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"
           stroke-linecap="round" stroke-linejoin="round">
        <polyline points="9 18 15 12 9 6"/>
      </svg>
    </button>

    <%-- 하단 인디케이터 --%>
    <div class="slider-indicators" role="group" aria-label="슬라이드 이동">
      <button class="slider-dot active" data-target="0" aria-label="슬라이드 1"></button>
      <button class="slider-dot"        data-target="1" aria-label="슬라이드 2"></button>
      <span class="slider-count" id="sliderCount">1 / 2</span>
    </div>

  </div>
</section>

<%-- ═══════════════════════════════════════════════
     2. 퀵 메뉴
     피그마 QuickMenu.tsx: 8개 아이템
     ═══════════════════════════════════════════════ --%>
<section aria-label="빠른 메뉴">
  <div class="quick-menu">

    <a href="${ctx}/digital-reservation" class="quick-menu-item">
      <div class="quick-icon quick-icon-blue">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
      </div>
      <span class="quick-label">디지털도서관 예약</span>
    </a>

    <a href="${ctx}/search" class="quick-menu-item">
      <div class="quick-icon quick-icon-green">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
      </div>
      <span class="quick-label">자료찾기 연계검색</span>
    </a>

    <a href="${ctx}/events-list" class="quick-menu-item">
      <div class="quick-icon quick-icon-purple">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="1 6 1 22 8 18 16 22 23 18 23 2 16 6 8 2 1 6"/><line x1="8" y1="2" x2="8" y2="18"/><line x1="16" y1="6" x2="16" y2="22"/></svg>
      </div>
      <span class="quick-label">온라인 전시</span>
    </a>

    <a href="${ctx}/education" class="quick-menu-item">
      <div class="quick-icon quick-icon-amber">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
      </div>
      <span class="quick-label">디지털 비디오 강좌 활용 교육</span>
    </a>

    <a href="${ctx}/restaurant" class="quick-menu-item">
      <div class="quick-icon quick-icon-rose">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M18 8h1a4 4 0 0 1 0 8h-1"/><path d="M2 8h16v9a4 4 0 0 1-4 4H6a4 4 0 0 1-4-4V8z"/><line x1="6" y1="1" x2="6" y2="4"/><line x1="10" y1="1" x2="10" y2="4"/><line x1="14" y1="1" x2="14" y2="4"/></svg>
      </div>
      <span class="quick-label">식당</span>
    </a>

    <a href="${ctx}/online-services" class="quick-menu-item">
      <div class="quick-icon quick-icon-cyan">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="12" cy="12" r="10"/><line x1="2" y1="12" x2="22" y2="12"/><path d="M12 2a15.3 15.3 0 0 1 4 10 15.3 15.3 0 0 1-4 10 15.3 15.3 0 0 1-4-10 15.3 15.3 0 0 1 4-10z"/></svg>
      </div>
      <span class="quick-label">온라인서비스 찾아보기</span>
    </a>

    <a href="${ctx}/catalog" class="quick-menu-item">
      <div class="quick-icon quick-icon-indigo">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="8" y1="6" x2="21" y2="6"/><line x1="8" y1="12" x2="21" y2="12"/><line x1="8" y1="18" x2="21" y2="18"/><line x1="3" y1="6" x2="3.01" y2="6"/><line x1="3" y1="12" x2="3.01" y2="12"/><line x1="3" y1="18" x2="3.01" y2="18"/></svg>
      </div>
      <span class="quick-label">소장자료 목록</span>
    </a>

    <a href="${ctx}/new-books" class="quick-menu-item">
      <div class="quick-icon quick-icon-emerald">
        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/></svg>
      </div>
      <span class="quick-label">신착도서</span>
    </a>

  </div>
</section>

<%-- ═══════════════════════════════════════════════
     3. 도서관 소식
     피그마: grid lg:grid-cols-3 — 좌:탭(2col), 우:달력(1col)
     ═══════════════════════════════════════════════ --%>
<section aria-label="도서관 소식">
  <h2 class="section-title" style="margin-bottom:1.25rem">도서관 소식</h2>

  <div class="news-grid">

    <%-- 공지/행사 탭 --%>
    <div class="news-tabs">
      <div class="news-tab-list" role="tablist">
        <button class="news-tab-btn active" role="tab" data-news-tab="notice"
                aria-selected="true"  aria-controls="news-panel-notice">공지사항</button>
        <button class="news-tab-btn"        role="tab" data-news-tab="events"
                aria-selected="false" aria-controls="news-panel-events">행사안내</button>
      </div>

      <%-- 공지사항 패널 --%>
      <div class="news-tab-panel active" id="news-panel-notice" role="tabpanel">
        <ul class="notice-list">
          <c:choose>
            <c:when test="${not empty noticeList}">
              <c:forEach var="notice" items="${noticeList}" begin="0" end="3">
                <li>
                  <a href="${ctx}/notices/${notice.noticeId}" class="notice-item">
                    <div>
                      <p class="notice-title">${fn:escapeXml(notice.title)}</p>
                      <p class="notice-date">
                        ${fn:substring(notice.createdAt, 0, 10)}
                      </p>
                    </div>
                    <svg class="notice-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg>
                  </a>
                </li>
              </c:forEach>
            </c:when>
            <c:otherwise>
              <%-- 샘플 데이터 --%>
              <li><a href="${ctx}/notices" class="notice-item"><div><p class="notice-title">서고자료 이동에 따른 자료 이용제한 안내</p><p class="notice-date">2026-03-13</p></div><svg class="notice-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg></a></li>
              <li><a href="${ctx}/notices" class="notice-item"><div><p class="notice-title">미디어아트로 만나는 K-문학 '작가의 노트' 전시 &amp; 이벤트 안내</p><p class="notice-date">2026-03-19</p></div><svg class="notice-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg></a></li>
              <li><a href="${ctx}/notices" class="notice-item"><div><p class="notice-title">서울작은도서관 '라이브러리' 플랫폼 제1권 제2호 발간 안내</p><p class="notice-date">2026-03-16</p></div><svg class="notice-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg></a></li>
              <li><a href="${ctx}/notices" class="notice-item"><div><p class="notice-title">2026년 도서관 정보화 실태조사 실시 안내</p><p class="notice-date">2026-03-10</p></div><svg class="notice-chevron" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg></a></li>
            </c:otherwise>
          </c:choose>
        </ul>
        <a href="${ctx}/notices" class="notice-more-btn">
    더보기
    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <polyline points="9 18 15 12 9 6"/>
    </svg>
        </a>
      </div>

      <%-- 행사안내 패널 --%>
      <div class="news-tab-panel" id="news-panel-events" role="tabpanel">
        <c:choose>
          <c:when test="${not empty upcomingEvents}">
            <c:forEach var="ev" items="${upcomingEvents}" begin="0" end="1">
              <a href="${ctx}/events/${ev.eventId}" class="event-card-sm">
                <div class="event-thumb-wrap">
                  <c:choose>
                    <c:when test="${not empty ev.posterImage}">
                      <img src="${ctx}/upload/${fn:escapeXml(ev.posterImage)}" alt="${fn:escapeXml(ev.title)}">
                    </c:when>
                    <c:otherwise>
                      <%-- 이미지 없어도 동일한 크기 공간 유지 --%>
                      <div class="img-ph img-ph-event img-ph-md" aria-hidden="true">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                        <span>행사 이미지</span>
                      </div>
                    </c:otherwise>
                  </c:choose>
                </div>
                <div class="event-info">
                  <div class="event-date">
                  <c:choose>
                    <c:when test="${ev.dday eq 0}"> <span class="badge badge-danger"   style="font-size:.875rem;padding:.25rem .875rem">오늘</span></c:when>
                    <c:when test="${ev.dday gt 0}"> <span class="badge badge-primary"  style="font-size:.875rem;padding:.25rem .875rem">D-${ev.dday}</span></c:when>
                    <c:otherwise> <span class="badge badge-secondary" style="font-size:.875rem;padding:.25rem .875rem">종료</span></c:otherwise>
                  </c:choose>
                  </div>
                  <p class="event-title-sm">${fn:escapeXml(ev.title)}</p>
                  <p class="event-more-link">자세히보기 →</p>
                </div>
              </a>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <%-- 샘플 --%>
            <div class="event-card-sm">
              <div class="event-thumb-wrap">
                <div class="img-ph img-ph-event img-ph-md" aria-hidden="true">
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
                  <span>행사 이미지</span>
                </div>
              </div>
              <div class="event-info">
                <div class="event-category">강좌·교육</div>
                <p class="event-title-sm">2026 봄 독서 문화행사 — 작가와 함께하는 도서관</p>
                <p class="event-more-link">자세히보기 →</p>
              </div>
            </div>
          </c:otherwise>
        </c:choose>
        <a href="${ctx}/events-list" class="notice-more-btn">
          더보기
          <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="9 18 15 12 9 6"/></svg>
        </a>
      </div>
    </div>

    <%-- 달력 카드 --%>
    <div class="cal-card">
      <div class="cal-body">
        <div class="cal-selects">
          <select class="form-select" id="calYear" style="width:auto">
            <option value="2026">2026년</option>
            <option value="2027">2027년</option>
          </select>
          <select class="form-select" id="calMonth" style="width:auto">
            <c:forEach begin="1" end="12" var="m">
              <option value="${m}">${m}월</option>
            </c:forEach>
          </select>
        </div>
        <div class="cal-date-display">
          <div class="cal-date-big" id="calDateDisplay">—</div>
          <div class="cal-closed-notice">
            <div class="cal-closed-dot">!</div>
            <span>오늘은 휴관입니다.</span>
          </div>
          <div class="cal-open-notice">
            <div class="cal-open-dot">i</div>
            <span>도서관 운영시간 09:00~18:00</span>
          </div>
        </div>
        <div style="text-align:center;font-size:.875rem;color:var(--muted-fg);margin-bottom:.625rem">휴관일</div>
        <div class="cal-closed-days">

        </div>
      </div>
    </div>

  </div>
</section>

<%-- ═══════════════════════════════════════════════
     4. 신작자료
     피그마: Sparkles 아이콘 + grid cols-2/4
             이미지 없으면 .img-ph-cover
     ═══════════════════════════════════════════════ --%>
<section aria-label="신작자료">
  <div class="section-header">
    <h2 class="section-title">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M12 3l1.912 5.813a2 2 0 0 0 1.275 1.275L21 12l-5.813 1.912a2 2 0 0 0-1.275 1.275L12 21l-1.912-5.813a2 2 0 0 0-1.275-1.275L3 12l5.813-1.912a2 2 0 0 0 1.275-1.275L12 3z"/></svg>
      신작자료
    </h2>
    <a href="${ctx}/new-books" class="section-more">
      더보기
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="9 18 15 12 9 6"/></svg>
    </a>
  </div>

  <div class="book-grid">
    <c:choose>
      <c:when test="${not empty newBookList}">
        <c:forEach var="book" items="${newBookList}" begin="0" end="3">
          <a href="${ctx}/book/${book.bookId}/view" class="book-grid-item">
            <div class="book-cover">
              <div class="book-cover-inner">
                <c:choose>
                  <c:when test="${not empty book.image}">
                    <img src="${fn:escapeXml(book.image)}" alt="${fn:escapeXml(book.title)}" loading="lazy">
                  </c:when>
                  <c:otherwise>
                    <%-- 이미지 없어도 aspect-ratio 공간 유지 --%>
                    <div class="img-ph img-ph-cover img-ph-lg" aria-hidden="true">
                      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                      <span>표지 없음</span>
                    </div>
                  </c:otherwise>
                </c:choose>
              </div>
            </div>
            <p class="book-grid-title">${fn:escapeXml(book.title)}</p>
            <p class="book-grid-author">${fn:escapeXml(book.author)}</p>
          </a>
        </c:forEach>
      </c:when>
      <c:otherwise>
        <%-- 데이터 없을 때: placeholder 4개 --%>
        <c:forEach begin="0" end="3">
          <div class="book-grid-item" style="cursor:default">
            <div class="book-cover">
              <div class="book-cover-inner">
                <div class="img-ph img-ph-cover img-ph-lg" aria-hidden="true">
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                  <span>표지 없음</span>
                </div>
              </div>
            </div>
            <p class="book-grid-title" style="color:var(--muted-fg)">도서 정보 준비 중</p>
          </div>
        </c:forEach>
      </c:otherwise>
    </c:choose>
  </div>
</section>

<%-- ═══════════════════════════════════════════════
     5. 사서 추천도서
     피그마: BookCheck 아이콘 + grid cols-2/4
     ═══════════════════════════════════════════════ --%>
<section aria-label="사서 추천도서">
  <div class="section-header">
    <h2 class="section-title">
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/><polyline points="9 11 11 13 15 9"/></svg>
      사서 추천도서
    </h2>
    <a href="${ctx}/book/list" class="section-more">
      더보기
      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="9 18 15 12 9 6"/></svg>
    </a>
  </div>

  <div class="book-grid">
    <c:choose>
      <c:when test="${not empty recommendedBookList}">
        <c:forEach var="book" items="${recommendedBookList}" begin="0" end="3">
          <a href="${ctx}/book/${book.bookId}" class="book-grid-item">
            <div class="book-cover">
              <div class="book-cover-inner">
                <c:choose>
                  <c:when test="${not empty book.image}">
                    <img src="${fn:escapeXml(book.image)}" alt="${fn:escapeXml(book.title)}" loading="lazy">
                  </c:when>
                  <c:otherwise>
                    <div class="img-ph img-ph-cover img-ph-lg" aria-hidden="true">
                      <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                      <span>표지 없음</span>
                    </div>
                  </c:otherwise>
                </c:choose>
              </div>
            </div>
            <p class="book-grid-title">${fn:escapeXml(book.title)}</p>
            <p class="book-grid-author">${fn:escapeXml(book.author)}</p>
          </a>
        </c:forEach>
      </c:when>
      <c:otherwise>
        <c:forEach begin="0" end="3">
          <div class="book-grid-item" style="cursor:default">
            <div class="book-cover">
              <div class="book-cover-inner">
                <div class="img-ph img-ph-cover img-ph-lg" aria-hidden="true">
                  <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                  <span>표지 없음</span>
                </div>
              </div>
            </div>
            <p class="book-grid-title" style="color:var(--muted-fg)">도서 정보 준비 중</p>
          </div>
        </c:forEach>
      </c:otherwise>
    </c:choose>
  </div>
</section>

</div><%-- .home-sections --%>

<%-- ═══════════════════════════════════════════════
     페이지 JS
     ═══════════════════════════════════════════════ --%>
<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
$(function () {

  /* ── 히어로 슬라이더 ── */
  var slides   = document.querySelectorAll('#heroSlider .slide');
  var dots     = document.querySelectorAll('#heroSlider .slider-dot');
  var count   = $('#sliderCount');
  var cur      = 0;
  var total    = slides.length;
  var timer;

  function goSlide(idx) {
    slides[cur].classList.remove('active');
    dots[cur].classList.remove('active');
    cur = ((idx % total) + total) % total;
    slides[cur].classList.add('active');
    dots[cur].classList.add('active');
    count.text((cur + 1) + ' / ' + total);
  }
  function startAutoPlay() {
    timer = setInterval(function () { goSlide(cur + 1); }, 5000);
  }
  function resetTimer() { clearInterval(timer); startAutoPlay(); }

  $('#sliderPrev').on('click', function () { goSlide(cur - 1); resetTimer(); });
  $('#sliderNext').on('click', function () { goSlide(cur + 1); resetTimer(); });
  $(document).on('click', '.slider-dot', function () {
    goSlide(parseInt($(this).data('target'))); resetTimer();
  });
  startAutoPlay();

  /* ── 소식 탭 ── */
  $(document).on('click', '[data-news-tab]', function () {
    var tab = $(this).data('news-tab');
    $('[data-news-tab]').removeClass('active').attr('aria-selected', 'false');
    $(this).addClass('active').attr('aria-selected', 'true');
    $('.news-tab-panel').removeClass('active');
    $('#news-panel-' + tab).addClass('active');
  });

  /* ── 달력 날짜 표시 ── */
  var DOW = ['일','월','화','수','목','금','토'];
  // 2026년 공휴일 리스트 (일요일 제외 및 대체공휴일 포함)
  // 형식: "MM-DD"
  const holidays2026 = [
    "01-01", // 신정(목)
    "02-16", "02-17", "02-18", // 설날 연휴 (월-수)
    "03-02", // 삼일절 대체공휴일 (월)
    "05-01", // 근로자의 날 (금)
    "05-05", // 어린이날 (화)
    "05-25", // 부처님오신날 대체공휴일 (월)
    "06-03", // 지방선거 (수)
    "06-06", // 현충일 (토)
    "08-15", // 광복절 (토)
    "08-17", // 광복절 대체공휴일 (월)
    "09-24", "09-25", "09-26", // 추석 연휴 (목-토)
    "10-03", // 개천절 (토)
    "10-05", // 개천절 대체공휴일 (월)
    "10-09", // 한글날 (금)
    "12-25", // 크리스마스 (금)
  ];
  function updateCal() {
    // 1. 연도 및 월 변수 세팅 (상수형태로 통일)
    const now = new Date();
    const y = parseInt($('#calYear').val(), 10) || now.getFullYear();
    const m = parseInt($('#calMonth').val(), 10) || (now.getMonth() + 1);

    // 2. 표시할 일자 계산 (선택한 달이 이번 달이면 오늘, 아니면 1일)
    const displayDay = (now.getFullYear() === y && (now.getMonth() + 1) === m) ? now.getDate() : 1;
    const dObj = new Date(y, m - 1, displayDay);

    // 3. 날짜 문자열 변환 (재사용을 위해 미리 변수화)
    const mm = String(m).padStart(2, '0');
    const dd = String(displayDay).padStart(2, '0');
    const dow = DOW[dObj.getDay()];

    // 큰 날짜 표시 업데이트
    $('#calDateDisplay').text(mm + '월 ' + dd + '일 (' + dow + ')');

    // 4. 휴관일 자동 계산
    const closedDays = [];
    const lastDay = new Date(y, m, 0).getDate();

    for (let i = 1; i <= lastDay; i++) {
      let date = new Date(y, m - 1, i);
      let dayOfWeek = date.getDay(); // 0:일, 1:월, ...
      let dateStr = mm + "-" + String(i).padStart(2, '0'); // mm 변수 재사용

      // 로직: 월요일(1)이거나, (공휴일 리스트에 있고 일요일이 아닌 경우)
      if (dayOfWeek === 1 || (holidays2026.includes(dateStr) && dayOfWeek !== 0)) {
        closedDays.push(String(i).padStart(2, '0') + "일");
      }
    }

    // 5. 화면 출력
    const $container = $('.cal-closed-days').empty();
    closedDays.forEach(day => {
      $container.append('<span class="cal-closed-day">' + day + '</span>');
    });

    // 6. 기준일(오늘 혹은 1일) 휴관 여부 체크
    const todayStr = mm + "-" + dd;
    const isTodayClosed = (dObj.getDay() === 1 || (holidays2026.includes(todayStr) && dObj.getDay() !== 0));
    $('.cal-closed-notice').toggle(isTodayClosed);
    $('.cal-open-notice').toggle(!isTodayClosed);
  }

  $('#calYear, #calMonth').on('change', updateCal);
  // 오늘 월 기본 선택
  var now = new Date();
  $('#calMonth').val(now.getMonth() + 1);
  updateCal();

});
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
