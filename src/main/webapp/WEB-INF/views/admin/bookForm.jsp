<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:choose>
  <c:when test="${not empty book.bookId}"><c:set var="pageTitle" value="도서 수정" scope="request"/></c:when>
  <c:otherwise><c:set var="pageTitle" value="도서 등록" scope="request"/></c:otherwise>
</c:choose>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>

<div class="admin-table-card">
  <div class="admin-table-header">
    <span class="admin-table-title">
      <c:choose>
        <c:when test="${not empty book.bookId}">도서 수정</c:when>
        <c:otherwise>도서 등록</c:otherwise>
      </c:choose>
    </span>
    <a href="${ctx}/admin/books" class="btn btn-ghost btn-sm">← 목록으로</a>
  </div>

  <%-- Naver API 검색 (등록 시에만) --%>
  <c:if test="${empty book.bookId}">
  <div style="padding:1.25rem 1.5rem; border-bottom:1px solid var(--border);">
    <label class="form-label" style="font-weight:600; margin-bottom:.5rem; display:block;">네이버 도서 검색</label>
    <div style="position:relative;">
      <input type="text" id="naverKeyword" placeholder="도서명 또는 저자를 입력하세요"
             class="form-input" autocomplete="off" style="width:100%; box-sizing:border-box;">
      <div id="autocompleteDropdown"
           style="display:none; position:absolute; z-index:200; width:100%;
                  background:#fff; border:1px solid var(--border); border-radius:var(--radius);
                  box-shadow:0 4px 16px rgba(0,0,0,.12); top:calc(100% + 4px); left:0; overflow:hidden;">
      </div>
    </div>
    <p style="font-size:.8125rem; color:var(--muted-fg); margin:.4rem 0 0 0;">검색 결과를 선택하면 아래 입력란이 자동으로 채워집니다. 선택 후 직접 수정할 수 있습니다.</p>
  </div>

  <div id="selectedBookPreview"
       style="display:none; padding:.875rem 1.5rem; align-items:center; gap:1rem;
              background:var(--accent,#f8fafc); border-bottom:1px solid var(--border);">
    <img id="previewImg" src="" alt="" style="width:52px; height:70px; object-fit:cover; border-radius:4px; flex-shrink:0;">
    <div>
      <div id="previewTitle" style="font-weight:700;"></div>
      <div id="previewMeta" style="color:var(--muted-fg); font-size:.875rem; margin-top:.2rem;"></div>
    </div>
  </div>
  </c:if>

  <%-- ISBN 중복 확인 모달 --%>
  <div id="isbnDupModal"
       style="display:none; position:fixed; inset:0; background:rgba(0,0,0,.45); z-index:9000; align-items:center; justify-content:center;">
    <div style="background:#fff; border-radius:12px; padding:2rem; max-width:420px; width:90%; box-shadow:0 8px 32px rgba(0,0,0,.18);">
      <h3 style="margin:0 0 .75rem 0; font-size:1.1rem;">보유하고 있는 도서</h3>
      <p id="isbnDupMsg" style="margin:0 0 1.25rem 0; color:#444; line-height:1.6;"></p>
      <div style="display:flex; gap:.625rem; justify-content:flex-end;">
        <button type="button" id="isbnDupCancel"
                style="padding:.55rem 1rem; border:1px solid #ccc; border-radius:8px; background:#fff; cursor:pointer;">
          취소
        </button>
        <button type="button" id="isbnDupAdd"
                style="padding:.55rem 1rem; border:none; border-radius:8px; background:#0d6efd; color:#fff; cursor:pointer;">
          수량 추가
        </button>
      </div>
    </div>
  </div>

  <form id="bookForm" method="post"
        action="${ctx}${empty book.bookId ? '/admin/books' : '/admin/books/'.concat(book.bookId).concat('/edit')}">
    <div style="padding:1.25rem 1.5rem; display:flex; flex-direction:column; gap:1rem;">

      <div style="display:grid; grid-template-columns:1fr 1fr; gap:.875rem;">
        <div class="form-group" style="margin:0;">
          <label class="form-label">제목 <span class="form-required">*</span></label>
          <input type="text" name="title" id="title" value="${fn:escapeXml(book.title)}" class="form-input" required>
        </div>
        <div class="form-group" style="margin:0;">
          <label class="form-label">저자 <span class="form-required">*</span></label>
          <input type="text" name="author" id="author" value="${fn:escapeXml(book.author)}" class="form-input" required>
        </div>
        <div class="form-group" style="margin:0;">
          <label class="form-label">발행처</label>
          <input type="text" name="publisher" id="publisher" value="${fn:escapeXml(book.publisher)}" class="form-input">
        </div>
        <div class="form-group" style="margin:0;">
          <label class="form-label">ISBN</label>
          <input type="text" name="isbn" id="isbn" value="${fn:escapeXml(book.isbn)}" class="form-input">
        </div>
        <div class="form-group" style="margin:0;">
          <label class="form-label">발행년도</label>
          <input type="text" name="pubdate" id="pubdate" value="${fn:escapeXml(book.pubdate)}" class="form-input">
        </div>
        <div class="form-group" style="margin:0;">
          <label class="form-label">청구기호</label>
          <input type="text" name="callNumber" id="callNumber" value="${fn:escapeXml(book.callNumber)}" class="form-input">
        </div>
        <div class="form-group" style="margin:0;">
          <label class="form-label">소장처</label>
          <input type="text" name="location" id="location" value="${fn:escapeXml(book.location)}" class="form-input">
        </div>
        <div class="form-group" style="margin:0;">
          <label class="form-label">카테고리</label>
          <input type="text" name="category" id="category" value="${fn:escapeXml(book.category)}" class="form-input">
        </div>
      </div>

      <div class="form-group" style="margin:0;">
        <label class="form-label">표지 이미지 URL</label>
        <input type="text" name="image" id="image" value="${fn:escapeXml(book.image)}" class="form-input" placeholder="https://...">
      </div>

      <div style="display:grid; grid-template-columns:1fr 1fr; gap:.875rem;">
        <div class="form-group" style="margin:0;">
          <label class="form-label">외부 링크</label>
          <input type="text" name="link" id="link" value="${fn:escapeXml(book.link)}" class="form-input" placeholder="https://...">
        </div>
        <div class="form-group" style="margin:0;">
          <label class="form-label">정가 (원)</label>
          <input type="number" name="discount" id="discount" value="${book.discount}" class="form-input" min="0">
        </div>
      </div>

      <div class="form-group" style="margin:0;">
        <label class="form-label">설명</label>
        <textarea name="description" id="description" class="form-input" rows="5">${fn:escapeXml(book.description)}</textarea>
      </div>

      <div style="display:flex; gap:.625rem; justify-content:flex-end; padding-top:.25rem; border-top:1px solid var(--border);">
        <a href="${ctx}/admin/books" class="btn btn-ghost">취소</a>
        <button type="submit" class="btn btn-primary">
          <c:choose>
            <c:when test="${not empty book.bookId}">수정 완료</c:when>
            <c:otherwise>도서 등록</c:otherwise>
          </c:choose>
        </button>
      </div>
    </div>
  </form>
</div>

<c:if test="${empty book.bookId}">
<style>
  .autocomplete-item:hover { background:#f5f5f5; }
  .autocomplete-item:last-child > div { border-bottom:none !important; }
</style>
<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
$(function () {
  var searchTimer = null;

  $('#naverKeyword').on('input', function () {
    clearTimeout(searchTimer);
    var keyword = $(this).val().trim();
    if (!keyword) { $('#autocompleteDropdown').hide().empty(); return; }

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
    $('#naverKeyword').val(book.title || '');
    $('#autocompleteDropdown').hide().empty();

    $('#title').val(book.title || '');
    $('#author').val(book.author || '');
    $('#publisher').val(book.publisher || '');
    $('#isbn').val(book.isbn || '');
    $('#pubdate').val(book.pubdate || '');
    $('#image').val(book.image || '');
    $('#link').val(book.link || '');
    $('#discount').val(book.discount || '');
    $('#description').val(book.description || '');

    var $preview = $('#selectedBookPreview');
    if (book.image) {
      $('#previewImg').attr('src', book.image).show();
    } else {
      $('#previewImg').hide();
    }
    $('#previewTitle').text(book.title || '');
    var meta = (book.author || '');
    if (book.publisher) meta += ' · ' + book.publisher;
    if (book.pubdate) meta += ' · ' + book.pubdate;
    $('#previewMeta').text(meta);
    $preview.css('display', 'flex');
  });

  $(document).on('click', function (e) {
    if (!$(e.target).closest('#naverKeyword, #autocompleteDropdown').length) {
      $('#autocompleteDropdown').hide();
    }
  });

  // ISBN 중복 체크 (등록 시에만)
  var _dupBookId = null;

  $('#bookForm').on('submit', function (e) {
    var isbn = $('#isbn').val().trim();
    if (!isbn) return; // ISBN 없으면 그냥 제출

    e.preventDefault();
    var $form = $(this);

    $.get('${ctx}/admin/books/isbn-check', { isbn: isbn })
      .done(function (res) {
        if (res.exists) {
          _dupBookId = res.bookId;
          $('#isbnDupMsg').html(
            '<strong>' + res.title + '</strong> (' + res.author + ')<br>' +
            '현재 소장 수량: ' + res.totalCopies + '권 (대출 가능: ' + res.availableCopies + '권)<br><br>' +
            '수량을 1권 추가하시겠습니까?'
          );
          $('#isbnDupModal').css('display', 'flex');
        } else {
          $form[0].submit();
        }
      })
      .fail(function () {
        $form[0].submit();
      });
  });

  $('#isbnDupCancel').on('click', function () {
    $('#isbnDupModal').hide();
    _dupBookId = null;
  });

  $('#isbnDupAdd').on('click', function () {
    if (!_dupBookId) return;
    var $btn = $(this);
    $btn.prop('disabled', true).text('처리 중...');

    $.post('${ctx}/admin/books/' + _dupBookId + '/add-copy')
      .done(function () {
        alert('수량이 추가되었습니다.');
        location.href = '${ctx}/admin/books';
      })
      .fail(function () {
        alert('수량 추가에 실패했습니다.');
        $btn.prop('disabled', false).text('수량 추가');
      });
  });
});
</script>
</c:if>

<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>