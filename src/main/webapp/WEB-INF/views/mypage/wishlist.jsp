<%-- /WEB-INF/views/mypage/wishlist.jsp — 관심도서 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="관심도서" scope="request"/>
<c:set var="pageCss"   value="mypage.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<%--<c:if test="${empty sessionScope.loginUser}"><c:redirect url="/login"/></c:if>--%>

<div class="my-layout">
  <%@ include file="/WEB-INF/views/mypage/_sidebar.jsp" %>
  <div class="my-content">

    <div style="margin-bottom:1.25rem;display:flex;align-items:center;justify-content:space-between">
      <div>
        <h2 style="font-size:1.5rem;font-weight:var(--fw-bold)">관심도서</h2>
        <p style="font-size:.875rem;color:var(--muted-fg);margin-top:.25rem">담아둔 도서 ${not empty wishList ? wishList.size() : 0}권</p>
      </div>
      <c:if test="${not empty wishList}">
        <button class="btn btn-ghost btn-sm" onclick="if(confirm('전체 삭제?')) clearAll()">전체 삭제</button>
      </c:if>
    </div>

    <c:choose>
      <c:when test="${not empty wishList}">
        <div class="wish-grid">
          <c:forEach var="wish" items="${wishList}">
            <div class="wish-item">
              <div class="wish-cover">
                <a href="${ctx}/book/${wish.bookId}">
                  <c:choose>
                    <c:when test="${not empty wish.image}">
                      <img src="${fn:escapeXml(wish.image)}" alt="${fn:escapeXml(wish.bookTitle)}" loading="lazy" style="width:100%;height:100%;object-fit:cover">
                    </c:when>
                    <c:otherwise>
                      <div class="img-ph img-ph-cover img-ph-lg" aria-hidden="true">
                        <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg>
                        <span>표지 없음</span>
                      </div>
                    </c:otherwise>
                  </c:choose>
                </a>
                <button class="wish-remove-btn" onclick="removeWish('${wish.bookId}', this)" title="삭제">✕</button>
              </div>
              <p class="wish-title">${fn:escapeXml(wish.bookTitle)}</p>
              <p class="wish-author">${fn:escapeXml(wish.author)}</p>
              <div class="wish-actions">
                <c:choose>
                  <c:when test="${wish.status eq 'AVAILABLE'}">
                    <button class="btn btn-primary" style="flex:1;font-size:.75rem;padding:.3125rem .5rem"
                            onclick="location.href='${ctx}/book/${wish.bookId}'">대출 신청</button>
                  </c:when>
                  <c:otherwise>
                    <button class="btn btn-secondary" style="flex:1;font-size:.75rem;padding:.3125rem .5rem"
                            onclick="location.href='${ctx}/book/${wish.bookId}'">예약 신청</button>
                  </c:otherwise>
                </c:choose>
              </div>
            </div>
          </c:forEach>
        </div>
      </c:when>
      <c:otherwise>
        <div class="empty-state">
          <div class="empty-icon"><svg width="32" height="32" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"/></svg></div>
          <p class="empty-title">관심도서가 없습니다</p>
          <p class="empty-desc">도서 상세 페이지에서 하트 아이콘을 눌러 담아보세요</p>
          <a href="${ctx}/search" class="btn btn-primary">도서 검색하기</a>
        </div>
      </c:otherwise>
    </c:choose>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
function removeWish(bookId, btn) {
  $.ajax({ url: '${ctx}/mypage/wishlist/' + bookId, type: 'DELETE' })
    .done(function() {
      $(btn).closest('.wish-item').fadeOut(300, function(){ $(this).remove(); });
      Toast.success('관심도서에서 제거했습니다.');
    })
    .fail(function() { Toast.error('처리에 실패했습니다.'); });
}
function clearAll() {
  $.ajax({ url: '${ctx}/mypage/wishlist', type: 'DELETE' })
    .done(function() { Toast.success('전체 삭제되었습니다.'); setTimeout(()=>location.reload(), 800); })
    .fail(function() { Toast.error('처리에 실패했습니다.'); });
}
</script>
<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
