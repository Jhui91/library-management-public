<%-- /WEB-INF/views/admin/books.jsp — 도서 관리 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="도서 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>

<div class="admin-table-card">
  <div class="admin-table-header">
    <span class="admin-table-title">도서 목록</span>
    <button class="btn btn-primary btn-sm" data-modal-open="bookAddModal">+ 도서 등록</button>
  </div>

  <div class="admin-toolbar">
    <select class="form-select" style="width:7rem" id="statusFilter" onchange="applyFilter()">
      <option value="">전체 상태</option>
    <option value="available" ${param.status eq 'available' ? 'selected':''}>대출 가능</option>
<option value="borrowed"  ${param.status eq 'borrowed'  ? 'selected':''}>대출 중</option>
<option value="lost"      ${param.status eq 'lost'      ? 'selected':''}>분실</option>
<option value="reserved"  ${param.status eq 'reserved'  ? 'selected':''}>예약 중</option>
<option value="damaged"   ${param.status eq 'damaged'   ? 'selected':''}>파손</option>
    </select>
    <input type="text" class="form-input admin-search-input" id="searchInput"
           placeholder="제목·저자·ISBN 검색" value="${fn:escapeXml(param.q)}">
    <button class="btn btn-secondary btn-sm" onclick="applyFilter()">검색</button>
  </div>

  <div class="table-wrap">
    <table class="data-table">
      <thead>
        <tr><th>표지</th><th>제목</th><th>저자</th><th>발행처</th><th>상태</th><th>청구기호</th><th>관리</th></tr>
      </thead>
      <tbody>
        <c:choose>
          <c:when test="${not empty bookList}">
            <c:forEach var="b" items="${bookList}">
              <tr>
                <td class="td-cover">
                  <c:choose>
                    <c:when test="${not empty b.image}"><img src="${fn:escapeXml(b.image)}" alt=""></c:when>
                    <c:otherwise><div class="img-ph img-ph-cover" style="width:2.5rem;height:3.25rem;border-radius:var(--radius-sm)" aria-hidden="true"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/></svg></div></c:otherwise>
                  </c:choose>
                </td>
                <td><a href="${ctx}/book/${b.bookId}/view" style="color:var(--primary)" target="_blank">${fn:escapeXml(b.title)}</a></td>
                <td>${fn:escapeXml(b.author)}</td>
                <td style="color:var(--muted-fg)">${fn:escapeXml(b.publisher)}</td>
                <td>
                  <c:choose>
                   <c:when test="${b.status eq 'available'}"><span class="badge badge-available">대출 가능</span></c:when>
<c:when test="${b.status eq 'borrowed'}"><span class="badge badge-borrowed">대출 중</span></c:when>
<c:when test="${b.status eq 'reserved'}"><span class="badge badge-secondary">예약 중</span></c:when>
<c:when test="${b.status eq 'lost'}"><span class="badge badge-danger">분실</span></c:when>
<c:when test="${b.status eq 'damaged'}"><span class="badge badge-danger">파손</span></c:when>
                    <c:otherwise><span class="badge badge-secondary">${b.status}</span></c:otherwise>
                  </c:choose>
                </td>
                <td><code style="font-size:.8125rem">${fn:escapeXml(b.callNumber)}</code></td>
                <td>
                  <div style="display:flex;gap:.375rem">
                    <button class="btn btn-outline btn-xs" onclick="editBook('${b.bookId}')">수정</button>
                    <button class="btn btn-ghost btn-xs" style="color:var(--destructive)" onclick="deleteBook('${b.bookId}')">삭제</button>
                  </div>
                </td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <tr><td colspan="7" style="text-align:center;padding:3rem;color:var(--muted-fg)">도서가 없습니다.</td></tr>
          </c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>
  <c:if test="${totalPages > 1}">
    <div style="padding:1rem;display:flex;justify-content:center">
      <nav class="pagination" style="margin-top:0">
        <c:forEach begin="1" end="${totalPages}" var="p">
          <a href="?q=${fn:escapeXml(param.q)}&status=${param.status}&page=${p}"
             class="page-btn ${p eq currentPage ? 'active':''}">${p}</a>
        </c:forEach>
      </nav>
    </div>
  </c:if>
</div>

<%-- 도서 등록 모달 --%>
<div class="modal-backdrop" id="bookAddModal" style="display:none">
  <div class="modal" style="max-width:32rem">
    <div class="modal-header"><h3 class="modal-title">도서 등록</h3><button class="modal-close" data-modal-close>✕</button></div>
    <form action="${ctx}/admin/books" method="post">
      <div class="modal-body" style="display:flex;flex-direction:column;gap:.875rem">
        <div class="form-group" style="margin:0"><label class="form-label">제목 <span class="form-required">*</span></label><input type="text" name="title" class="form-input" required></div>
        <div class="form-group" style="margin:0"><label class="form-label">저자 <span class="form-required">*</span></label><input type="text" name="author" class="form-input" required></div>
        <div style="display:grid;grid-template-columns:1fr 1fr;gap:.625rem">
          <div class="form-group" style="margin:0"><label class="form-label">발행처</label><input type="text" name="publisher" class="form-input"></div>
          <div class="form-group" style="margin:0"><label class="form-label">ISBN</label><input type="text" name="isbn" class="form-input"></div>
        </div>
        <div style="display:grid;grid-template-columns:1fr 1fr;gap:.625rem">
          <div class="form-group" style="margin:0"><label class="form-label">발행년도</label><input type="number" name="pubdate" class="form-input" min="1900" max="2099"></div>
          <div class="form-group" style="margin:0"><label class="form-label">청구기호</label><input type="text" name="callNumber" class="form-input"></div>
        </div>
          <div class="form-group" style="margin:0"><label class="form-label">표지 이미지 URL</label><input type="url" name="image" class="form-input" placeholder="https://..."></div>
      <div class="form-group" style="margin:0">
  <label class="form-label">소장처</label>
  <input type="text" name="location" class="form-input">
</div>

<div class="form-group" style="margin:0">
  <label class="form-label">카테고리</label>
  <input type="text" name="category" class="form-input">
</div>

<div class="form-group" style="margin:0">
  <label class="form-label">설명</label>
  <textarea name="description" class="form-input" rows="4"></textarea>
</div>
      <div class="modal-footer">
        <button type="button" class="btn btn-ghost" data-modal-close>취소</button>
        <button type="submit" class="btn btn-primary">등록</button>
      </div>
      </div>
    </form>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
function applyFilter() {
  var url = new URL(location.href);
  url.searchParams.set('q', $('#searchInput').val());
  url.searchParams.set('status', $('#statusFilter').val());
  url.searchParams.set('page', '1');
  location.href = url;
}
function deleteBook(id) {
  if (!confirm('정말 삭제하시겠습니까?')) return;
  $.ajax({ url: '${ctx}/admin/books/' + id, type: 'DELETE' })
    .done(function() { Toast.success('삭제되었습니다.'); location.reload(); })
    .fail(function() { Toast.error('삭제에 실패했습니다.'); });
}
function editBook(id) { location.href = '${ctx}/admin/books/' + id + '/edit'; }
$('#searchInput').on('keydown', function(e){ if(e.key==='Enter') applyFilter(); });
</script>
<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
