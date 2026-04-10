<%-- /WEB-INF/views/mypage/requests.jsp — 희망도서 신청 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="희망도서 신청" scope="request"/>
<c:set var="pageCss"   value="mypage.css"      scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<%--<c:if test="${empty sessionScope.loginUser}"><c:redirect url="/login"/></c:if>--%>

<div class="my-layout">
  <%@ include file="/WEB-INF/views/mypage/_sidebar.jsp" %>
  <div class="my-content">

    <div style="margin-bottom:1.5rem">
      <h1 style="font-size:1.75rem;font-weight:var(--fw-bold);margin-bottom:.375rem">희망도서 신청</h1>
      <p style="font-size:.875rem;color:var(--muted-fg)">도서관에서 소장하고 싶은 일반 도서를 신청할 수 있습니다</p>
    </div>

    <%-- 신청하기 / 신청내역 탭 --%>
    <div class="tabs-box" style="max-width:24rem;margin-bottom:1.5rem" role="tablist">
      <button class="tab-box-btn active" data-tab="request" role="tab">신청하기</button>
      <button class="tab-box-btn"        data-tab="history" role="tab">
        신청 내역
        <c:if test="${not empty requestList}"> (${requestList.size()})</c:if>
      </button>
    </div>

    <%-- ── 신청하기 탭 ── --%>
    <div class="tab-panel active" id="tab-request">
      <div class="card">
        <div class="card-body">
          <form id="requestForm" action="${ctx}/mypage/requests" method="post">

            <%-- 도서 정보 검색 --%>
            <div style="margin-bottom:1.5rem">
              <h3 style="font-weight:var(--fw-bold);margin-bottom:.375rem">희망도서 정보 입력</h3>
              <p style="font-size:.875rem;color:var(--muted-fg);margin-bottom:1rem">
                도서관에서 아직 소장하고 있지 않은 도서를 신청해 주세요. 신청하신 도서는 검토 후 구입하여 제공해드립니다.
              </p>

              <%-- 검색 행: 도서명 + 저자 + 검색 버튼 --%>
              <div style="display:flex;gap:.625rem;align-items:flex-end;flex-wrap:wrap">
                <div style="flex:1;min-width:10rem">
                  <label class="form-label" for="searchTitle" style="margin-bottom:.25rem">도서명 <span class="form-required">*</span></label>
                  <input type="text" id="searchTitle" class="form-input" placeholder="예: 채식주의자">
                </div>
                <div style="flex:1;min-width:8rem">
                  <label class="form-label" for="searchAuthor" style="margin-bottom:.25rem">저자</label>
                  <input type="text" id="searchAuthor" class="form-input" placeholder="예: 한강">
                </div>
                <button type="button" class="btn btn-primary" id="searchBtn" style="height:2.625rem;padding:0 1.25rem">
                  검색하기
                </button>
              </div>
            </div>

            <%-- 검색 결과 (Ajax로 채움) --%>
            <div id="searchResultSection" style="display:none;margin-bottom:1.5rem">
              <h4 style="font-weight:var(--fw-bold);margin-bottom:.75rem">검색 결과</h4>
              <div class="request-result-grid" id="searchResultGrid"></div>
              <p style="font-size:.75rem;color:var(--muted-fg);margin-top:.375rem">도서명을 클릭하면 선택됩니다</p>
            </div>

            <%-- 선택된 도서 --%>
            <div id="selectedBookSection" style="display:none;margin-bottom:1.5rem">
              <div class="alert alert-success">
                <svg class="alert-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="20 6 9 12 4 10"/></svg>
                <div>
                  <strong>선택한 도서</strong>
                  <p id="selectedBookInfo" style="font-size:.875rem;margin-top:.125rem"></p>
                </div>
              </div>
              <%-- hidden inputs --%>
              <input type="hidden" name="title"     id="hTitle">
              <input type="hidden" name="author"    id="hAuthor">
              <input type="hidden" name="publisher" id="hPublisher">
              <input type="hidden" name="isbn"      id="hIsbn">
              <input type="hidden" name="pubdate"   id="hPubdate">
              <input type="hidden" name="image"     id="hImage">
              <input type="hidden" name="link"      id="hLink">
              <input type="hidden" name="discount"  id="hDiscount">
            </div>

            <%-- 신청 사유 --%>
            <div class="form-group">
              <label class="form-label" for="reason">신청 사유</label>
              <textarea id="reason" name="reason" class="form-textarea" rows="4"
                        placeholder="신청 사유를 입력해 주세요"></textarea>
            </div>

            <%-- 안내 박스 --%>
            <div class="alert alert-info" style="margin-bottom:1.5rem">
              <svg class="alert-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/></svg>
              <div>
                <strong style="display:block;margin-bottom:.5rem">희망도서 신청 안내</strong>
                <ul style="font-size:.8125rem;line-height:1.9;list-style:disc;padding-left:1.125rem">
                  <li>신청하신 도서는 담당 사서가 검토한 이후 구입이 결정됩니다.</li>
                  <li>만화, 수험서, 잡지, 참고 도서 등은 대출이 어려울 수 있습니다.</li>
                  <li>선정된 도서는 구입 후 해당 도서를 신청하신 분에게 우선 제공합니다.</li>
                  <li>절판·중고 도서는 신청이 불가합니다.</li>
                  <li>신청 결과는 마이페이지의 희망도서 내역에서 확인하실 수 있습니다.</li>
                </ul>
              </div>
            </div>

            <button type="submit" class="btn btn-primary btn-full" style="height:3rem;font-size:1rem" id="submitBtn">
              <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="22" y1="2" x2="11" y2="13"/><polygon points="22 2 15 22 11 13 2 9 22 2"/></svg>
              신청하기
            </button>
          </form>
        </div>
      </div>
    </div>

    <%-- ── 신청 내역 탭 ── --%>
    <div class="tab-panel" id="tab-history">
      <div class="card">
        <div class="card-header">
          <h3 class="card-title">신청 내역</h3>
          <p class="card-desc">희망도서 신청 현황을 확인할 수 있습니다</p>
        </div>
        <c:choose>
          <c:when test="${not empty requestList}">
            <c:forEach var="req" items="${requestList}">
              <div class="request-history-item">
                <div class="request-history-cover">
                  <c:choose>
                    <c:when test="${not empty req.image}">
                      <img src="${fn:escapeXml(req.image)}" alt="" style="width:100%;height:100%;object-fit:cover">
                    </c:when>
                    <c:otherwise>
                      <div class="img-ph img-ph-cover" style="border-radius:var(--radius-sm)" aria-hidden="true">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                      </div>
                    </c:otherwise>
                  </c:choose>
                </div>
                <div style="flex:1;min-width:0">
                  <div style="display:flex;align-items:center;gap:.5rem;margin-bottom:.375rem;flex-wrap:wrap">
                    <%-- status: pending/approved/ordered/completed/rejected --%>
                    <c:choose>
                      <c:when test="${req.status eq 'pending'}">  <span class="badge badge-pending">검토 중</span></c:when>
                      <c:when test="${req.status eq 'approved'}"> <span class="badge badge-success">승인</span></c:when>
                      <c:when test="${req.status eq 'ordered'}">  <span class="badge badge-blue">발주 중</span></c:when>
                      <c:when test="${req.status eq 'completed'}"><span class="badge badge-available">구비 완료</span></c:when>
                      <c:when test="${req.status eq 'rejected'}"> <span class="badge badge-danger">반려</span></c:when>
                    </c:choose>
                    <span style="font-size:.8125rem;color:var(--muted-fg)">${req.createdAt}</span>
                  </div>
                  <%-- title/author/publisher 컬럼 --%>
                  <p style="font-weight:var(--fw-semibold);margin-bottom:.25rem">${fn:escapeXml(req.title)}</p>
                  <p style="font-size:.875rem;color:var(--muted-fg)">저자: ${fn:escapeXml(req.author)}</p>
                  <c:if test="${not empty req.reason}">
                    <p style="font-size:.875rem;color:var(--muted-fg);margin-top:.25rem">신청 사유: ${fn:escapeXml(req.reason)}</p>
                  </c:if>
                  <%-- admin_note 컬럼 --%>
                  <c:if test="${not empty req.adminNote}">
                    <div style="margin-top:.75rem;padding:.75rem;background:var(--secondary);border-left:3px solid var(--primary);border-radius:0 var(--radius) var(--radius) 0">
                      <p style="font-size:.8125rem;font-weight:var(--fw-semibold);margin-bottom:.25rem">처리 결과</p>
                      <p style="font-size:.8125rem;color:var(--muted-fg)">${fn:escapeXml(req.adminNote)}</p>
                      <c:if test="${not empty req.processedAt}">
                        <p style="font-size:.75rem;color:var(--muted-fg);margin-top:.25rem">처리일: ${req.processedAt}</p>
                      </c:if>
                    </div>
                  </c:if>
                </div>
              </div>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <div class="empty-state">
              <div class="empty-icon"><svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/></svg></div>
              <p class="empty-title">신청 내역이 없습니다</p>
            </div>
          </c:otherwise>
        </c:choose>
      </div>
    </div>

  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
$(function () {
  /* ── 탭 전환 ── */
  $('[data-tab]').on('click', function () {
    var tab = $(this).data('tab');
    $('[data-tab]').removeClass('active');
    $(this).addClass('active');
    $('.tab-panel').removeClass('active');
    $('#tab-' + tab).addClass('active');
  });

  /* ── 검색 ── */
  var selectedBook = null;

  function doSearch() {
    var title  = $.trim($('#searchTitle').val());
    var author = $.trim($('#searchAuthor').val());
    if (!title && !author) { Toast.error('도서명 또는 저자를 입력해 주세요.'); return; }

    $('#searchBtn').text('검색 중...').prop('disabled', true);
    $.get('${ctx}/api/books/naver', { q: title || author, type: title ? 'title' : 'd_author' })
      .done(function (books) {
        var $grid = $('#searchResultGrid').empty();
        if (!books || !books.length) {
          Toast.info('검색 결과가 없습니다.');
          $('#searchResultSection').hide();
          return;
        }
        $.each(books, function (i, b) {
          var cleanTitle = b.title.replace(/<[^>]*>/g, '');
          var $item = $('<div class="request-result-item">');
          var $cover = $('<div class="request-result-cover">');

          if (b.image) {
            $('<img>').attr({ src: b.image, alt: cleanTitle, loading: 'lazy' })
              .css({ width: '100%', height: '100%', objectFit: 'cover' })
              .appendTo($cover);
          } else {
            $('<div class="img-ph img-ph-cover" aria-hidden="true">' +
              '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>' +
              '</div>').appendTo($cover);
          }
          $cover.appendTo($item);
          $('<p style="font-size:.75rem;text-align:center;margin-top:.375rem;overflow:hidden;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical">').text(cleanTitle).appendTo($item);
          $('<p style="font-size:.6875rem;color:var(--muted-fg);text-align:center;white-space:nowrap;overflow:hidden;text-overflow:ellipsis">').text(b.author + ' / ' + b.publisher).appendTo($item);

          $item.on('click', function () {
            /* DB book_requests 컬럼 */
            $('#hTitle').val(cleanTitle);
            $('#hAuthor').val(b.author);
            $('#hPublisher').val(b.publisher);
            $('#hIsbn').val(b.isbn);
            $('#hPubdate').val(b.pubdate);
            $('#hImage').val(b.image);
            $('#hLink').val(b.link);
            $('#hDiscount').val(b.discount);
            $('#selectedBookInfo').text(cleanTitle + ' — ' + b.author);
            $('#selectedBookSection').slideDown(200);
            $('#searchResultSection').slideUp(200);
            Toast.success('도서가 선택되었습니다.');
          });
          $item.appendTo($grid);
        });
        $('#searchResultSection').slideDown(200);
      })
      .fail(function () { Toast.error('검색 중 오류가 발생했습니다.'); })
      .always(function () { $('#searchBtn').text('검색하기').prop('disabled', false); });
  }

  $('#searchBtn').on('click', doSearch);
  $('#searchTitle, #searchAuthor').on('keydown', function (e) { if (e.key === 'Enter') { e.preventDefault(); doSearch(); } });

  /* ── 폼 제출 ── */
  $('#requestForm').on('submit', function (e) {
    if (!$('#hTitle').val()) {
      e.preventDefault();
      Toast.error('도서를 먼저 검색하여 선택해 주세요.');
      return;
    }
    $('#submitBtn').text('신청 중...').prop('disabled', true);
  });
});
</script>
<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
