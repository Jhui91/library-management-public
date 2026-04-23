<%-- /WEB-INF/views/admin/books.jsp — 도서 관리 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="도서 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>

<div class="admin-table-card">
  <div class="admin-table-header">
    <div style="display:flex;align-items:center;justify-content:space-between;width:100%">
        <span class="admin-table-title">도서 목록</span>
        <a href="${ctx}/admin/books/new" class="btn btn-primary btn-sm">+ 도서 등록</a>
    </div>
    <div style="display:flex;gap:.5rem;align-items:center;justify-content:flex-end;width:100%">
      <a href="${ctx}/admin/excel/books" class="btn btn-secondary btn-sm">도서 엑셀 다운로드</a>
      <button class="btn btn-outline btn-sm" onclick="toggleBookImport()">도서 엑셀 업로드</button>
    </div>
  </div>

  <div id="bookImportForm" style="display:none;align-items:center;gap:.5rem;padding:.75rem 1rem;background:var(--surface-alt,#f8f9fa);border-radius:.5rem;margin:.5rem 1rem">
    <span style="font-size:.875rem;font-weight:var(--fw-medium)">도서 엑셀 업로드</span>
    <input type="file" id="bookFile" accept=".xlsx" class="form-input" style="max-width:260px">
    <button class="btn btn-primary btn-sm" onclick="importExcel('books')">가져오기</button>
  </div>

  <div id="bookExcelGuide"
     style="display:none;margin:.25rem 1rem .75rem;padding:.875rem 1rem;
            background:var(--surface-alt,#f8f9fa);border-radius:.5rem;
            font-size:.8125rem;line-height:1.6;color:var(--fg)">
    <div style="font-weight:var(--fw-medium);margin-bottom:.5rem">
        <h3>도서 엑셀 업로드 안내</h3>
    </div>
    <table style="width:100%;border-collapse:collapse;font-size:.8rem">
        <thead>
            <tr style="background:var(--surface,#eee)">
                <th style="padding:.35rem .6rem;border:1px solid var(--border,#ddd);text-align:left">컬럼</th>
                <th style="padding:.35rem .6rem;border:1px solid var(--border,#ddd);text-align:center;width:5rem">수정 가능</th>
                <th style="padding:.35rem .6rem;border:1px solid var(--border,#ddd);text-align:left">수정 시 발생하는 일</th>
            </tr>
        </thead>
        <tbody>
            <tr>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">book_id</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">X</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);color:var(--muted-fg)">식별자 — 변경 불가 (수정해도 무시됨)</td>
            </tr>
            <tr>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">제목 / 저자 / 출판사</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">O</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">도서 기본 정보가 즉시 반영됩니다.</td>
            </tr>
            <tr>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">카테고리</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">O</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">도서 분류가 변경됩니다. 드롭다운 목록 외 값도 허용되나 검색 필터에서 누락될 수 있습니다.</td>
            </tr>
            <tr>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">청구기호 / 위치</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">O</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">서가 위치 정보가 변경됩니다.</td>
            </tr>
            <tr>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">image / link / 설명</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">O</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">도서 상세 페이지에 즉시 반영됩니다.</td>
            </tr>
            <tr>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">자료유형</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">O</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">book / ebook / magazine / av / etc 중 하나만 허용됩니다.</td>
            </tr>
            <tr>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">총권수</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">O</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">
                    <span style="color:#b45309;font-weight:500">⚠ 대출 가능 권수(available_copies)는 자동으로 변경되지 않습니다.</span>
                    <br>총 권수만 바뀌므로, 실물 입고 후 관리 화면에서 대출 가능 권수를 별도로 조정해야 합니다.
                </td>
            </tr>
            <tr style="background:var(--surface,#f3f3f3)">
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">상태 (status)</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">X</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);color:var(--muted-fg)">대출·예약 트랜잭션으로 자동 관리 — 엑셀 업로드 시 무시됩니다.</td>
            </tr>
            <tr style="background:var(--surface,#f3f3f3)">
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">대출가능권수 / 대출횟수</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">X</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);color:var(--muted-fg)">시스템이 자동 관리 — 엑셀 업로드 시 무시됩니다.</td>
            </tr>
            <tr style="background:var(--surface,#f3f3f3)">
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd)">삭제여부 / 등록일</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);text-align:center">X</td>
                <td style="padding:.3rem .6rem;border:1px solid var(--border,#ddd);color:var(--muted-fg)">변경 불가 — 엑셀 업로드 시 무시됩니다.</td>
            </tr>
        </tbody>
    </table>
    <div style="margin-top:.6rem;color:var(--muted-fg);font-size:.775rem">
        * 컬럼은 엑셀에 표시되지만 업로드 시 반영되지 않습니다. &nbsp;|&nbsp;
        * book_id(A열) 기준으로 해당 도서를 찾아 업데이트합니다.
    </div>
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
        <tr><th>표지</th><th>제목</th><th>저자</th><th>발행처</th><th>상태</th><th>청구기호</th><th colspan="2">관리</th></tr>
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
                <td style="padding-right: 0;">
                   <div style="display:flex;gap:.375rem;align-items:center;flex-wrap:wrap;">
                    <select class="form-select" style="width:6.5rem;font-size:.8rem;padding:.25rem .4rem;" id="statusSel-${b.bookId}">
                      <option value="available" ${b.status eq 'available' ? 'selected':''}>대출 가능</option>
                      <option value="borrowed"  ${b.status eq 'borrowed'  ? 'selected':''}>대출 중</option>
                      <option value="reserved"  ${b.status eq 'reserved'  ? 'selected':''}>예약 중</option>
                      <option value="lost"      ${b.status eq 'lost'      ? 'selected':''}>분실</option>
                      <option value="damaged"   ${b.status eq 'damaged'   ? 'selected':''}>파손</option>
                    </select>
                    <button class="btn btn-secondary btn-xs" onclick="changeStatus('${b.bookId}')">변경</button>
                  </div>
                </td>
                <td style="padding-left: 0;">
                  <div style="display:flex;gap:.375rem;align-items:center;flex-wrap:wrap;">
                    <button class="btn btn-outline btn-xs" onclick="editBook('${b.bookId}')">수정</button>
                    <button class="btn btn-outline btn-xs" style="color:var(--destructive)" onclick="deleteBook('${b.bookId}')">삭제</button>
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
function changeStatus(id) {
  var status = $('#statusSel-' + id).val();
  $.post('${ctx}/admin/books/' + id + '/status', { status: status })
    .done(function () { Toast.success('상태가 변경되었습니다.'); location.reload(); })
    .fail(function () { Toast.error('상태 변경에 실패했습니다.'); });
}

function importExcel(type) {
  var fileInput = document.getElementById(type === 'books' ? 'bookFile' : 'userFile');
  if (!fileInput.files.length) { Toast.error('파일을 선택해주세요.'); return; }
  var fd = new FormData();
  fd.append('file', fileInput.files[0]);
  $.ajax({
    url: '${ctx}/admin/excel/import/' + type,
    method: 'POST',
    data: fd,
    processData: false,
    contentType: false
  }).done(function(res) {
    if (res.success) { Toast.success(res.message); location.reload(); }
    else { Toast.error(res.message); }
  }).fail(function() { Toast.error('업로드에 실패했습니다.'); });
}

function toggleBookImport() {
    var form  = document.getElementById('bookImportForm');
    var guide = document.getElementById('bookExcelGuide');
    var show  = form.style.display === 'none' ? 'flex' : 'none';
    form.style.display  = show;
    guide.style.display = show === 'flex' ? 'block' : 'none';
}

$('#searchInput').on('keydown', function(e){ if(e.key==='Enter') applyFilter(); });
</script>
<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>