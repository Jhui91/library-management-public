<%-- /WEB-INF/views/admin/recommended.jsp — 추천 도서 관리 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="추천 도서 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<%-- ────────────────────────────────────────────
     페이지 헤더
     ──────────────────────────────────────────── --%>
<div style="margin-bottom:1.5rem">
  <h1 style="font-size:1.375rem;font-weight:var(--fw-bold);margin-bottom:.25rem">추천 도서 관리</h1>
  <p style="font-size:.875rem;color:var(--muted-fg)">사서 추천 도서와 신작 도서를 각 4권씩 설정합니다.</p>
</div>

<%-- ────────────────────────────────────────────
     탭 (사서 추천 / 신작 추천)
     ──────────────────────────────────────────── --%>
<div class="tab-box" style="margin-bottom:1.5rem">
  <button class="tab-box-btn active" id="tabStaff" onclick="switchTab('staff')">
    <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
      <path d="M12 2l3.09 6.26L22 9.27l-5 4.87 1.18 6.88L12 17.77l-6.18 3.25L7 14.14 2 9.27l6.91-1.01L12 2z"/>
    </svg>
    사서 추천
  </button>
  <button class="tab-box-btn" id="tabNew" onclick="switchTab('new')">
    <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
      <circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="16"/><line x1="8" y1="12" x2="16" y2="12"/>
    </svg>
    신작 추천
  </button>
</div>

<%-- ══════════════════════════════════════════════════════════
     ① 사서 추천 탭
     ══════════════════════════════════════════════════════════ --%>
<div id="panelStaff">

  <div style="display:grid;grid-template-columns:1fr 1fr;gap:1.5rem">
    <style>@media(max-width:900px){.rec-grid{grid-template-columns:1fr!important}}</style>
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:1.5rem" class="rec-grid">

      <%-- ── 왼쪽: 도서 검색 박스 ── --%>
      <div class="card" style="grid-column:1/-1;padding:1.25rem 1.5rem">
        <h2 style="font-size:1rem;font-weight:var(--fw-bold);margin-bottom:1rem;display:flex;align-items:center;gap:.5rem">
          <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="var(--primary)" stroke-width="2"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>
          도서 검색 &amp; 추가
        </h2>

        <%-- 검색 입력창 --%>
        <div style="position:relative;max-width:480px">
          <div class="input-group">
            <input type="text" id="staffSearchInput" class="form-input"
                   placeholder="도서 제목으로 검색 (예: 채식주의자)"
                   autocomplete="off"
                   style="padding-right:2.5rem">
            <svg style="position:absolute;right:.75rem;top:50%;transform:translateY(-50%);pointer-events:none"
                 width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#94a3b8" stroke-width="2">
              <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
            </svg>
          </div>

          <%-- 자동완성 드롭다운 --%>
          <div id="staffDropdown" class="search-dropdown" style="display:none">
            <%-- JS로 렌더링 --%>
          </div>
        </div>

        <p style="font-size:.8125rem;color:var(--muted-fg);margin-top:.5rem">
          글자를 입력하면 DB 소장 도서가 실시간으로 표시됩니다. 클릭하면 추천 목록에 추가됩니다.
        </p>
      </div>

    </div>
  </div>

  <%-- ── 사서 추천 슬롯 4개 ── --%>
  <div class="admin-table-card" style="margin-top:1.25rem">
    <div class="admin-table-header">
      <span class="admin-table-title">사서 추천 도서 목록</span>
      <span id="staffCountBadge" class="badge badge-outline">0 / 4</span>
    </div>

    <%-- 슬롯 카드 그리드 --%>
    <div id="staffSlots" style="display:grid;grid-template-columns:repeat(4,1fr);gap:1rem;padding:1.25rem 1.5rem">
      <c:forEach begin="0" end="3" var="i">
        <div class="rec-slot" data-slot="${i}" data-type="staff">
          <%-- 비어있는 슬롯 기본 UI --%>
          <div class="rec-slot-empty">
            <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="#cbd5e1" stroke-width="1.5">
              <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/>
              <line x1="12" y1="10" x2="12" y2="16"/><line x1="9" y1="13" x2="15" y2="13"/>
            </svg>
            <p class="rec-slot-label">슬롯 ${i+1}</p>
            <p class="rec-slot-hint">도서를 검색해서<br>추가하세요</p>
          </div>
        </div>
      </c:forEach>
    </div>

    <div style="padding:0 1.5rem 1.25rem;display:flex;justify-content:flex-end;gap:.75rem">
      <button class="btn btn-ghost btn-sm" onclick="clearAll('staff')">전체 비우기</button>
      <button class="btn btn-primary" onclick="saveRecommended('staff')" id="staffSaveBtn">
        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"/><polyline points="17 21 17 13 7 13 7 21"/><polyline points="7 3 7 8 15 8"/></svg>
        저장
      </button>
    </div>
  </div>

</div><%-- /panelStaff --%>


<%-- ══════════════════════════════════════════════════════════
     ② 신작 추천 탭
     ══════════════════════════════════════════════════════════ --%>
<div id="panelNew" style="display:none">

  <%-- 안내 배너 --%>
  <div class="alert alert-info" style="margin-bottom:1.25rem">
    <svg class="alert-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
    <div>
      <strong>신작 도서 자동 추천</strong> — DB에 최근 등록된 도서 4권이 자동으로 신작 추천에 등록됩니다.<br>
      수동으로 조정하고 싶은 경우 아래 목록에서 개별 제거하거나 특정 도서로 교체할 수 있습니다.
    </div>
  </div>

  <%-- 자동 갱신 설정 --%>
  <div class="card" style="margin-bottom:1.25rem">
    <div style="padding:1rem 1.5rem;display:flex;align-items:center;justify-content:space-between;flex-wrap:wrap;gap:1rem">
      <div>
        <p style="font-weight:var(--fw-semibold);font-size:.9375rem">자동 갱신 설정</p>
        <p style="font-size:.8125rem;color:var(--muted-fg);margin-top:.125rem">신규 도서 등록 시 자동으로 신작 목록을 최신화합니다.</p>
      </div>
      <div style="display:flex;align-items:center;gap:1rem">
        <label class="toggle-wrap" style="display:flex;align-items:center;gap:.625rem;cursor:pointer">
          <input type="checkbox" id="autoRefreshToggle" checked style="display:none" onchange="toggleAutoRefresh(this)">
          <div class="toggle-track" id="toggleTrack">
            <div class="toggle-thumb"></div>
          </div>
          <span id="autoRefreshLabel" style="font-size:.875rem;font-weight:600;color:var(--primary)">자동 갱신 켜짐</span>
        </label>
        <button class="btn btn-outline btn-sm" onclick="refreshNewBooks()">
          <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="23 4 23 10 17 10"/><polyline points="1 20 1 14 7 14"/><path d="M3.51 9a9 9 0 0 1 14.85-3.36L23 10M1 14l4.64 4.36A9 9 0 0 0 20.49 15"/></svg>
          지금 갱신
        </button>
      </div>
    </div>
  </div>

  <%-- 신작 슬롯 4개 --%>
  <div class="admin-table-card">
    <div class="admin-table-header">
      <span class="admin-table-title">신작 추천 도서 목록</span>
      <span id="newCountBadge" class="badge badge-outline">0 / 4</span>
    </div>

    <%-- 신작 수동 검색 (교체용) --%>
    <div style="padding:1rem 1.5rem;border-bottom:1px solid var(--border)">
      <div style="display:flex;align-items:center;gap:.75rem;flex-wrap:wrap">
        <div style="position:relative">
          <input type="text" id="newSearchInput" class="form-input"
                 placeholder="특정 도서로 교체 (제목 검색)"
                 autocomplete="off"
                 style="width:280px;padding-right:2.5rem">
          <svg style="position:absolute;right:.75rem;top:50%;transform:translateY(-50%);pointer-events:none"
               width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="#94a3b8" stroke-width="2">
            <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
          </svg>
          <div id="newDropdown" class="search-dropdown" style="display:none"></div>
        </div>
        <p style="font-size:.8125rem;color:var(--muted-fg)">특정 도서를 직접 신작 목록에 추가하려면 검색 후 클릭하세요.</p>
      </div>
    </div>

    <div id="newSlots" style="display:grid;grid-template-columns:repeat(4,1fr);gap:1rem;padding:1.25rem 1.5rem">
      <c:forEach begin="0" end="3" var="i">
        <div class="rec-slot" data-slot="${i}" data-type="new">
          <div class="rec-slot-empty">
            <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="#cbd5e1" stroke-width="1.5">
              <circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="16"/><line x1="8" y1="12" x2="16" y2="12"/>
            </svg>
            <p class="rec-slot-label">슬롯 ${i+1}</p>
            <p class="rec-slot-hint">자동 갱신 대기 중</p>
          </div>
        </div>
      </c:forEach>
    </div>

    <div style="padding:0 1.5rem 1.25rem;display:flex;justify-content:flex-end;gap:.75rem">
      <button class="btn btn-ghost btn-sm" onclick="clearAll('new')">전체 비우기</button>
      <button class="btn btn-primary" onclick="saveRecommended('new')" id="newSaveBtn">
        <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"/><polyline points="17 21 17 13 7 13 7 21"/><polyline points="7 3 7 8 15 8"/></svg>
        저장
      </button>
    </div>
  </div>

</div><%-- /panelNew --%>


<%-- ══════════════════════════════════════════════════════════
     CSS
     ══════════════════════════════════════════════════════════ --%>
<style>
/* 검색 드롭다운 */
.search-dropdown {
  position: absolute;
  top: calc(100% + 4px);
  left: 0;
  width: 400px;
  max-height: 300px;
  overflow-y: auto;
  background: #fff;
  border: 1px solid var(--border);
  border-radius: var(--radius);
  box-shadow: 0 8px 24px rgba(0,0,0,.12);
  z-index: 200;
}
.search-dropdown-item {
  display: flex;
  align-items: center;
  gap: .75rem;
  padding: .625rem .875rem;
  cursor: pointer;
  border-bottom: 1px solid var(--border);
  transition: background .12s;
}
.search-dropdown-item:last-child { border-bottom: none; }
.search-dropdown-item:hover { background: var(--primary-lt, #eff6ff); }
.search-dropdown-item img {
  width: 2rem; height: 2.75rem;
  object-fit: cover; border-radius: 2px;
  flex-shrink: 0;
  border: 1px solid var(--border);
}
.search-dropdown-item .book-ph {
  width: 2rem; height: 2.75rem;
  background: var(--secondary);
  border-radius: 2px; flex-shrink: 0;
  display: flex; align-items: center; justify-content: center;
}
.search-dropdown-item .book-ph svg { width: 1rem; height: 1rem; stroke: #94a3b8; }
.dropdown-book-title {
  font-size: .875rem; font-weight: var(--fw-semibold);
  color: var(--fg); line-height: 1.4;
  display: -webkit-box; -webkit-line-clamp: 2;
  -webkit-box-orient: vertical; overflow: hidden;
}
.dropdown-book-meta {
  font-size: .75rem; color: var(--muted-fg); margin-top: .125rem;
}
.dropdown-book-badge {
  flex-shrink: 0; margin-left: auto;
}
.dropdown-loading {
  padding: 1rem; text-align: center;
  font-size: .875rem; color: var(--muted-fg);
}
.dropdown-empty {
  padding: 1.25rem; text-align: center;
  font-size: .875rem; color: var(--muted-fg);
}

/* 추천 슬롯 */
.rec-slot {
  border: 2px dashed #e2e8f0;
  border-radius: var(--radius);
  min-height: 220px;
  background: var(--secondary);
  transition: border-color .15s;
  position: relative;
  overflow: hidden;
}
.rec-slot.has-book {
  border-style: solid;
  border-color: var(--primary);
  background: #fff;
}
.rec-slot-empty {
  display: flex; flex-direction: column;
  align-items: center; justify-content: center;
  height: 100%; min-height: 220px;
  padding: 1.5rem 1rem; text-align: center;
}
.rec-slot-label {
  font-size: .8125rem; font-weight: 600;
  color: #94a3b8; margin: .625rem 0 .25rem;
}
.rec-slot-hint {
  font-size: .75rem; color: #cbd5e1; line-height: 1.5;
}

/* 슬롯 책 카드 */
.rec-book-card {
  display: flex; flex-direction: column;
  height: 100%; min-height: 220px;
}
.rec-book-cover {
  width: 100%; aspect-ratio: 2/3;
  object-fit: cover; display: block;
}
.rec-book-cover-ph {
  width: 100%; aspect-ratio: 2/3;
  background: linear-gradient(135deg, #e2e8f0, #f1f5f9);
  display: flex; align-items: center; justify-content: center;
}
.rec-book-cover-ph svg { width: 2.5rem; height: 2.5rem; stroke: #94a3b8; }
.rec-book-info {
  padding: .625rem .75rem;
  flex: 1; display: flex; flex-direction: column; gap: .25rem;
}
.rec-book-title {
  font-size: .875rem; font-weight: 700; color: var(--fg);
  line-height: 1.4;
  display: -webkit-box; -webkit-line-clamp: 2;
  -webkit-box-orient: vertical; overflow: hidden;
}
.rec-book-author {
  font-size: .75rem; color: var(--muted-fg);
}
.rec-book-status {
  margin-top: auto; padding-top: .375rem;
}
.rec-book-remove {
  position: absolute; top: .375rem; right: .375rem;
  width: 1.625rem; height: 1.625rem;
  background: rgba(239,68,68,.9); color: #fff;
  border: none; border-radius: 50%;
  display: flex; align-items: center; justify-content: center;
  cursor: pointer; font-size: .875rem; line-height: 1;
  box-shadow: 0 1px 4px rgba(0,0,0,.2);
  transition: background .15s;
}
.rec-book-remove:hover { background: #dc2626; }

/* 슬롯 순서 번호 배지 */
.rec-slot-num {
  position: absolute; top: .375rem; left: .375rem;
  width: 1.5rem; height: 1.5rem;
  background: var(--primary); color: #fff;
  border-radius: 50%; display: flex; align-items: center; justify-content: center;
  font-size: .6875rem; font-weight: 700;
  box-shadow: 0 1px 4px rgba(0,0,0,.2);
}

/* 탭 */
.tab-box { display: flex; gap: .5rem; }
.tab-box-btn {
  display: inline-flex; align-items: center; gap: .5rem;
  padding: .5rem 1.25rem; border-radius: var(--radius);
  border: 1px solid var(--border); background: var(--secondary);
  font-size: .875rem; font-weight: 600; color: var(--muted-fg);
  cursor: pointer; transition: all .15s;
}
.tab-box-btn.active {
  background: var(--primary); color: #fff; border-color: var(--primary);
}
.tab-box-btn svg { flex-shrink: 0; }

/* 토글 스위치 */
.toggle-track {
  width: 2.5rem; height: 1.375rem;
  background: #e2e8f0; border-radius: 999px;
  position: relative; transition: background .2s; cursor: pointer;
}
.toggle-track.on { background: var(--primary); }
.toggle-thumb {
  position: absolute; top: .1875rem; left: .1875rem;
  width: 1rem; height: 1rem; border-radius: 50%;
  background: #fff; box-shadow: 0 1px 3px rgba(0,0,0,.25);
  transition: transform .2s;
}
.toggle-track.on .toggle-thumb { transform: translateX(1.125rem); }
</style>

<%-- ══════════════════════════════════════════════════════════
     JavaScript
     ══════════════════════════════════════════════════════════ --%>
<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
var CTX = '${ctx}';

/* ── 탭 전환 ───────────────────────────────────────────── */
function switchTab(type) {
  document.getElementById('panelStaff').style.display = type === 'staff' ? '' : 'none';
  document.getElementById('panelNew').style.display   = type === 'new'   ? '' : 'none';
  document.getElementById('tabStaff').classList.toggle('active', type === 'staff');
  document.getElementById('tabNew').classList.toggle('active', type === 'new');
}

/* ── 슬롯 데이터 ───────────────────────────────────────── */
var slotData = { staff: [null,null,null,null], new: [null,null,null,null] };

/* ── 검색 자동완성 ─────────────────────────────────────── */
function initSearch(inputId, dropdownId, type) {
  var $input = document.getElementById(inputId);
  var $drop  = document.getElementById(dropdownId);
  var timer  = null;

  $input.addEventListener('input', function() {
    clearTimeout(timer);
    var q = this.value.trim();
    if (q.length < 1) { $drop.style.display='none'; return; }
    // 로딩 표시
    $drop.innerHTML = '<div class="dropdown-loading">검색 중...</div>';
    $drop.style.display = 'block';
    timer = setTimeout(function() { fetchBooks(q, $drop, type); }, 250);
  });

  // 바깥 클릭 시 닫기
  document.addEventListener('click', function(e) {
    if (!$input.contains(e.target) && !$drop.contains(e.target)) {
      $drop.style.display = 'none';
    }
  });

  $input.addEventListener('focus', function() {
    if (this.value.trim().length > 0 && $drop.innerHTML !== '') {
      $drop.style.display = 'block';
    }
  });
}

function fetchBooks(keyword, $drop, type) {
  // AdminBookController의 /admin/books 검색 API 활용
  // books 테이블에서 제목 포함 검색 (searchTop5 기준)
  $.getJSON(CTX + '/admin/recommended/search?q=' + encodeURIComponent(keyword))
    .done(function(list) {
      renderDropdown(list, $drop, type);
    })
    .fail(function() {
      $drop.innerHTML = '<div class="dropdown-empty">검색 실패. 다시 시도해주세요.</div>';
    });
}

function renderDropdown(list, $drop, type) {
  if (!list || list.length === 0) {
    $drop.innerHTML = '<div class="dropdown-empty">검색 결과가 없습니다.</div>';
    return;
  }

  var html = '';
  list.forEach(function(book) {
    var alreadyIn = slotData[type].some(function(s){ return s && s.bookId == book.bookId; });
    var statusBadge = '';
    if (book.status === 'available')
      statusBadge = '<span class="badge badge-available" style="font-size:.625rem">대출가능</span>';
    else if (book.status === 'borrowed')
      statusBadge = '<span class="badge badge-borrowed" style="font-size:.625rem">대출중</span>';

    html += '<div class="search-dropdown-item' + (alreadyIn ? ' already' : '') + '"'
          + ' onclick="addBookToSlot(' + JSON.stringify(book).replace(/"/g,'&quot;') + ',\'' + type + '\')" >';

    if (book.image) {
      html += '<img src="' + escHtml(book.image) + '" alt="">';
    } else {
      html += '<div class="book-ph"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg></div>';
    }

    html += '<div style="flex:1;min-width:0">'
          +   '<div class="dropdown-book-title">' + escHtml(book.title) + '</div>'
          +   '<div class="dropdown-book-meta">' + escHtml(book.author) + ' · ' + escHtml(book.publisher||'') + '</div>'
          + '</div>';

    if (alreadyIn) {
      html += '<span class="badge badge-secondary dropdown-book-badge" style="font-size:.625rem;flex-shrink:0">추가됨</span>';
    } else {
      html += statusBadge ? '<span class="dropdown-book-badge">' + statusBadge + '</span>' : '';
    }

    html += '</div>';
  });

  $drop.innerHTML = html;
}

/* ── 슬롯에 도서 추가 ──────────────────────────────────── */
function addBookToSlot(book, type) {
  // 이미 추가된 경우
  if (slotData[type].some(function(s){ return s && s.bookId == book.bookId; })) {
    Toast.info('이미 추가된 도서입니다.');
    return;
  }

  // 빈 슬롯 찾기
  var emptyIdx = slotData[type].indexOf(null);
  if (emptyIdx === -1) {
    Toast.warning('슬롯이 가득 찼습니다. 기존 도서를 먼저 제거해주세요.');
    return;
  }

  slotData[type][emptyIdx] = book;
  renderSlot(type, emptyIdx);
  updateBadge(type);

  // 검색창 초기화
  var inputId = type === 'staff' ? 'staffSearchInput' : 'newSearchInput';
  var dropId  = type === 'staff' ? 'staffDropdown'    : 'newDropdown';
  document.getElementById(inputId).value = '';
  document.getElementById(dropId).style.display = 'none';

  Toast.success('"' + book.title + '"이 추가되었습니다.');
}

/* ── 슬롯 렌더링 ───────────────────────────────────────── */
function renderSlot(type, idx) {
  var book = slotData[type][idx];
  var $container = document.getElementById(type === 'staff' ? 'staffSlots' : 'newSlots');
  var $slot = $container.querySelectorAll('.rec-slot')[idx];

  if (!book) {
    // 빈 슬롯
    $slot.className = 'rec-slot';
    $slot.innerHTML =
      '<div class="rec-slot-empty">'
      + '<svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="#cbd5e1" stroke-width="1.5"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/><line x1="12" y1="10" x2="12" y2="16"/><line x1="9" y1="13" x2="15" y2="13"/></svg>'
      + '<p class="rec-slot-label">슬롯 ' + (idx+1) + '</p>'
      + '<p class="rec-slot-hint">'
      + (type === 'staff' ? '도서를 검색해서<br>추가하세요' : '자동 갱신 대기 중')
      + '</p>'
      + '</div>';
    return;
  }

  var statusBadge = '';
  if (book.status === 'available')
    statusBadge = '<span class="badge badge-available" style="font-size:.6875rem">대출가능</span>';
  else if (book.status === 'borrowed')
    statusBadge = '<span class="badge badge-secondary" style="font-size:.6875rem">대출중</span>';

  $slot.className = 'rec-slot has-book';
  $slot.innerHTML =
    '<span class="rec-slot-num">' + (idx+1) + '</span>'
    + '<button class="rec-book-remove" onclick="removeFromSlot(\'' + type + '\',' + idx + ')" title="제거">✕</button>'
    + '<div class="rec-book-card">'
    + (book.image
       ? '<img class="rec-book-cover" src="' + escHtml(book.image) + '" alt="">'
       : '<div class="rec-book-cover-ph"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg></div>')
    + '<div class="rec-book-info">'
    +   '<div class="rec-book-title">' + escHtml(book.title) + '</div>'
    +   '<div class="rec-book-author">' + escHtml(book.author) + '</div>'
    +   '<div class="rec-book-status">' + statusBadge + '</div>'
    + '</div></div>';
}

/* ── 슬롯에서 제거 ─────────────────────────────────────── */
function removeFromSlot(type, idx) {
  var title = slotData[type][idx] ? slotData[type][idx].title : '';
  slotData[type][idx] = null;
  renderSlot(type, idx);
  updateBadge(type);
  if (title) Toast.info('"' + title + '"이 제거되었습니다.');
}

/* ── 전체 비우기 ───────────────────────────────────────── */
function clearAll(type) {
  if (!confirm('추천 목록을 모두 비우시겠습니까?')) return;
  slotData[type] = [null,null,null,null];
  [0,1,2,3].forEach(function(i){ renderSlot(type, i); });
  updateBadge(type);
}

/* ── 뱃지 업데이트 ─────────────────────────────────────── */
function updateBadge(type) {
  var cnt = slotData[type].filter(function(s){ return s !== null; }).length;
  document.getElementById(type === 'staff' ? 'staffCountBadge' : 'newCountBadge')
    .textContent = cnt + ' / 4';
}

/* ── 저장 ──────────────────────────────────────────────── */
function saveRecommended(type) {
  var books = slotData[type].filter(function(s){ return s !== null; });
  if (books.length === 0) {
    Toast.warning('추가된 도서가 없습니다.');
    return;
  }

  var btnId = type === 'staff' ? 'staffSaveBtn' : 'newSaveBtn';
  var $btn = document.getElementById(btnId);
  $btn.disabled = true;
  $btn.textContent = '저장 중...';

  $.ajax({
    url: CTX + '/admin/recommended/save',
    type: 'POST',
    contentType: 'application/json',
    data: JSON.stringify({
      recType: type,
      bookIds: books.map(function(b){ return b.bookId; })
    })
  }).done(function() {
    Toast.success('저장되었습니다.');
    loadCurrentRecommended(type);
  }).fail(function() {
    Toast.error('저장에 실패했습니다. 다시 시도해주세요.');
  }).always(function() {
    $btn.disabled = false;
    $btn.innerHTML = '<svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><path d="M19 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11l5 5v11a2 2 0 0 1-2 2z"/><polyline points="17 21 17 13 7 13 7 21"/><polyline points="7 3 7 8 15 8"/></svg> 저장';
  });
}

/* ── 현재 DB 추천 목록 로드 ────────────────────────────── */
function loadCurrentRecommended(type) {
  $.getJSON(CTX + '/admin/recommended/list?type=' + type)
    .done(function(list) {
      slotData[type] = [null,null,null,null];
      list.forEach(function(book, i) {
        if (i < 4) slotData[type][i] = book;
      });
      [0,1,2,3].forEach(function(i){ renderSlot(type, i); });
      updateBadge(type);
    });
}

/* ── 신작 지금 갱신 ────────────────────────────────────── */
function refreshNewBooks() {
  var $btn = event.currentTarget;
  $btn.disabled = true;
  $.post(CTX + '/admin/recommended/refresh-new')
    .done(function() {
      Toast.success('신작 도서가 최신 등록 순으로 갱신되었습니다.');
      loadCurrentRecommended('new');
    })
    .fail(function() {
      Toast.error('갱신에 실패했습니다.');
    })
    .always(function() { $btn.disabled = false; });
}

/* ── 토글 (자동갱신) ───────────────────────────────────── */
function toggleAutoRefresh(checkbox) {
  var $track = document.getElementById('toggleTrack');
  var $label = document.getElementById('autoRefreshLabel');
  if (checkbox.checked) {
    $track.classList.add('on');
    $label.textContent = '자동 갱신 켜짐';
    $label.style.color = 'var(--primary)';
  } else {
    $track.classList.remove('on');
    $label.textContent = '자동 갱신 꺼짐';
    $label.style.color = 'var(--muted-fg)';
  }
}
// 초기 토글 상태
document.getElementById('toggleTrack').classList.add('on');

/* ── 헬퍼 ─────────────────────────────────────────────── */
function escHtml(s) {
  if (!s) return '';
  return String(s)
    .replace(/&/g,'&amp;').replace(/</g,'&lt;')
    .replace(/>/g,'&gt;').replace(/"/g,'&quot;');
}

/* ── 페이지 초기화 ─────────────────────────────────────── */
$(function () {
  // 검색 자동완성 초기화
  initSearch('staffSearchInput', 'staffDropdown', 'staff');
  initSearch('newSearchInput',   'newDropdown',   'new');

  // 현재 DB 데이터 로드
  loadCurrentRecommended('staff');
  loadCurrentRecommended('new');
});
</script>

<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
