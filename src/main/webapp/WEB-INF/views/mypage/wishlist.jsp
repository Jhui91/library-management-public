<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="관심도서" scope="request"/>
<c:set var="pageCss" value="mypage.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="my-layout">
<%@ include file="/WEB-INF/views/mypage/_sidebar.jsp" %>
<div class="my-content">
  <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:1rem;">
    <h1>관심도서</h1>
    <button id="deleteAllWishBtn" style="padding:.6rem 1rem;">전체 삭제</button>
  </div>

  <c:choose>
    <c:when test="${not empty wishList}">
      <div style="display:grid; grid-template-columns:repeat(auto-fill, minmax(220px, 1fr)); gap:1rem;">
        <c:forEach var="book" items="${wishList}">
          <div style="border:1px solid #ddd; border-radius:12px; padding:1rem; position:relative;">
            <button type="button"
                    class="deleteWishBtn"
                    data-book-id="${book.bookId}"
                    title="관심도서 취소"
                    style="position:absolute; top:.6rem; right:.6rem; z-index:10;
                           border:none; background:rgba(255,255,255,.85); border-radius:50%;
                           width:2rem; height:2rem; display:flex; align-items:center; justify-content:center;
                           cursor:pointer; box-shadow:0 1px 4px rgba(0,0,0,.15); padding:0;">
              <svg width="14" height="14" viewBox="0 0 24 24"
                   fill="#e11d48" stroke="#e11d48" stroke-width="2"
                   stroke-linecap="round" stroke-linejoin="round">
                <path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"/>
              </svg>
            </button>

            <a href="${ctx}/book/${book.bookId}/view" style="text-decoration:none; color:inherit;">
              <c:choose>
                <c:when test="${not empty book.image}">
                  <img src="${fn:escapeXml(book.image)}" alt="${fn:escapeXml(book.title)}"
                       style="width:100%; height:220px; object-fit:cover; border-radius:8px;">
                </c:when>
                <c:otherwise>
                  <div style="width:100%; height:220px; background:#f3f3f3; border-radius:8px; display:flex; align-items:center; justify-content:center;">
                    표지 없음
                  </div>
                </c:otherwise>
              </c:choose>

              <h3 style="margin:1rem 0 .4rem 0;">${fn:escapeXml(book.title)}</h3>
              <p style="margin:0 0 .4rem 0; color:#666;">${fn:escapeXml(book.author)}</p>
              <p style="margin:0;">
                <span style="display:inline-block; padding:.25rem .5rem; border-radius:999px; background:#eef;">
                  ${book.status}
                </span>
              </p>
            </a>
          </div>
        </c:forEach>
      </div>
    </c:when>
    <c:otherwise>
      <div style="padding:1rem; border:1px solid #eee; border-radius:12px; color:#777;">
        관심도서가 없습니다.
      </div>
    </c:otherwise>
  </c:choose>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
  $(function () {
    $('.deleteWishBtn').on('click', function (e) {
      e.preventDefault();
      const bookId = $(this).data('book-id');

      $.ajax({
        url: '${ctx}/mypage/wishlist/' + bookId,
        type: 'DELETE'
      }).done(function (res) {
        alert(res.message || '삭제되었습니다.');
        location.reload();
      }).fail(function () {
        alert('삭제에 실패했습니다.');
      });
    });

    $('#deleteAllWishBtn').on('click', function () {
      $.ajax({
        url: '${ctx}/mypage/wishlist',
        type: 'DELETE'
      }).done(function (res) {
        alert(res.message || '전체 삭제되었습니다.');
        location.reload();
      }).fail(function () {
        alert('전체 삭제에 실패했습니다.');
      });
    });
  });
</script>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>