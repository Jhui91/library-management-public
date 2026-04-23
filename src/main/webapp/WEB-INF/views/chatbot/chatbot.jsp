<%-- /WEB-INF/views/chatbot/chatbot.jsp
     챗봇 팝업 레이어 — layout/footer.jsp에 include
     이미지(국회도서관 챗봇) 디자인 기반
--%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<%-- ══════════════════════════════════════════════
     챗봇 팝업 컨테이너
     ══════════════════════════════════════════════ --%>
<div id="chatbotPopup" class="cb-popup" role="dialog" aria-modal="true"
     aria-label="AI 사서 나비" style="display:none">

  <%-- ── 헤더 ─────────────────────────────────── --%>
  <div class="cb-header">
    <div class="cb-header-row1">
      <div class="cb-header-btns">
        <button class="cb-hbtn" id="cbNewChat">
          <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="23 4 23 10 17 10"/><polyline points="1 20 1 14 7 14"/><path d="M3.51 9a9 9 0 0 1 14.85-3.36L23 10M1 14l4.64 4.36A9 9 0 0 0 20.49 15"/></svg>
          새 대화
        </button>
        <button class="cb-hbtn" id="cbHelp">
          <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><circle cx="12" cy="12" r="10"/><path d="M9.09 9a3 3 0 0 1 5.83 1c0 2-3 3-3 3"/><line x1="12" y1="17" x2="12.01" y2="17"/></svg>
          도움말
        </button>
      </div>
      <button class="cb-close" id="cbClose" aria-label="닫기">✕</button>
    </div>

    <%-- 환영 말풍선 + 로봇 아이콘 --%>
    <div class="cb-welcome">
      <div class="cb-welcome-txt">
        <p class="cb-greeting">안녕하세요!<br>서울작은도서관 AI 사서 나비에게 물어보세요.</p>
        <p class="cb-q-text">무엇을 도와드릴까요?</p>
      </div>
      <div class="cb-robot">
        <%-- 로봇 아이콘 (말풍선 + 로봇 얼굴) --%>
        <svg width="64" height="64" viewBox="0 0 80 80" fill="none">
          <%-- 배경 원 --%>
          <circle cx="40" cy="40" r="36" fill="rgba(255,255,255,0.15)"/>
          <%-- 말풍선 3개 --%>
          <rect x="46" y="8"  width="20" height="14" rx="4" fill="rgba(255,255,255,0.9)"/>
          <polygon points="50,22 46,28 56,22" fill="rgba(255,255,255,0.9)"/>
          <rect x="52" y="22" width="18" height="12" rx="3" fill="rgba(255,255,255,0.7)"/>
          <rect x="55" y="32" width="14" height="10" rx="2.5" fill="rgba(255,255,255,0.5)"/>
          <%-- 로봇 몸통 --%>
          <rect x="22" y="36" width="36" height="28" rx="7" fill="rgba(255,255,255,0.92)"/>
          <%-- 눈 --%>
          <rect x="27" y="43" width="9" height="9" rx="2.5" fill="#3b6fd4"/>
          <rect x="44" y="43" width="9" height="9" rx="2.5" fill="#3b6fd4"/>
          <%-- 입 --%>
          <rect x="32" y="56" width="16" height="3.5" rx="1.75" fill="#93c5fd"/>
          <%-- 머리 안테나 --%>
          <rect x="36" y="27" width="8" height="10" rx="2" fill="rgba(255,255,255,0.9)"/>
          <circle cx="40" cy="26" r="3.5" fill="rgba(255,255,255,0.9)"/>
          <%-- 팔 --%>
          <rect x="10" y="40" width="10" height="16" rx="5" fill="rgba(255,255,255,0.7)"/>
          <rect x="60" y="40" width="10" height="16" rx="5" fill="rgba(255,255,255,0.7)"/>
        </svg>
      </div>
    </div>
  </div>

  <%-- ── 본문 (FAQ or 대화) ─────────────────────── --%>
  <div class="cb-body" id="cbBody">

    <%-- FAQ 초기 화면 --%>
    <div id="cbFaqSection">
      <div id="cbFaqList" class="cb-faq-list">
        <%-- 로딩 스켈레톤 --%>
        <div class="cb-faq-skel"></div>
        <div class="cb-faq-skel"></div>
        <div class="cb-faq-skel"></div>
        <div class="cb-faq-skel"></div>
      </div>
      <p class="cb-privacy">
        <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
        개인정보 및 기업 기밀 등 외부 공개가 부적절한 정보 입력은 유의하시기 바랍니다.
      </p>
    </div>

    <%-- 대화 메시지 목록 --%>
    <div id="cbMessages" class="cb-messages" style="display:none"></div>

  </div>

  <%-- ── 퀵메뉴 모달 (슬라이드업) ──────────────── --%>
  <div id="cbQuickMenu" class="cb-quickmenu" style="display:none">
    <div class="cb-qm-head">
      <span>빠른 메뉴</span>
      <button id="cbQmClose">✕</button>
    </div>
    <div id="cbQmGrid" class="cb-qm-grid"></div>
  </div>

  <%-- ── 하단 입력창 ──────────────────────────── --%>
  <div class="cb-footer">
    <div class="cb-input-wrap">
      <textarea id="cbInput" class="cb-input"
                placeholder="메시지 입력..." rows="1"
                maxlength="500"></textarea>
      <button class="cb-send" id="cbSend" aria-label="전송">
        <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor"
             stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
          <line x1="22" y1="2" x2="11" y2="13"/>
          <polygon points="22 2 15 22 11 13 2 9 22 2"/>
        </svg>
      </button>
    </div>
    <button class="cb-qm-btn" id="cbQmToggle">
      <svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
        <rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/>
        <rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/>
      </svg>
      퀵메뉴
    </button>
  </div>

</div>

<%-- ══════════════════════════════════════════════
     CSS
     ══════════════════════════════════════════════ --%>
<style>
/* 팝업 */
.cb-popup {
  position:fixed; right:1.5rem; bottom:5.5rem;
  width:22rem; max-height:90vh;
  background:#fff; border-radius:1rem;
  box-shadow:0 8px 40px rgba(0,0,0,.2);
  display:flex; flex-direction:column;
  z-index:9999; overflow:hidden;
  animation:cbUp .22s ease;
}
@keyframes cbUp { from{opacity:0;transform:translateY(14px)} to{opacity:1;transform:translateY(0)} }
@media(max-width:480px){
  .cb-popup{ right:0;left:0;bottom:0;width:100%;border-radius:1rem 1rem 0 0;max-height:88vh; }
}

/* 헤더 */
.cb-header {
  background:linear-gradient(135deg,#3b6fd4 0%,#2563eb 100%);
  padding:.875rem 1rem 1rem; flex-shrink:0;
}
.cb-header-row1 {
  display:flex; align-items:center; justify-content:space-between;
  margin-bottom:.875rem;
}
.cb-header-btns { display:flex; gap:.5rem; }
.cb-hbtn {
  display:flex; align-items:center; gap:.3rem;
  background:rgba(255,255,255,.2); border:none;
  border-radius:999px; color:#fff;
  font-size:.75rem; padding:.3rem .75rem;
  cursor:pointer; transition:background .15s;
  font-family:inherit;
}
.cb-hbtn:hover { background:rgba(255,255,255,.32); }
.cb-close {
  background:none; border:none; color:rgba(255,255,255,.8);
  font-size:1.125rem; cursor:pointer; padding:.25rem; line-height:1;
}
.cb-close:hover { color:#fff; }

/* 환영 */
.cb-welcome { display:flex; align-items:flex-end; justify-content:space-between; gap:.75rem; }
.cb-welcome-txt { flex:1; }
.cb-greeting { font-size:.8125rem; line-height:1.55; opacity:.92; margin:0 0 .375rem; color:#fff; }
.cb-q-text   { font-size:1.0625rem; font-weight:700; color:#fff; margin:0; }
.cb-robot    {
  flex-shrink:0; width:60px; height:60px;
  background:rgba(255,255,255,.12);
  border-radius:50%;
  display:flex; align-items:center; justify-content:center;
}

/* 본문 */
.cb-body { flex:1; overflow-y:auto; padding:1rem; background:#f8fafc; min-height:0; }

/* FAQ 카드 */
.cb-faq-list { display:flex; flex-direction:column; gap:.5rem; margin-bottom:.875rem; }
.cb-faq-btn {
  width:100%; background:#fff;
  border:1px solid #e2e8f0; border-radius:.625rem;
  padding:.75rem 1.125rem; text-align:center; cursor:pointer;
  transition:border-color .15s, box-shadow .15s;
  font-family:inherit;
}
.cb-faq-btn:hover { border-color:#2563eb; box-shadow:0 2px 8px rgba(37,99,235,.13); }
.cb-faq-title { font-size:.9375rem; font-weight:700; color:#1e293b; margin-bottom:.2rem; }
.cb-faq-desc  { font-size:.8125rem; color:#64748b; line-height:1.4; }
.cb-faq-skel  {
  height:3.5rem; border-radius:.625rem;
  background:linear-gradient(90deg,#f1f5f9 25%,#e2e8f0 50%,#f1f5f9 75%);
  background-size:200%; animation:cbSkel 1.4s infinite;
}
@keyframes cbSkel { 0%{background-position:200% 0} 100%{background-position:-200% 0} }

/* 개인정보 주의 */
.cb-privacy {
  display:flex; align-items:flex-start; gap:.375rem;
  font-size:.75rem; color:#64748b; line-height:1.55; margin:0; padding:.5rem 0 0;
}
.cb-privacy svg { flex-shrink:0; margin-top:.1rem; }

/* 메시지 목록 */
.cb-messages { display:flex; flex-direction:column; gap:.75rem; }

/* 말풍선 */
.cb-msg { display:flex; gap:.5rem; align-items:flex-end; }
.cb-msg.user { flex-direction:row-reverse; }
.cb-bubble {
  max-width:78%; padding:.625rem .875rem;
  border-radius:.875rem;
  font-size:.875rem; line-height:1.7;
  white-space:pre-wrap; word-break:break-word;
}
.cb-msg.user      .cb-bubble { background:#2563eb; color:#fff; border-bottom-right-radius:.25rem; }
.cb-msg.assistant .cb-bubble {
  background:#fff; color:#1e293b;
  border:1px solid #e2e8f0; border-bottom-left-radius:.25rem;
}
.cb-avatar {
  width:1.875rem; height:1.875rem; border-radius:50%;
  background:linear-gradient(135deg,#3b6fd4,#2563eb);
  display:flex; align-items:center; justify-content:center; flex-shrink:0;
}
.cb-avatar svg { width:.875rem; height:.875rem; }

/* 로딩 점 */
.cb-typing { display:flex; gap:.3rem; align-items:center; padding:.5rem .75rem; }
.cb-typing span {
  width:.375rem; height:.375rem; border-radius:50%; background:#94a3b8;
  animation:cbDot 1.2s infinite;
}
.cb-typing span:nth-child(2){animation-delay:.2s}
.cb-typing span:nth-child(3){animation-delay:.4s}
@keyframes cbDot{0%,80%,100%{transform:scale(0)}40%{transform:scale(1)}}

/* [신규] 도서 카드 */
.cb-card-wrap { width:100%;margin-top:.5rem; }
.cb-card-grid { display: none }
.cb-book-card {
  background:#fff;border:1px solid #e2e8f0;border-radius:.625rem;
  overflow:hidden;display:flex;flex-direction:column;
  transition:box-shadow .15s,border-color .15s;font-size:.8125rem;
}
.cb-book-card:hover { border-color:#2563eb;box-shadow:0 2px 10px rgba(37,99,235,.12); }
.cb-card-img { width:100%;aspect-ratio:3/4;object-fit:cover;background:#f1f5f9;display:block; }
.cb-card-img-placeholder {
  width:100%;aspect-ratio:3/4;
  background:linear-gradient(135deg,#e0e7ff,#f1f5f9);
  display:flex;align-items:center;justify-content:center;
  color:#94a3b8;font-size:.625rem;text-align:center;padding:.25rem;
}
.cb-card-body { padding:.5rem .625rem;flex:1;display:flex;flex-direction:column;gap:.2rem; }
.cb-card-title {
  font-size:.8125rem;font-weight:700;color:#1e293b;line-height:1.35;
  overflow:hidden;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;
}
.cb-card-author { font-size:.6875rem;color:#64748b;overflow:hidden;white-space:nowrap;text-overflow:ellipsis; }
.cb-card-status { font-size:.625rem;font-weight:600;padding:.125rem .375rem;border-radius:999px;display:inline-block;margin-top:.125rem;width:fit-content; }
.cb-status-available { background:#dcfce7;color:#166534; }
.cb-status-borrowed  { background:#fef3c7;color:#92400e; }
.cb-status-reserved  { background:#dbeafe;color:#1e40af; }
.cb-status-other     { background:#f1f5f9;color:#64748b; }
.cb-card-meta { font-size:.625rem;color:#64748b;margin-top:.125rem;line-height:1.5; }
.cb-card-meta strong { color:#1e293b; }
.cb-card-actions { padding:.375rem .625rem .5rem;display:flex;gap:.25rem; }
.cb-card-btn {
  flex:1;padding:.3125rem 0;border-radius:.375rem;border:none;
  font-size:.6875rem;font-weight:600;cursor:pointer;font-family:inherit;
  transition:opacity .15s;text-align:center;text-decoration:none;display:block;
}
.cb-card-btn:hover { opacity:.85; }
.cb-btn-loan    { background:#2563eb;color:#fff; }
.cb-btn-reserve { background:#7c3aed;color:#fff; }
.cb-btn-unavail { background:#f1f5f9;color:#94a3b8;cursor:not-allowed; }
.cb-more-link {
  display:block;text-align:center;margin-top:.5rem;font-size:.8125rem;color:#2563eb;
  text-decoration:none;padding:.375rem;border:1px solid #dbeafe;border-radius:.5rem;
  background:#eff6ff;transition:background .15s;
}
.cb-more-link:hover { background:#dbeafe; }

/* 퀵메뉴 */
.cb-quickmenu {
  position:absolute; bottom:3rem; left:0; right:0;
  background:#fff; border-top:1px solid #e2e8f0;
  padding:.875rem 1rem;
  box-shadow:0 -4px 16px rgba(0,0,0,.08);
  z-index:10; animation:cbUp .18s ease;
}
.cb-qm-head {
  display:flex; align-items:center; justify-content:space-between;
  font-size:.875rem; font-weight:700; color:#1e293b; margin-bottom:.75rem;
}
.cb-qm-head button {
  background:none; border:none; color:#94a3b8; font-size:1rem; cursor:pointer;
}
.cb-qm-grid { display:grid; grid-template-columns:repeat(3,1fr); gap:.5rem; }
.cb-qm-item {
  display:flex; flex-direction:column; align-items:center; gap:.375rem;
  background:#f8fafc; border:1px solid #e2e8f0; border-radius:.5rem;
  padding:.625rem .375rem; text-decoration:none;
  font-size:.75rem; color:#334155;
  transition:background .15s, border-color .15s;
}
.cb-qm-item:hover { background:#eff6ff; border-color:#2563eb; color:#2563eb; }
.cb-qm-item svg  { width:1.125rem; height:1.125rem; stroke:#2563eb; }

/* 하단 입력 */
.cb-footer {
  padding:.625rem .875rem .75rem; background:#fff;
  border-top:1px solid #e2e8f0; flex-shrink:0;
}
.cb-input-wrap {
  display:flex; align-items:flex-end; gap:.5rem;
  background:#f1f5f9; border-radius:.625rem;
  padding:.5rem .5rem .5rem .875rem; margin-bottom:.5rem;
}
.cb-input {
  flex:1; background:none; border:none; outline:none;
  font-size:.9rem; color:#1e293b; resize:none;
  max-height:6rem; line-height:1.55; font-family:inherit;
}
.cb-input::placeholder { color:#94a3b8; }
.cb-send {
  flex-shrink:0; width:2.125rem; height:2.125rem;
  background:#2563eb; color:#fff; border:none;
  border-radius:.5rem; display:flex; align-items:center; justify-content:center;
  cursor:pointer; transition:background .15s;
}
.cb-send:hover    { background:#1d4ed8; }
.cb-send:disabled { background:#94a3b8; cursor:not-allowed; }
.cb-qm-btn {
  display:inline-flex; align-items:center; gap:.375rem;
  background:none; border:1px solid #e2e8f0; border-radius:999px;
  font-size:.75rem; color:#475569; padding:.3125rem .875rem;
  cursor:pointer; transition:border-color .15s; font-family:inherit;
}
.cb-qm-btn:hover { border-color:#2563eb; color:#2563eb; }

.cb-feedback {
  display: flex;
  align-items: center;
  gap: .375rem;
  margin-top: .375rem;
  padding-left: .25rem;
}
.cb-fb-btn {
  background: none;
  border: 1px solid #e2e8f0;
  border-radius: 999px;
  font-size: .6875rem;
  color: #94a3b8;
  padding: .1875rem .625rem;
  cursor: pointer;
  transition: all .15s;
  font-family: inherit;
  line-height: 1.5;
}
.cb-fb-btn:hover  { border-color: #64748b; color: #475569; }
.cb-fb-label { font-size: .6875rem; color: #94a3b8; }

.cb-slider-wrap {
  position: relative;
  overflow: hidden;
  width: 100%;
  border-radius: .625rem;
}
.cb-slider-track {
  display: flex;
  transition: transform .3s ease;
  will-change: transform;
}
.cb-slider-item {
  flex: 0 0 100%;
  width: 100%;
}
.cb-slider-btn {
  position: absolute;
  top: 50%;
  transform: translateY(-50%);
  background: rgba(255,255,255,.92);
  border: 1px solid #e2e8f0;
  border-radius: 50%;
  width: 1.75rem;
  height: 1.75rem;
  font-size: 1.25rem;
  line-height: 1;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0 2px 6px rgba(0,0,0,.12);
  transition: opacity .15s, background .15s;
  z-index: 2;
  padding: 0;
}
.cb-slider-btn:hover { background: #fff; }
.cb-slider-prev { left: .375rem; }
.cb-slider-next { right: .375rem; }

/* 점 인디케이터 */
.cb-slider-dots {
  display: flex;
  justify-content: center;
  gap: .3rem;
  margin-top: .375rem;
}
.cb-slider-dot {
  width: .4rem;
  height: .4rem;
  border-radius: 50%;
  background: #cbd5e1;
  cursor: pointer;
  transition: background .2s, transform .2s;
}
.cb-slider-dot.active {
  background: #2563eb;
  transform: scale(1.2);
}
</style>

<%-- ══════════════════════════════════════════════
     JavaScript
     ══════════════════════════════════════════════ --%>
<script>
(function () {
  var CTX  = '${ctx}';
  var BASE = CTX + '/api/chatbot';

  var APPLY_URL    = CTX + '/book/';

  var $popup    = document.getElementById('chatbotPopup');
  var $fab      = document.getElementById('chatbotFab');
  var $body     = document.getElementById('cbBody');
  var $messages = document.getElementById('cbMessages');
  var $faqSec   = document.getElementById('cbFaqSection');
  var $faqList  = document.getElementById('cbFaqList');
  var $input    = document.getElementById('cbInput');
  var $send     = document.getElementById('cbSend');
  var $qmPanel  = document.getElementById('cbQuickMenu');
  var $qmGrid   = document.getElementById('cbQmGrid');

  var isOpen     = false;
  var faqLoaded  = false;
  var qmLoaded   = false;

  /* ── 열기 / 닫기 ─────────────────────────────── */
  function open() {
    $popup.style.display = 'flex';
    if (!isOpen) {
      if (!faqLoaded) loadFaq();

      if ($messages.children.length === 0) {
        loadHistory();
      }
    }
    isOpen = true;
    setTimeout(function(){ $input.focus(); }, 200);
  }
  function close() {
    $popup.style.display = 'none';
    isOpen = false;
    $qmPanel.style.display = 'none';
  }

  $fab.addEventListener('click', function(){ isOpen ? close() : open(); });
  document.getElementById('cbClose').addEventListener('click', close);

  /* ── FAQ 퀵버튼 로드 ─────────────────────────── */
  function loadFaq() {
    fetch(BASE + '/faq')
      .then(function(r){ return r.json(); })
      .then(function(list) {
        faqLoaded = true;
        $faqList.innerHTML = '';

        // DB 없으면 기본값 (이미지 기준 4개)
        var items = (list && list.length) ? list : [
          { question:'이용시간 안내',     description:'운영시간과 휴관일을 알려주세요.', category:'hours' },
          { question:'출입 안내',         description:'도서관 방문 시 필요한 출입 절차는 무엇인가요?', category:'access' },
          { question:'도서 추천',         description:'도서 추천 기능 사용법에 대하여 알려주세요.', _recommend:true },
          { question:'처음 방문하셨나요?',description:'클릭하시면 메뉴를 보실 수 있어요!', _quickmenu:true },
        ];

        items.slice(0, 4).forEach(function(faq, idx) {
          var btn = document.createElement('button');
          btn.className = 'cb-faq-btn';
          var desc = faq.description || faq.question;
          btn.innerHTML =
            '<div class="cb-faq-title">' + esc(faq.question) + '</div>' +
            '<div class="cb-faq-desc">'  + esc(desc)         + '</div>';

          btn.addEventListener('click', function() {
            // "처음 방문하셨나요?" → 퀵메뉴 모달 열기
            if (faq._quickmenu) {
              openQm();
              return;
            }
            if (faq._recommend) {
              toChat();
              appendMsg('user', '도서를 추천해 주세요.');
              var $typing = appendTyping();
              fetch(BASE + '/recommend')
                      .then(function(r) { return r.json(); })
                      .then(function(books) {
                        $typing.remove();
                        if (!books || !books.length) {
                          appendMsg('assistant', '현재 추천 도서 정보가 없습니다.');
                          return;
                        }
                        var text = '사서 추천 도서 목록입니다.';
                        appendMsg('assistant', text, {
                          cards:    books,
                          cardType: 'book'
                        });
                        scrollBot();
                      })
                      .catch(function() {
                        $typing.remove();
                        appendMsg('assistant', '추천 도서를 불러오는 중 오류가 발생했습니다.');
                      });
              return;
            }
            if (faq.category) {
              toChat();
              appendMsg('user', faq.question);
              var $typing = appendTyping();
              fetch(BASE + '/faq?category=' + encodeURIComponent(faq.category))
                      .then(function(r) { return r.json(); })
                      .then(function(d) {
                        $typing.remove();
                        appendMsg('assistant', d.answer || '해당 FAQ를 찾을 수 없습니다.');
                        scrollBot();
                      })
                      .catch(function() {
                        $typing.remove();
                        appendMsg('assistant', '오류가 발생했습니다.');
                      });
              return;
            }
            // FAQ 답변 있으면 바로 표시, 없으면 GPT 전송
            if (faq.answer) {
              toChat();
              appendMsg('user',      faq.question, null);
              appendMsg('assistant', faq.answer, null);
            } else {
              sendMsg(faq.question);
            }
          });
          $faqList.appendChild(btn);
        });
      })
      .catch(function() {
        faqLoaded = true;
        $faqList.innerHTML =
          '<p style="color:#94a3b8;font-size:.875rem;text-align:center;padding:1rem">FAQ를 불러올 수 없습니다.</p>';
      });
  }

  /* ── 대화 이력 로드 ──────────────────────────── */
  function loadHistory() {
    fetch(BASE + '/history')
      .then(function(r){ return r.json(); })
      .then(function(list) {
        if (!list || !list.length) return;
        toChat();
        $messages.innerHTML = '';
        list.forEach(function(m) {
          if (m.role !== 'system') {
            var textContent = m.content;
            var cardData = null;

            // 만약 content가 '{' 로 시작한다면 JSON 형식으로 저장된 것이라고 간주
            if (m.content && m.content.startsWith('{')) {
              try {
                var parsed = JSON.parse(m.content);
                textContent = parsed.text; // 진짜 텍스트 분리
                cardData = { cards: parsed.cards, cardType: 'book' }; // 카드 데이터 분리
              } catch (e) {
                // 일반 텍스트인 경우 에러 무시
              }
            }

            appendMsg(m.role, textContent, cardData);
          }
        });
        scrollBot();
      });
  }

  var lastUserMessage = '';
  /* ── 메시지 전송 ─────────────────────────────── */
  function sendMsg(text) {
    text = (text || $input.value).trim();
    if (!text) return;

    lastUserMessage = text;

    toChat();
    appendMsg('user', text, null);
    $input.value = '';
    resize();
    $send.disabled = true;

    var $typing = appendTyping();

    fetch(BASE + '/send', {
      method:'POST',
      headers:{'Content-Type':'application/json'},
      body:JSON.stringify({ message: text })
    })
    .then(function(r){ return r.json(); })
    .then(function(d) {
      $typing.remove();
      if (d.error) {
        appendMsg('assistant', d.error, null);
      } else {
        /* cards 있으면 카드 포함, 없으면 텍스트만 */
        appendMsg('assistant', d.answer || '', d.cards ? d : null);
      }
      scrollBot();
    })
    .catch(function() {
      $typing.remove();
      appendMsg('assistant', '네트워크 오류가 발생했습니다. 잠시 후 다시 시도해 주세요. 🙏');
    })
    .finally(function() {
      $send.disabled = false;
      $input.focus();
    });
  }

  $send.addEventListener('click', function(){ sendMsg(); });
  $input.addEventListener('keydown', function(e) {
    if (e.key === 'Enter' && !e.shiftKey) { e.preventDefault(); sendMsg(); }
  });
  $input.addEventListener('input', resize);

  /* ── 새 대화 ─────────────────────────────────── */
  document.getElementById('cbNewChat').addEventListener('click', function() {
    if (!confirm('대화를 초기화하시겠습니까?')) return;
    fetch(BASE + '/clear', { method:'POST' })
      .then(function() { $messages.innerHTML = ''; toFaq(); });
  });

  /* ── 도움말 ──────────────────────────────────── */
  document.getElementById('cbHelp').addEventListener('click', function() {
    toChat();
    appendMsg('assistant',
            '💡 AI 사서 나비 사용 안내\n\n' +
            '• 아래 입력창에 질문을 입력해 전송하세요.\n' +
            '• 퀵버튼을 클릭하면 자주 묻는 질문의 답을 바로 받을 수 있어요.\n' +
            '• [퀵메뉴] → 도서관 주요 서비스로 바로 이동할 수 있어요.\n' +
            '• [새 대화] → 이전 대화 내용을 초기화합니다.\n' +
            '• "내 대출 현황", "내 예약 현황" 을 입력하면 대출·예약 도서를 카드로 확인할 수 있어요.\n\n' +
            '⚠️ 개인정보나 기업 기밀 정보는 입력하지 마세요.',
            null);
    scrollBot();
  });

  /* ── 퀵메뉴 모달 ─────────────────────────────── */
  document.getElementById('cbQmToggle').addEventListener('click', openQm);
  document.getElementById('cbQmClose').addEventListener('click', function() {
    $qmPanel.style.display = 'none';
  });

  function openQm() {
    var visible = $qmPanel.style.display !== 'none';
    $qmPanel.style.display = visible ? 'none' : 'block';
    if (!visible && !qmLoaded) loadQm();
  }

  function loadQm() {
    fetch(BASE + '/quickmenu')
      .then(function(r){ return r.json(); })
      .then(function(list) {
        qmLoaded = true;
        $qmGrid.innerHTML = '';
        list.forEach(function(item) {
          var a = document.createElement('a');
          a.href      = CTX + item.linkUrl;
          a.className = 'cb-qm-item';
          a.innerHTML = qmIcon(item.icon) +
                        '<span>' + esc(item.label) + '</span>';
          $qmGrid.appendChild(a);
        });
      });
  }

  function bookStatusInfo(status) {
    switch (status) {
      case 'available': return { label:'대출 가능', cls:'cb-status-available' };
      case 'borrowed':  return { label:'대출 중',   cls:'cb-status-borrowed'  };
      case 'reserved':  return { label:'예약 중',   cls:'cb-status-reserved'  };
      case 'lost':      return { label:'분실',      cls:'cb-status-other'     };
      case 'damaged':   return { label:'파손',      cls:'cb-status-other'     };
      default:          return { label: status||'-', cls:'cb-status-other'    };
    }
  }

  /* 도서 카드 (book) */
  function createBookCard(b) {
    var bookId = b.bookId || b.book_id || '';
    var title  = b.title  || '제목 없음';
    var author = b.author || '';
    var image  = b.image  || '';
    var status = b.bookStatus || b.status || '';
    var avail  = parseInt(b.availableCopies || b.available_copies || 0, 10);
    var total  = parseInt(b.totalCopies     || b.total_copies     || 0, 10);

    var si = bookStatusInfo(status);
    var statusLabel = si.label + (status === 'available' ? ' (' + avail + '/' + total + ')' : '');

    var card = document.createElement('div');
    card.className = 'cb-book-card';

    var imgHtml = image
            ? '<img class="cb-card-img" src="' + esc(image) + '" alt="' + esc(title) + '" onerror="this.style.display=\'none\';this.nextSibling.style.display=\'flex\'">' +
            '<div class="cb-card-img-placeholder" style="display:none">📚</div>'
            : '<div class="cb-card-img-placeholder">📚<br>' + esc(title.substring(0,10)) + '</div>';

    var btnHtml;
    if (status === 'available' && avail > 0) {
      // href 대신 자바스크립트 함수 호출로 변경
      btnHtml = '<a class="cb-card-btn cb-btn-loan" href="javascript:void(0)"' +
              ' onclick="cbRequestAction(\'' + APPLY_URL + bookId + '/borrow\', \'대출\')">대출 신청</a>';
    } else if (status === 'borrowed' || (status === 'available' && avail === 0)) {
      btnHtml = '<a class="cb-card-btn cb-btn-reserve" href="javascript:void(0)"' +
              ' onclick="cbRequestAction(\'' + APPLY_URL + bookId + '/reserve\', \'예약\')">예약 신청</a>';
    } else {
      btnHtml = '<span class="cb-card-btn cb-btn-unavail">이용 불가</span>';
    }

    card.innerHTML =
            imgHtml +
            '<div class="cb-card-body">' +
            '<div class="cb-card-title">' + esc(title) + '</div>' +
            '<div class="cb-card-author">' + esc(author) + '</div>' +
            '<span class="cb-card-status ' + si.cls + '">' + esc(statusLabel) + '</span>' +
            '</div>' +
            '<div class="cb-card-actions">' + btnHtml + '</div>';

    return card;
  }

  /* 대출 현황 카드 (loan) */
  function createLoanCard(b) {
    var bookId  = b.bookId  || b.book_id || '';
    var title   = b.title   || '제목 없음';
    var author  = b.author  || '';
    var image   = b.image   || '';
    var dueDate = b.dueDate || b.due_date || '';
    var overdue = parseInt(b.overdueDays || b.overdue_days || 0, 10);
    var extended = b.extended || 0;

    var isOverdue  = overdue > 0;
    var metaLabel  = isOverdue
            ? '<strong style="color:#dc2626">연체 ' + overdue + '일</strong>'
            : '반납 예정: <strong>' + esc(dueDate) + '</strong>';

    var card = document.createElement('div');
    card.className = 'cb-book-card';

    var imgHtml = image
            ? '<img class="cb-card-img" src="' + esc(image) + '" alt="' + esc(title) + '" onerror="this.style.display=\'none\';this.nextSibling.style.display=\'flex\'">' +
            '<div class="cb-card-img-placeholder" style="display:none">📚</div>'
            : '<div class="cb-card-img-placeholder">📚<br>' + esc(title.substring(0,10)) + '</div>';

    card.innerHTML =
            imgHtml +
            '<div class="cb-card-body">' +
            '<div class="cb-card-title">' + esc(title) + '</div>' +
            '<div class="cb-card-author">' + esc(author) + '</div>' +
            '<div class="cb-card-meta">' + metaLabel + (extended ? ' · 연장 완료' : '') + '</div>' +
            '</div>' +
            '<div class="cb-card-actions">' +
            '<a class="cb-card-btn" style="background:#f1f5f9;color:#334155;text-decoration:none"' +
            ' href="' + CTX + '/book/' + bookId + '/view' + '">도서 상세</a>' +
            '</div>';

    return card;
  }

  /* 예약 현황 카드 (reservation) */
  function createReserveCard(b) {
    var bookId        = b.bookId  || b.book_id || '';
    var title         = b.title   || '제목 없음';
    var author        = b.author  || '';
    var image         = b.image   || '';
    var reserveStatus = b.reserveStatus || b.reserve_status || '';
    var expiredAt     = b.expiredAt || b.expired_at || '';

    var isReady    = reserveStatus === 'ready';
    var statusLabel = isReady ? '대출 가능 — 신청하세요!' : '대기 중';
    var statusCls   = isReady ? 'cb-status-available' : 'cb-status-reserved';

    var card = document.createElement('div');
    card.className = 'cb-book-card';

    var imgHtml = image
            ? '<img class="cb-card-img" src="' + esc(image) + '" alt="' + esc(title) + '" onerror="this.style.display=\'none\';this.nextSibling.style.display=\'flex\'">' +
            '<div class="cb-card-img-placeholder" style="display:none">📚</div>'
            : '<div class="cb-card-img-placeholder">📚<br>' + esc(title.substring(0,10)) + '</div>';

    var btnHtml = isReady
            ? '<a class="cb-card-btn cb-btn-loan" href="javascript:void(0)"' +
                    ' onclick="cbRequestAction(\'' + APPLY_URL + bookId + '/borrow\', \'대출\')">대출 신청</a>'
            : '<a class="cb-card-btn" style="background:#f1f5f9;color:#334155;text-decoration:none"' +
            ' href="' + CTX + '/book/' + bookId + '/view' + '">도서 상세</a>';

    var expHtml = expiredAt
            ? '<div class="cb-card-meta">만료: <strong>' + esc(expiredAt) + '</strong></div>' : '';

    card.innerHTML =
            imgHtml +
            '<div class="cb-card-body">' +
            '<div class="cb-card-title">' + esc(title) + '</div>' +
            '<div class="cb-card-author">' + esc(author) + '</div>' +
            '<span class="cb-card-status ' + statusCls + '">' + esc(statusLabel) + '</span>' +
            expHtml +
            '</div>' +
            '<div class="cb-card-actions">' + btnHtml + '</div>';

    return card;
  }

  /* 카드 그리드 + 더보기 링크 생성 */
  function buildCardSection(data) {
    var cards    = data.cards    || [];
    var cardType = data.cardType || 'book';
    var moreLink = data.moreLink || null;
    if (!cards.length) return null;

    var wrap = document.createElement('div');
    wrap.className = 'cb-card-wrap';

    // 슬라이더 구조
    var sliderWrap = document.createElement('div');
    sliderWrap.className = 'cb-slider-wrap';

    var track = document.createElement('div');
    track.className = 'cb-slider-track';

    var cardEls = [];
    cards.slice(0, 4).forEach(function(b) {
      var el;
      if (cardType === 'loan') el = createLoanCard(b);
      else if (cardType === 'reservation') el = createReserveCard(b);
      else el = createBookCard(b);
      el.classList.add('cb-slider-item');
      track.appendChild(el);
      cardEls.push(el);
    });

    var total = Math.min(cards.length, 4);

    sliderWrap.appendChild(track);

    if (total > 1) {
      var btnPrev = document.createElement('button');
      btnPrev.className = 'cb-slider-btn cb-slider-prev';
      btnPrev.innerHTML = '&#8249;';

      var btnNext = document.createElement('button');
      btnNext.className = 'cb-slider-btn cb-slider-next';
      btnNext.innerHTML = '&#8250;';

      var current = 0;

      function goTo(idx) {
        if (idx < 0 || idx >= total) return;
        current = idx;
        track.style.transform = 'translateX(-' + (current * 100) + '%)';
        btnPrev.style.opacity = current === 0 ? '0.3' : '1';
        btnNext.style.opacity = current === total - 1 ? '0.3' : '1';
      }

      btnPrev.addEventListener('click', function() { goTo(current - 1); });
      btnNext.addEventListener('click', function() { goTo(current + 1); });

      goTo(0); // 초기 상태

      sliderWrap.appendChild(btnPrev);
      sliderWrap.appendChild(btnNext);

      // 점 인디케이터
      var dots = document.createElement('div');
      dots.className = 'cb-slider-dots';
      for (var i = 0; i < total; i++) {
        (function(i) {
          var dot = document.createElement('span');
          dot.className = 'cb-slider-dot' + (i === 0 ? ' active' : '');
          dot.addEventListener('click', function() {
            goTo(i);
            dots.querySelectorAll('.cb-slider-dot')
                    .forEach(function(d, di) {
                      d.classList.toggle('active', di === i);
                    });
          });
          dots.appendChild(dot);
        })(i);
      }

      // goTo 오버라이드해서 dot도 업데이트
      var _goTo = goTo;
      goTo = function(idx) {
        _goTo(idx);
        dots.querySelectorAll('.cb-slider-dot')
                .forEach(function(d, di) {
                  d.classList.toggle('active', di === idx);
                });
      };
      btnPrev.onclick = function() { goTo(current - 1); };
      btnNext.onclick = function() { goTo(current + 1); };

      wrap.appendChild(sliderWrap);
      wrap.appendChild(dots);
    } else {
      wrap.appendChild(sliderWrap);
    }

    if (moreLink) {
      var more = document.createElement('a');
      more.href = moreLink;
      more.className = 'cb-more-link';
      more.textContent = cardType === 'loan' ? '전체 대출 목록 보기 →'
              : cardType === 'reservation' ? '전체 예약 목록 보기 →'
                      : '더 많은 도서 보기 →';
      wrap.appendChild(more);
    }

    return wrap;
  }

  /* ── 헬퍼 ───────────────────────────────────── */
  function appendMsg(role, content, data) {
    var $m = document.createElement('div');
    $m.className = 'cb-msg ' + role;

    if (role === 'assistant') {
      var bubbleHtml = content
              ? '<div class="cb-bubble">' + esc(content) + '</div>' : '';

      $m.innerHTML =
              '<div class="cb-avatar">' +
              '<svg viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2">' +
              '<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/></svg>' +
              '</div>' +
              '<div style="display:flex;flex-direction:column;align-items:flex-start">' +
              (content ? '<div class="cb-bubble">' + esc(content) + '</div>' : '') +
              '<div class="cb-card-slot"></div>' +
              '<div class="cb-feedback">' +
              '<span class="cb-fb-label">도움이 됐나요?</span>' +
              '<button class="cb-fb-btn" data-type="good">👍</button>' +
              '<button class="cb-fb-btn" data-type="bad">👎</button>' +
              '</div>' +
              '</div>';

      if (data && data.cards && data.cards.length) {
        var slot = $m.querySelector('.cb-card-slot');
        var section = buildCardSection(data);
        if (section) slot.appendChild(section);
      }

      var capturedQ = lastUserMessage;
      $m.querySelector('[data-type="bad"]').addEventListener('click', function() {
        sendFeedback(capturedQ, content, $m);
      });
      $m.querySelector('[data-type="good"]').addEventListener('click', function() {
        markFeedbackDone($m, false);
      });

    } else {
      $m.innerHTML = '<div class="cb-bubble">' + esc(content) + '</div>';
    }

    $messages.appendChild($m);
    scrollBot();
    return $m;
  }

  window.cbConfirmLoan    = function() { return confirm('이 도서를 대출 신청하시겠습니까?'); };
  window.cbConfirmReserve = function() { return confirm('이 도서를 예약 신청하시겠습니까?'); };

  function sendFeedback(question, answer, $msgEl) {
    fetch(BASE + '/feedback', {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ question: question, answer: answer })
    })
    .then(function () { markFeedbackDone($msgEl, true); })
    .catch(function () { markFeedbackDone($msgEl, true); });
  }

  function markFeedbackDone($msgEl, isBad) {
    var $fb = $msgEl.querySelector('.cb-feedback');
    if (!$fb) return;
    $fb.innerHTML = isBad
            ? '<span class="cb-fb-label" style="color:#2563eb">피드백 감사해요!</span>'
            : '<span class="cb-fb-label">감사해요</span>';
  }

  function appendTyping() {
    var $m = document.createElement('div');
    $m.className = 'cb-msg assistant';
    $m.innerHTML =
      '<div class="cb-avatar"><svg viewBox="0 0 24 24" fill="none" stroke="white" stroke-width="2">' +
      '<path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"/></svg></div>' +
      '<div class="cb-bubble"><div class="cb-typing"><span></span><span></span><span></span></div></div>';
    $messages.appendChild($m);
    scrollBot();
    return $m;
  }

  function toChat() {
    $faqSec.style.display  = 'none';
    $messages.style.display = 'flex';
  }
  function toFaq() {
    $faqSec.style.display  = 'block';
    $messages.style.display = 'none';
  }
  function scrollBot() { $body.scrollTop = $body.scrollHeight; }
  function resize() {
    $input.style.height = 'auto';
    $input.style.height = Math.min($input.scrollHeight, 96) + 'px';
  }
  function esc(s) {
    if (!s) return '';
    return s.replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;')
            .replace(/"/g,'&quot;').replace(/\n/g,'<br>');
  }

  function qmIcon(name) {
    var m = {
      'search':   '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg>',
      'book-plus':'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/><line x1="12" y1="10" x2="12" y2="16"/><line x1="9" y1="13" x2="15" y2="13"/></svg>',
      'book-open':'<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/><path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/></svg>',
      'calendar': '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>',
      'bell':     '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/><path d="M13.73 21a2 2 0 0 1-3.46 0"/></svg>',
      'clock':    '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></svg>',
    };
    return m[name] || m['book-open'];
  }

  // 전역에서 접근할 수 있도록 window에 할당 (기존 cbConfirmLoan 대신 사용)
  window.cbRequestAction = function(url, actionName) {
    if (!confirm('이 도서를 ' + actionName + ' 신청하시겠습니까?')) {
      return false;
    }

    // Fetch API를 이용해 POST 방식으로 서버에 요청
    fetch(url, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json'
      }
      // 필요하다면 body에 데이터를 추가할 수 있습니다.
      // body: JSON.stringify({ userId: '...' })
    })
            .then(function(response) {
              if (response.ok) {
                alert(actionName + ' 신청이 성공적으로 완료되었습니다.');
                // 성공 후 챗봇 화면에 메시지를 추가하거나 대출 현황을 갱신하는 로직 추가 가능
              } else {
                alert(actionName + ' 처리 중 오류가 발생했습니다. (상태 코드: ' + response.status + ')');
              }
            })
            .catch(function(error) {
              console.error('Error:', error);
              alert('네트워크 오류가 발생했습니다.');
            });
  };

})();
</script>