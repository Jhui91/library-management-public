/* =====================================================
   common.js — 공통 JS
   의존: jQuery 3.x (footer.jsp 에서 로드)
   ===================================================== */
'use strict';

/* ═══════════════════════════════════════════════════
   모바일 드로어 메뉴
   ═══════════════════════════════════════════════════ */
const MobileMenu = {
  init() {
    const $overlay = $('#mobileOverlay');
    const $drawer  = $('#mobileDrawer');
    const open  = () => { $overlay.addClass('open'); $drawer.addClass('open'); $('body').css('overflow','hidden'); };
    const close = () => { $overlay.removeClass('open'); $drawer.removeClass('open'); $('body').css('overflow',''); };

    $('#mobileMenuBtn').on('click', open);
    $overlay.on('click', close);
    $('#drawerClose').on('click', close);
    // ESC 키
    $(document).on('keydown', e => { if (e.key === 'Escape') close(); });
    // 드로어 내 링크 클릭 시 닫기
    $drawer.on('click', 'a', close);
  }
};

/* ═══════════════════════════════════════════════════
   토스트 알림
   ═══════════════════════════════════════════════════ */
const Toast = {
  _container: null,
  _getContainer() {
    if (!this._container) {
      this._container = document.getElementById('toast-container');
      if (!this._container) {
        this._container = document.createElement('div');
        this._container.id = 'toast-container';
        document.body.appendChild(this._container);
      }
    }
    return this._container;
  },
  show(msg, type = 'info', duration = 3000) {
    const c = this._getContainer();
    const el = document.createElement('div');
    el.className = `toast toast-${type}`;
    el.textContent = msg;
    c.appendChild(el);
    setTimeout(() => {
      el.style.opacity = '0';
      el.style.transform = 'translateY(.5rem)';
      el.style.transition = 'all .25s ease';
      setTimeout(() => el.remove(), 250);
    }, duration);
  },
  success(msg) { this.show(msg, 'success'); },
  error(msg)   { this.show(msg, 'error',   4000); },
  info(msg)    { this.show(msg, 'info'); }
};

/* ═══════════════════════════════════════════════════
   탭 전환 (data-tab 방식)
   ─────────────────────────────────────────────────
   사용법:
     <button class="tab-btn active" data-tab="a">탭A</button>
     <div class="tab-panel active" id="tab-a">...</div>
   ═══════════════════════════════════════════════════ */
const Tabs = {
  init(scope = document) {
    $(scope).on('click', '.tab-btn, .tab-box-btn', function () {
      const $btn   = $(this);
      const tabId  = $btn.data('tab');
      const $group = $btn.closest('.tabs-list, .tabs-box');
      const $wrap  = $btn.closest('[data-tabs]') || $btn.parent().parent();

      $group.find('.tab-btn, .tab-box-btn').removeClass('active');
      $btn.addClass('active');

      // 패널 전환 — data-tabs 래퍼 또는 공통 부모에서 찾음
      const $panels = $wrap.find('.tab-panel');
      if ($panels.length) {
        $panels.removeClass('active');
        $wrap.find('#tab-' + tabId).addClass('active');
      } else {
        // 전역 id 방식
        $('.tab-panel').removeClass('active');
        $('#tab-' + tabId).addClass('active');
      }
    });
  }
};

/* ═══════════════════════════════════════════════════
   모달
   ═══════════════════════════════════════════════════ */
const Modal = {
  open(id) {
    const $m = typeof id === 'string' ? $('#' + id) : $(id);
    $m.css('display', 'flex');
    $('body').css('overflow', 'hidden');
    $m.find('[autofocus]').focus();
  },
  close(id) {
    const $m = typeof id === 'string' ? $('#' + id) : $(id);
    $m.hide();
    $('body').css('overflow', '');
  },
  init() {
    // [data-modal-open="id"]
    $(document).on('click', '[data-modal-open]', function () {
      Modal.open($(this).data('modal-open'));
    });
    // [data-modal-close] 또는 backdrop 클릭
    $(document).on('click', '[data-modal-close]', function () {
      Modal.close($(this).closest('.modal-backdrop').attr('id'));
    });
    $(document).on('click', '.modal-backdrop', function (e) {
      if ($(e.target).hasClass('modal-backdrop')) Modal.close($(this).attr('id'));
    });
    $(document).on('keydown', function (e) {
      if (e.key === 'Escape') {
        $('.modal-backdrop:visible').each(function () { Modal.close($(this).attr('id')); });
      }
    });
  }
};

/* ═══════════════════════════════════════════════════
   아코디언 (data-accordion)
   ═══════════════════════════════════════════════════ */
const Accordion = {
  init() {
    $(document).on('click', '.accordion-trigger', function () {
      const $item    = $(this).closest('.accordion-item');
      const $content = $item.find('.accordion-content');
      const isOpen   = $item.hasClass('open');

      // 같은 그룹 내 모두 닫기 (선택)
      const $group = $item.closest('.accordion');
      if ($group.data('single')) {
        $group.find('.accordion-item.open').each(function () {
          $(this).removeClass('open').find('.accordion-content').slideUp(200);
        });
      }

      if (isOpen) {
        $item.removeClass('open');
        $content.slideUp(200);
      } else {
        $item.addClass('open');
        $content.slideDown(200);
      }
    });
  }
};

/* ═══════════════════════════════════════════════════
   페이지 로드 진행 표시
   ═══════════════════════════════════════════════════ */
const PageProgress = {
  init() {
    let $bar = null;
    $(document).on('click', 'a[href]:not([target]):not([data-no-progress])', function () {
      const href = $(this).attr('href');
      if (!href || href.startsWith('#') || href.startsWith('javascript')) return;
      if (!$bar) {
        $bar = $('<div id="page-progress" style="position:fixed;top:0;left:0;height:3px;background:var(--primary);z-index:9999;width:0;transition:width .4s ease">').appendTo('body');
      }
      $bar.css('width', '70%');
      setTimeout(() => { if ($bar) $bar.css('width', '100%'); }, 200);
    });
  }
};

/* ═══════════════════════════════════════════════════
   Ajax CSRF 설정
   ═══════════════════════════════════════════════════ */
function setupAjaxCsrf() {
  const token = $('meta[name="_csrf"]').attr('content');
  const header = $('meta[name="_csrf_header"]').attr('content');
  if (token && header) {
    $.ajaxSetup({
      beforeSend(xhr) { xhr.setRequestHeader(header, token); }
    });
  }
}

/* ═══════════════════════════════════════════════════
   이미지 지연 로딩 (Intersection Observer)
   ═══════════════════════════════════════════════════ */
function lazyLoadImages() {
  if (!('IntersectionObserver' in window)) {
    $('img[data-src]').each(function () {
      $(this).attr('src', $(this).data('src'));
    });
    return;
  }
  const obs = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
      if (entry.isIntersecting) {
        const img = entry.target;
        img.src = img.dataset.src;
        img.removeAttribute('data-src');
        obs.unobserve(img);
      }
    });
  }, { rootMargin: '200px' });
  $('img[data-src]').each(function () { obs.observe(this); });
}

/* ═══════════════════════════════════════════════════
   숫자 포맷
   ═══════════════════════════════════════════════════ */
function fmt(n) {
  return Number(n).toLocaleString('ko-KR');
}

/* ═══════════════════════════════════════════════════
   날짜 포맷 (yyyy-MM-dd → yyyy.MM.dd)
   ═══════════════════════════════════════════════════ */
function fmtDate(s) {
  if (!s) return '';
  return String(s).replace(/-/g, '.');
}

/* ═══════════════════════════════════════════════════
   D-Day 계산
   ═══════════════════════════════════════════════════ */
function dday(dateStr) {
  const diff = Math.ceil((new Date(dateStr) - new Date()) / 86400000);
  if (diff === 0) return 'D-Day';
  if (diff > 0)   return 'D-' + diff;
  return 'D+' + Math.abs(diff);
}

/* ═══════════════════════════════════════════════════
   DOM Ready
   ═══════════════════════════════════════════════════ */
$(function () {
  MobileMenu.init();
  Tabs.init();
  Modal.init();
  Accordion.init();
  PageProgress.init();
  setupAjaxCsrf();
  lazyLoadImages();

  // 챗봇 FAB
  $('#chatbotFab').on('click', function () {
    // TODO: 챗봇 연동
    Toast.info('AI 사서 기능은 준비 중입니다.');
  });

  // 로그아웃
  // $('#logoutBtn').on('click', function (e) {
  //   e.preventDefault();
  //   console.log(`/user/logout`);
  //   if (confirm('로그아웃 하시겠습니까?')) {
  //     $('<form>')
  //         .attr('method', 'POST')
  //         .attr('action', '/${ctx}/user/logout')
  //         .appendTo('body')
  //         .submit();
  //   }
  // });
  $('#logoutBtn').on('click', function (e) {
    e.preventDefault();
    if (confirm('로그아웃 하시겠습니까?')) {
      location.href = CTX + '/user/logout';
    }
  });
});

/* 전역 노출 */
window.Toast   = Toast;
window.Modal   = Modal;
window.fmt     = fmt;
window.fmtDate = fmtDate;
window.dday    = dday;
