<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="희망도서 신청" scope="request"/>
<c:set var="pageCss" value="mypage.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<style>
  .autocomplete-item:hover { background: #f5f5f5; }
  .autocomplete-item:last-child { border-bottom: none !important; }
</style>

<div class="my-layout">
<%@ include file="/WEB-INF/views/mypage/_sidebar.jsp" %>
<div class="my-content">
  <h1 style="margin-bottom:1.5rem;">희망도서 신청</h1>

  <div style="border:1px solid #ddd; border-radius:12px; padding:1.25rem; margin-bottom:2rem;">
    <label style="display:block; margin-bottom:.5rem; font-weight:600;">도서 검색</label>
    <div style="position:relative;">
      <input type="text" id="naverKeyword" placeholder="도서명 또는 저자를 입력하세요"
             style="width:100%; padding:.75rem 1rem; border:1px solid #ccc; border-radius:8px; font-size:1rem; box-sizing:border-box;"
             autocomplete="off">
      <div id="autocompleteDropdown"
           style="display:none; position:absolute; z-index:200; width:100%;
                  background:#fff; border:1px solid #ddd; border-radius:8px;
                  box-shadow:0 4px 16px rgba(0,0,0,.12); top:calc(100% + 4px); left:0; overflow:hidden;">
      </div>
    </div>
  </div>

  <form id="requestForm">
    <input type="hidden" name="title"     id="title">
    <input type="hidden" name="author"    id="author">
    <input type="hidden" name="publisher" id="publisher">
    <input type="hidden" name="isbn"      id="isbn">
    <input type="hidden" name="pubdate"   id="pubdate">
    <input type="hidden" name="image"     id="image">
    <input type="hidden" name="link"     id="link">
    <input type="hidden" name="discount"     id="discount">
    <input type="hidden" name="description"     id="description">

    <div style="margin-bottom:1.25rem;">
      <label style="font-weight:600; display:block; margin-bottom:.5rem;">선택된 도서</label>
      <div id="selectedBookBox"
           style="border:1px solid #ddd; border-radius:12px; padding:1rem; min-height:80px;
                  display:flex; align-items:center; color:#999; font-size:.9rem;">
        검색 후 도서를 선택해 주세요.
      </div>
      <%-- ISBN 체크 결과 알림 --%>
      <div id="isbnCheckNotice" style="display:none; margin-top:.75rem; padding:.875rem 1rem;
           border-radius:10px; font-size:.9375rem; line-height:1.6;">
      </div>
    </div>

    <div style="margin-bottom:1.25rem;">
      <label for="reason" style="font-weight:600; display:block; margin-bottom:.5rem;">신청 사유 <span style="color:#e44;">*</span></label>
      <textarea name="reason" id="reason" rows="4"
                placeholder="이 도서가 필요한 이유를 적어주세요."
                style="width:100%; padding:.75rem; border:1px solid #ccc; border-radius:8px;
                       font-size:.9375rem; resize:vertical; box-sizing:border-box;"></textarea>
    </div>

    <button type="submit" id="requestSubmitBtn"
            style="padding:.75rem 1.5rem; background:#3b5bdb; color:#fff;
                   border:none; border-radius:8px; font-size:1rem; cursor:pointer;">
      희망도서 신청
    </button>
  </form>

  <hr style="margin:2.5rem 0;">

  <h2 style="margin-bottom:1rem;">신청 내역</h2>

  <c:choose>
    <c:when test="${not empty requestList}">
      <div style="display:flex; flex-direction:column; gap:1rem;">
        <c:forEach var="r" items="${requestList}">
          <div style="border:1px solid #ddd; border-radius:12px; padding:1rem; display:flex; gap:1rem; align-items:flex-start;">
            <c:if test="${not empty r.image}">
              <img src="${fn:escapeXml(r.image)}"
                   style="width:60px; height:82px; object-fit:cover; border-radius:6px; flex-shrink:0;">
            </c:if>
            <div>
              <h3 style="margin:0 0 .3rem 0;">${fn:escapeXml(r.title)}</h3>
              <p style="margin:0 0 .3rem 0; color:#555;">${fn:escapeXml(r.author)}</p>
              <c:if test="${not empty r.reason}">
                <p style="margin:0 0 .3rem 0; font-size:.875rem; color:#666;">사유: ${fn:escapeXml(r.reason)}</p>
              </c:if>
              <p style="margin:0 0 .3rem 0;">
                <span style="display:inline-block; padding:.2rem .6rem; border-radius:999px; font-size:.8125rem;
                             background:${r.status eq 'pending' ? '#fff3cd' : r.status eq 'approved' ? '#d1fae5' : r.status eq 'rejected' ? '#fee2e2' : '#e0e7ff'};
                             color:${r.status eq 'pending' ? '#92400e' : r.status eq 'approved' ? '#065f46' : r.status eq 'rejected' ? '#991b1b' : '#3730a3'};">
                  <c:choose>
                    <c:when test="${r.status eq 'pending'}">검토 중</c:when>
                    <c:when test="${r.status eq 'approved'}">승인됨</c:when>
                    <c:when test="${r.status eq 'ordered'}">발주됨</c:when>
                    <c:when test="${r.status eq 'completed'}">완료</c:when>
                    <c:when test="${r.status eq 'rejected'}">반려됨</c:when>
                    <c:otherwise>${r.status}</c:otherwise>
                  </c:choose>
                </span>
              </p>
              <c:if test="${not empty r.adminNote}">
                <p style="margin:.3rem 0 0 0; font-size:.875rem; color:#444;">사서 메모: ${fn:escapeXml(r.adminNote)}</p>
              </c:if>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:when>
    <c:otherwise>
      <div style="padding:1rem; border:1px solid #eee; border-radius:12px; color:#777;">
        신청 내역이 없습니다.
      </div>
    </c:otherwise>
  </c:choose>
</div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
$(function () {
  var searchTimer = null;
  var selectedBook = null;

  $('#naverKeyword').on('input', function () {
    clearTimeout(searchTimer);
    // 새 검색 시 이전 ISBN 체크 알림 초기화
    $('#isbnCheckNotice').hide();
    $('#requestSubmitBtn').show();
    var keyword = $(this).val().trim();
    if (!keyword) {
      $('#autocompleteDropdown').hide().empty();
      return;
    }
    searchTimer = setTimeout(function () {
      $.get('${ctx}/api/books/naver', { q: keyword })
        .done(function (list) {
          var $drop = $('#autocompleteDropdown');
          $drop.empty();
          if (!list || !list.length) { $drop.hide(); return; }

          list.slice(0, 5).forEach(function (book) {
            var imgHtml = book.image
              ? '<img src="' + book.image + '" style="width:42px;height:56px;object-fit:cover;border-radius:4px;flex-shrink:0;">'
              : '<div style="width:42px;height:56px;background:#eee;border-radius:4px;flex-shrink:0;display:flex;align-items:center;justify-content:center;font-size:.7rem;color:#999;">없음</div>';

            var $item = $('<div class="autocomplete-item">'
              + '<div style="display:flex;align-items:center;gap:.75rem;padding:.7rem 1rem;cursor:pointer;border-bottom:1px solid #f0f0f0;">'
              + imgHtml
              + '<div style="flex:1;min-width:0;">'
              + '<div style="font-weight:600;white-space:nowrap;overflow:hidden;text-overflow:ellipsis;">' + (book.title || '') + '</div>'
              + '<div style="font-size:.8125rem;color:#666;margin-top:.15rem;">' + (book.author || '') + (book.publisher ? ' · ' + book.publisher : '') + '</div>'
              + '</div></div></div>');

            $item.data('book', book);
            $drop.append($item);
          });
          $drop.show();
        });
    }, 350);
  });

  $(document).on('click', '.autocomplete-item', function () {
    var book = $(this).data('book');
    selectedBook = book;

    $('#naverKeyword').val(book.title || '');
    $('#autocompleteDropdown').hide().empty();

    $('#title').val(book.title || '');
    $('#author').val(book.author || '');
    $('#publisher').val(book.publisher || '');
    $('#isbn').val(book.isbn || '');
    $('#pubdate').val(book.pubdate || '');
    $('#image').val(book.image || '');
    $('#link').val(book.link || '');
    $('#description').val(book.description || '');
    $('#discount').val(book.discount || '');

    var imgHtml = book.image
      ? '<img src="' + book.image + '" style="width:72px;height:96px;object-fit:cover;border-radius:6px;flex-shrink:0;">'
      : '<div style="width:72px;height:96px;background:#eee;border-radius:6px;flex-shrink:0;display:flex;align-items:center;justify-content:center;font-size:.8rem;color:#999;">없음</div>';

    $('#selectedBookBox').html(
      '<div style="display:flex;gap:1rem;align-items:flex-start;">'
      + imgHtml
      + '<div>'
      + '<div style="font-weight:700;font-size:1rem;margin-bottom:.3rem;">' + (book.title || '') + '</div>'
      + '<div style="color:#555;margin-bottom:.2rem;">' + (book.author || '') + '</div>'
      + '<div style="color:#888;font-size:.875rem;">' + (book.publisher || '') + (book.pubdate ? ' · ' + book.pubdate : '') + '</div>'
      + '</div></div>'
    ).css('color', '#000');

    // ISBN 기존 도서 여부 확인
    var $notice = $('#isbnCheckNotice');
    var $submitBtn = $('#requestSubmitBtn');
    $notice.hide();
    $submitBtn.show();

    if (book.isbn) {
      $.get('${ctx}/mypage/requests/isbn-check', { isbn: book.isbn })
        .done(function (res) {
          if (!res.exists) return;

          if (res.available) {
            // 대출 가능 → 폼 숨기고 상세 페이지 이동 안내
            $notice.html(
              '📚 이미 도서관에 소장된 대출 가능 도서입니다.<br>'
              + '<a href="${ctx}/book/' + res.bookId + '/view" '
              + 'style="display:inline-block;margin-top:.5rem;padding:.55rem 1.1rem;background:#3b5bdb;color:#fff;border-radius:8px;text-decoration:none;font-weight:600;">'
              + '도서 상세 페이지로 이동</a>'
            ).css({ background: '#e8f5e9', color: '#1b5e20', border: '1px solid #a5d6a7' }).show();
            $submitBtn.hide();
          } else {
            // 대출 불가 (대출 중 / 예약 중) → 희망도서 신청 허용하되 안내
            $notice.html(
              '⚠️ 이미 도서관에 소장된 도서이지만 현재 대출이 불가능합니다.<br>'
              + '수량 추가를 위한 희망도서로 신청하시겠습니까?'
            ).css({ background: '#fff8e1', color: '#5d4037', border: '1px solid #ffe082' }).show();
            $submitBtn.show();
          }
        });
    }
  });

  $(document).on('click', function (e) {
    if (!$(e.target).closest('#naverKeyword, #autocompleteDropdown').length) {
      $('#autocompleteDropdown').hide();
    }
  });

  $('#requestForm').on('submit', function (e) {
    e.preventDefault();
    if (!$('#title').val()) {
      alert('도서를 먼저 선택해 주세요.');
      return;
    }
    if (!$('#reason').val().trim()) {
      alert('신청 사유를 입력해 주세요.');
      return;
    }

    $.post('${ctx}/mypage/requests', $(this).serialize())
      .done(function (res) {
        alert(res.message || '희망도서 신청이 완료되었습니다.');
        location.reload();
      })
      .fail(function (xhr) {
        alert(xhr.responseJSON?.message || '희망도서 신청에 실패했습니다.');
      });
  });
});
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>