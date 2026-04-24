<%-- /WEB-INF/views/book/detail.jsp — 도서 상세 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<c:set var="pageTitle" value="${book.title}" scope="request"/>
<c:set var="pageCss"   value="book.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx"  value="${pageContext.request.contextPath}"/>
<c:set var="user" value="${sessionScope.uvo}"/>

<%-- 뒤로가기 --%>
<div style="margin-bottom:1.25rem">
  <a href="javascript:history.back()" class="btn btn-ghost btn-sm" style="padding-left:0">
    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="19" y1="12" x2="5" y2="12"/><polyline points="12 19 5 12 12 5"/></svg>
    목록으로
  </a>
</div>

<%-- ── 도서 상세 메인 영역 ── --%>
<div class="book-detail-wrap">

  <%-- 표지 + 액션 버튼 컬럼 --%>
  <div class="book-detail-cover-col">
    <%-- 표지 — 이미지 없어도 aspect-ratio 3:4 공간 유지 --%>
    <div class="book-detail-cover">
      <c:choose>
        <c:when test="${not empty book.image}">
          <img src="${fn:escapeXml(book.image)}" alt="${fn:escapeXml(book.title)}">
        </c:when>
        <c:otherwise>
          <div class="img-ph img-ph-cover img-ph-xl" aria-hidden="true">
            <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
            <span>표지 없음</span>
          </div>
        </c:otherwise>
      </c:choose>
    </div>

    <%-- 액션 버튼 --%>
    <div class="book-action-btns">
      <c:choose>
        <c:when test="${empty user}">
          <a href="${ctx}/user/login" class="btn btn-primary btn-full">로그인 후 대출 신청</a>
        </c:when>
        <%-- 내가 대출 중 / 연체 중 --%>
        <c:when test="${myLoanStatus eq 'active' or myLoanStatus eq 'overdue'}">
          <button class="btn btn-secondary btn-full" disabled>대출 중</button>
        </c:when>
        <%-- 내가 대출 신청 중 (pending) --%>
        <c:when test="${myLoanStatus eq 'pending'}">
          <button class="btn btn-secondary btn-full" disabled>승인 대기 중</button>
        </c:when>
        <%-- 내가 예약 중 (waiting) --%>
        <c:when test="${myReservationStatus eq 'waiting'}">
          <button class="btn btn-secondary btn-full" disabled>예약 중</button>
        </c:when>
        <%-- 내 예약이 ready 상태 (mypage에서 대출 신청 유도) --%>
        <c:when test="${myReservationStatus eq 'ready'}">
          <button class="btn btn-secondary btn-full" disabled>예약 도서 대출 가능 (마이페이지에서 신청)</button>
        </c:when>
        <%-- 도서 대출 가능 --%>
        <c:when test="${book.status eq 'available'}">
          <button class="btn btn-primary btn-full" id="borrowBtn">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
            대출 신청
          </button>
        </c:when>
        <%-- 대출 신청 후 승인 대기 중 (다른 사람에게는 대출 중으로 표시) --%>
        <c:when test="${book.status eq 'borrowed' and hasPendingLoan}">
          <button class="btn btn-secondary btn-full" disabled>대출 중</button>
        </c:when>
        <%-- 도서 대출 중 / 예약 중 → 예약 신청 (3명 미만) --%>
        <c:when test="${(book.status eq 'borrowed' or book.status eq 'reserved') and waitingCount lt 3}">
          <button class="btn btn-secondary btn-full" id="reserveBtn">
            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><rect x="3" y="4" width="18" height="18" rx="2" ry="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></svg>
            예약 신청 (대기 ${waitingCount}명)
          </button>
        </c:when>
        <%-- 예약 마감 (3명) --%>
        <c:when test="${(book.status eq 'borrowed' or book.status eq 'reserved') and waitingCount ge 3}">
          <button class="btn btn-secondary btn-full" disabled>예약 마감 (대기 ${waitingCount}명)</button>
        </c:when>
        <c:otherwise>
          <button class="btn btn-secondary btn-full" disabled>이용 불가</button>
        </c:otherwise>
      </c:choose>
      <button class="btn btn-outline btn-full" id="wishBtn"
              data-book-id="${book.bookId}"
              data-in-wish="${not empty isInWishlist && isInWishlist}">
        <svg id="wishHeartSvg" width="16" height="16" viewBox="0 0 24 24" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
             fill="${not empty isInWishlist && isInWishlist ? '#e11d48' : 'none'}"
             stroke="${not empty isInWishlist && isInWishlist ? '#e11d48' : 'currentColor'}">
          <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"/>
        </svg>
        <span id="wishLabel">${not empty isInWishlist && isInWishlist ? '관심도서 취소' : '관심도서 담기'}</span>
      </button>
      <c:if test="${not empty book.link}">
        <a href="${fn:escapeXml(book.link)}" target="_blank" rel="noopener noreferrer" class="btn btn-ghost btn-full">
          <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M18 13v6a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V8a2 2 0 0 1 2-2h6"/><polyline points="15 3 21 3 21 9"/><line x1="10" y1="14" x2="21" y2="3"/></svg>
          바로가기
        </a>
      </c:if>
    </div>
  </div>

  <%-- 도서 정보 --%>
  <div class="book-detail-info">
    <h1 class="book-detail-title">${fn:escapeXml(book.title)}</h1>
   <p class="book-detail-author">
  ${fn:escapeXml(book.author)}
</p>
    <div class="book-detail-badges">
      <c:choose>
        <c:when test="${book.status eq 'available'}"><span class="badge badge-available">대출 가능</span></c:when>
        <c:when test="${book.status eq 'borrowed'}"> <span class="badge badge-borrowed" >대출 중</span></c:when>
        <c:when test="${book.status eq 'reserved'}"> <span class="badge badge-reserved" >예약 중</span></c:when>
        <c:when test="${book.status eq 'lost'}">     <span class="badge badge-danger"   >분실</span></c:when>
        <c:when test="${book.status eq 'damaged'}">  <span class="badge badge-danger"   >파손</span></c:when>
      </c:choose>
      <c:if test="${not empty book.category}">
        <span class="badge badge-blue">${fn:escapeXml(book.category)}</span>
      </c:if>
      <c:if test="${not empty book.materialType}">
        <span class="badge badge-outline">
          <c:choose>
            <c:when test="${book.materialType eq 'book'}">단행본</c:when>
            <c:when test="${book.materialType eq 'ebook'}">전자책</c:when>
            <c:when test="${book.materialType eq 'magazine'}">잡지</c:when>
            <c:when test="${book.materialType eq 'av'}">AV자료</c:when>
            <c:otherwise>기타</c:otherwise>
          </c:choose>
        </span>
      </c:if>
    </div>

    <%-- 서지 정보 요약 --%>
    <table class="book-meta-table">
      <c:if test="${not empty book.publisher}">
        <tr><th>발행처</th><td>${fn:escapeXml(book.publisher)}</td></tr>
      </c:if>
      <c:if test="${not empty book.pubdate}">
        <tr><th>발행년도</th><td>${fn:escapeXml(book.pubdate)}</td></tr>
      </c:if>
      <c:if test="${not empty book.isbn}">
        <tr><th>ISBN</th><td>${fn:escapeXml(book.isbn)}</td></tr>
      </c:if>
      <c:if test="${not empty book.callNumber}">
        <tr><th>청구기호</th><td>${fn:escapeXml(book.callNumber)}</td></tr>
      </c:if>
      <c:if test="${not empty book.location}">
        <tr><th>소장처</th><td>${fn:escapeXml(book.location)}</td></tr>
      </c:if>
      <tr><th>소장/가능</th><td>${book.totalCopies}권 / ${book.availableCopies}권</td></tr>
    </table>

    <%-- 탭 --%>
    <div class="book-tabs">
      <div class="tabs-list" role="tablist">
        <button class="tab-btn active" role="tab" data-tab="bib" aria-selected="true">서지정보</button>
        <button class="tab-btn"        role="tab" data-tab="hold">소장정보</button>
        <c:if test="${not empty book.description}">
          <button class="tab-btn" role="tab" data-tab="abs">초록/요약</button>
        </c:if>
      </div>

      <%-- 서지정보 --%>
      <div class="tab-panel active book-tab-content" id="tab-bib" role="tabpanel">
        <table class="book-meta-table">
          <c:if test="${not empty book.title}">      <tr><th>제목</th>    <td>${fn:escapeXml(book.title)}</td></tr></c:if>
          <c:if test="${not empty book.author}">     <tr><th>저자</th>    <td>${fn:escapeXml(book.author)}</td></tr></c:if>
          <c:if test="${not empty book.publisher}">  <tr><th>발행처</th>  <td>${fn:escapeXml(book.publisher)}</td></tr></c:if>
          <c:if test="${not empty book.pubdate}">    <tr><th>발행년도</th><td>${fn:escapeXml(book.pubdate)}</td></tr></c:if>
          <c:if test="${not empty book.isbn}">       <tr><th>ISBN</th>    <td>${fn:escapeXml(book.isbn)}</td></tr></c:if>
          <c:if test="${not empty book.callNumber}"> <tr><th>청구기호</th><td>${fn:escapeXml(book.callNumber)}</td></tr></c:if>
          <c:if test="${not empty book.location}">   <tr><th>소장처</th>  <td>${fn:escapeXml(book.location)}</td></tr></c:if>
          <c:if test="${not empty book.category}">   <tr><th>주제분류</th><td>${fn:escapeXml(book.category)}</td></tr></c:if>
          <tr><th>권수</th><td>총 ${book.totalCopies}권 (대출가능 ${book.availableCopies}권)</td></tr>
          <tr><th>대출횟수</th><td>${book.loanCount}회</td></tr>
        </table>
      </div>

      <%-- 소장정보 --%>
      <div class="tab-panel book-tab-content" id="tab-hold" role="tabpanel">
        <c:choose>
          <c:when test="${not empty holdingList}">
            <div class="table-wrap">
              <table class="data-table">
                <thead>
                  <tr><th>소장처</th><th>청구기호</th><th>등록번호</th><th>이용상태</th><th>반납예정일</th></tr>
                </thead>
                <tbody>
                  <c:forEach var="h" items="${holdingList}">
                    <tr>
                      <td>${fn:escapeXml(h.location)}</td>
                      <td><code style="font-size:.8125rem">${fn:escapeXml(h.callNumber)}</code></td>
                      <td>${fn:escapeXml(h.registNum)}</td>
                      <td>
                        <c:choose>
                          <c:when test="${h.status eq 'available'}"><span class="badge badge-available">대출 가능</span></c:when>
                          <c:when test="${h.status eq 'borrowed'}"> <span class="badge badge-borrowed" >대출 중</span></c:when>
                          <c:otherwise><span class="badge badge-secondary">${h.status}</span></c:otherwise>
                        </c:choose>
                      </td>
                      <td>${not empty h.dueDate ? h.dueDate : '—'}</td>
                    </tr>
                  </c:forEach>
                </tbody>
              </table>
            </div>
          </c:when>
          <c:otherwise>
            <div class="empty-state" style="padding:2rem 1rem">
              <p class="empty-desc">소장 정보가 없습니다.</p>
            </div>
          </c:otherwise>
        </c:choose>
      </div>

      <%-- 초록/요약 --%>
      <c:if test="${not empty book.description}">
        <div class="tab-panel book-tab-content" id="tab-abs" role="tabpanel">
          <div style="font-size:.9375rem;line-height:1.9">${fn:escapeXml(book.description)}</div>
        </div>
      </c:if>
    </div>
  </div>
</div>

<%-- 대출/예약 모달 --%>
<div class="modal-backdrop" id="borrowModal" style="display:none">
  <div class="modal" style="max-width:24rem">
    <div class="modal-header"><h3 class="modal-title">대출 신청</h3><button class="modal-close" data-modal-close>✕</button></div>
    <div class="modal-body">
      <p style="margin-bottom:.75rem"><strong>${fn:escapeXml(book.title)}</strong></p>
      <p style="font-size:.875rem;color:var(--muted-fg)">대출 기간은 14일이며, 관리자 승인 후 대출이 시작됩니다.</p>
    </div>
    <div class="modal-footer">
      <button class="btn btn-ghost" data-modal-close>취소</button>
      <button class="btn btn-primary" id="confirmBorrow">신청 확인</button>
    </div>
  </div>
</div>

<div class="modal-backdrop" id="reserveModal" style="display:none">
  <div class="modal" style="max-width:24rem">
    <div class="modal-header"><h3 class="modal-title">예약 신청</h3><button class="modal-close" data-modal-close>✕</button></div>
    <div class="modal-body">
      <p style="margin-bottom:.75rem"><strong>${fn:escapeXml(book.title)}</strong></p>
      <p style="font-size:.875rem;color:var(--muted-fg)">도서 반납 시 예약 순서대로 대출됩니다.</p>
    </div>
    <div class="modal-footer">
      <button class="btn btn-ghost" data-modal-close>취소</button>
      <button class="btn btn-primary" id="confirmReserve">예약 확인</button>
    </div>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
$(function () {
  /* 탭 전환 */
  $(document).on('click', '.tab-btn', function () {
    var tab = $(this).data('tab');
    $('.tab-btn').removeClass('active').attr('aria-selected','false');
    $(this).addClass('active').attr('aria-selected','true');
    $('.tab-panel').removeClass('active');
    $('#tab-' + tab).addClass('active');
  });

  /* 대출 신청 */
  $('#borrowBtn').on('click', function () { Modal.open('borrowModal'); });
  $('#confirmBorrow').on('click', function () {
    $.post('${ctx}/book/${book.bookId}/borrow')
      .done(function (r) {
        Modal.close('borrowModal');
        Toast.success(r.message || '대출 신청이 완료되었습니다.');
        setTimeout(() => location.reload(), 1200);
      })
      .fail(function (xhr) {
        Toast.error(xhr.responseJSON?.message || '대출 신청에 실패했습니다.');
      });
  });

  /* 예약 신청 */
  $('#reserveBtn').on('click', function () { Modal.open('reserveModal'); });
  $('#confirmReserve').on('click', function () {
    $.post('${ctx}/book/${book.bookId}/reserve')
      .done(function (r) {
        Modal.close('reserveModal');
        Toast.success(r.message || '예약 신청이 완료되었습니다.');
        setTimeout(() => location.reload(), 1200);
      })
      .fail(function (xhr) {
        Toast.error(xhr.responseJSON?.message || '예약 신청에 실패했습니다.');
      });
  });

  /* 관심도서 토글 */
  $('#wishBtn').on('click', function () {
    var $btn = $(this);
    $.post('${ctx}/mypage/wishlist/${book.bookId}')
      .done(function (res) {
        var $svg = $('#wishHeartSvg');
        if (res.added) {
          $svg.attr('fill', '#e11d48').attr('stroke', '#e11d48');
        } else {
          $svg.attr('fill', 'none').attr('stroke', 'currentColor');
        }
        $btn.data('in-wish', res.added);
        $('#wishLabel').text(res.added ? '관심도서 취소' : '관심도서 담기');
        Toast.success(res.message);
      })
      .fail(function () { Toast.error('처리에 실패했습니다.'); });
  });
});
</script>

<div style="margin-top:2rem; border-top:1px solid #eee; padding-top:1.5rem;">
  <h3 style="margin-bottom:.75rem;">서가 부재 신고</h3>
  <p style="margin:0 0 1rem 0; font-size:.875rem; color:#666;">시스템상 대출 가능이지만 실제 서가에서 찾을 수 없는 경우 신고해 주세요.</p>

  <%-- 이미 신고한 경우: 상태 표시 --%>
  <c:choose>
    <c:when test="${not empty myReport}">
      <div style="padding:1rem; border:1px solid #ddd; border-radius:12px; margin-bottom:1rem;">
        <div style="display:flex; align-items:center; gap:.6rem; margin-bottom:.5rem;">
          <span style="font-weight:600;">신고 상태:</span>
          <c:choose>
            <c:when test="${myReport.status eq 'pending'}">
              <span style="display:inline-block; padding:.2rem .6rem; border-radius:999px; background:#fff3cd; color:#92400e; font-size:.8125rem;">검토 중</span>
            </c:when>
            <c:when test="${myReport.status eq 'approved'}">
              <span style="display:inline-block; padding:.2rem .6rem; border-radius:999px; background:#d1fae5; color:#065f46; font-size:.8125rem;">승인됨</span>
            </c:when>
            <c:when test="${myReport.status eq 'rejected'}">
              <span style="display:inline-block; padding:.2rem .6rem; border-radius:999px; background:#fee2e2; color:#991b1b; font-size:.8125rem;">반려됨</span>
            </c:when>
            <c:when test="${myReport.status eq 'resolved'}">
              <span style="display:inline-block; padding:.2rem .6rem; border-radius:999px; background:#e0e7ff; color:#3730a3; font-size:.8125rem;">처리완료</span>
            </c:when>
          </c:choose>
        </div>
        <c:if test="${not empty myReport.memo}">
          <p style="margin:0 0 .3rem 0; font-size:.875rem; color:#555;">신고 내용: ${fn:escapeXml(myReport.memo)}</p>
        </c:if>
        <c:if test="${not empty myReport.approveNote}">
          <p style="margin:0 0 .3rem 0; font-size:.875rem; color:#065f46;">사서 메모: ${fn:escapeXml(myReport.approveNote)}</p>
        </c:if>
        <c:if test="${not empty myReport.rejectReason}">
          <p style="margin:0; font-size:.875rem; color:#991b1b;">반려 사유: ${fn:escapeXml(myReport.rejectReason)}</p>
        </c:if>
      </div>
    </c:when>
    <c:otherwise>
      <%-- 신고 폼 --%>
      <div id="reportForm" style="border:1px solid #ddd; border-radius:12px; padding:1rem;">
        <textarea id="reportMemo" rows="3" placeholder="서가에서 찾을 수 없는 상황을 간단히 적어주세요."
                  style="width:100%; padding:.65rem; border:1px solid #ccc; border-radius:8px;
                         font-size:.9rem; resize:vertical; box-sizing:border-box; margin-bottom:.75rem;"></textarea>
        <button type="button" id="reportBtn" class="btn btn-danger" style="padding:.6rem 1.25rem;">서가 부재 신고</button>
      </div>
    </c:otherwise>
  </c:choose>
</div>

<script>
  $('#reportBtn').on('click', function () {
    var memo = $('#reportMemo').val().trim();
    if (!memo) { Toast.error('신고 내용을 입력해 주세요.'); return; }

    $.post('${ctx}/book/${book.bookId}/report', { memo: memo })
      .done(function (res) {
        if (res.error) { Toast.error(res.error); return; }
        Toast.success(res.message || '신고가 접수되었습니다.');
        setTimeout(function () { location.reload(); }, 1000);
      })
      .fail(function () { Toast.error('신고 접수에 실패했습니다.'); });
  });
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
