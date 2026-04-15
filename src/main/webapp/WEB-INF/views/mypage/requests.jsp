<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="희망도서 신청" scope="request"/>
<c:set var="pageCss" value="mypage.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="my-layout">
<%@ include file="/WEB-INF/views/mypage/_sidebar.jsp" %>
<div class="my-content">
  <h1 style="margin-bottom:1rem;">희망도서 신청</h1>

  <div style="border:1px solid #ddd; border-radius:12px; padding:1rem; margin-bottom:2rem;">
    <div style="display:flex; gap:.5rem; margin-bottom:1rem;">
      <input type="text" id="naverKeyword" placeholder="도서명 또는 저자 입력" style="flex:1; padding:.7rem;">
      <button type="button" id="searchNaverBtn" style="padding:.7rem 1rem;">검색</button>
    </div>

    <div id="naverResultGrid" style="display:grid; grid-template-columns:repeat(auto-fill, minmax(220px, 1fr)); gap:1rem;"></div>
  </div>

  <form id="requestForm">
    <input type="hidden" name="title" id="title">
    <input type="hidden" name="author" id="author">
    <input type="hidden" name="publisher" id="publisher">
    <input type="hidden" name="isbn" id="isbn">
    <input type="hidden" name="pubdate" id="pubdate">
    <input type="hidden" name="image" id="image">
    <input type="hidden" name="link" id="link">
    <input type="hidden" name="discount" id="discount">

    <div style="margin-bottom:1rem;">
      <label>선택 도서</label>
      <div id="selectedBookBox" style="border:1px solid #ddd; border-radius:12px; padding:1rem; min-height:80px; margin-top:.5rem;">
        아직 선택된 도서가 없습니다.
      </div>
    </div>

    <div style="margin-bottom:1rem;">
      <label for="reason">신청 사유</label>
      <textarea name="reason" id="reason" rows="4" style="width:100%; margin-top:.5rem; padding:.75rem;"></textarea>
    </div>

    <button type="submit" style="padding:.75rem 1.25rem;">희망도서 신청</button>
  </form>

  <hr style="margin:2rem 0;">

  <h2 style="margin-bottom:1rem;">신청 내역</h2>

  <c:choose>
    <c:when test="${not empty requestList}">
      <div style="display:flex; flex-direction:column; gap:1rem;">
        <c:forEach var="r" items="${requestList}">
          <div style="border:1px solid #ddd; border-radius:12px; padding:1rem;">
            <h3 style="margin:0 0 .5rem 0;">${fn:escapeXml(r.title)}</h3>
            <p style="margin:0 0 .4rem 0;">${fn:escapeXml(r.author)}</p>
            <p style="margin:0 0 .4rem 0;">상태: ${r.status}</p>
            <c:if test="${not empty r.adminNote}">
              <p style="margin:0 0 .4rem 0;">사서 메모: ${fn:escapeXml(r.adminNote)}</p>
            </c:if>
            <c:if test="${not empty r.processedAt}">
              <p style="margin:0;">처리일: ${r.processedAt}</p>
            </c:if>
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
    $('#searchNaverBtn').on('click', function () {
      const keyword = $('#naverKeyword').val();

      $.get('${ctx}/api/books/naver', { q: keyword })
        .done(function (list) {
          const $grid = $('#naverResultGrid');
          $grid.empty();

          list.forEach(function (book) {
            const card = `
              <div class="naver-book-card"
                   style="border:1px solid #ddd; border-radius:12px; padding:1rem; cursor:pointer;"
                   data-title="${book.title || ''}"
                   data-author="${book.author || ''}"
                   data-publisher="${book.publisher || ''}"
                   data-isbn="${book.isbn || ''}"
                   data-pubdate="${book.pubdate || ''}"
                   data-image="${book.image || ''}"
                   data-link="${book.link || ''}"
                   data-discount="${book.discount || 0}">
                <div style="margin-bottom:.75rem;">
                  <c:choose>
                    <c:when test="${not empty book.image}">
                      <img src="${book.image}" style="width:100%; height:220px; object-fit:cover; border-radius:8px;">
                    </c:when>
                    <c:otherwise>
                      <div style="width:100%; height:220px; background:#f3f3f3; border-radius:8px; display:flex; align-items:center; justify-content:center;">표지 없음</div>
                    </c:otherwise>
                  </c:choose>
                </div>
                <h4 style="margin:0 0 .5rem 0;">${book.title || ''}</h4>
                <p style="margin:0 0 .25rem 0;">${book.author || ''}</p>
                <p style="margin:0;">${book.publisher || ''}</p>
              </div>
            `;
            $grid.append(card);
          });
        })
        .fail(function () {
          alert('네이버 도서 검색에 실패했습니다.');
        });
    });

    $(document).on('click', '.naver-book-card', function () {
      const $card = $(this);

      $('#title').val($card.data('title'));
      $('#author').val($card.data('author'));
      $('#publisher').val($card.data('publisher'));
      $('#isbn').val($card.data('isbn'));
      $('#pubdate').val($card.data('pubdate'));
      $('#image').val($card.data('image'));
      $('#link').val($card.data('link'));
      $('#discount').val($card.data('discount'));

      $('#selectedBookBox').html(`
        <strong>${$card.data('title')}</strong><br>
        ${$card.data('author')}<br>
        ${$card.data('publisher')}
      `);
    });

    $('#requestForm').on('submit', function (e) {
      e.preventDefault();

      $.post('${ctx}/mypage/requests', $(this).serialize())
        .done(function (res) {
          alert(res.message || '희망도서 신청이 완료되었습니다.');
          location.reload();
        })
        .fail(function () {
          alert('희망도서 신청에 실패했습니다.');
        });
    });
  });
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>