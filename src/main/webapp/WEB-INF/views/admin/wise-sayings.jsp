<%-- /WEB-INF/views/admin/wise-sayings.jsp — 고전 문학 문구 관리 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="고전 문학 문구 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div style="margin-bottom:1.5rem;display:flex;align-items:center;justify-content:space-between">
  <div>
    <h1 style="font-size:1.375rem;font-weight:var(--fw-bold);margin-bottom:.25rem">고전 문학 문구 관리</h1>
    <p style="font-size:.875rem;color:var(--muted-fg)">홈 화면에 랜덤으로 표시되는 고전 문학 문구를 관리합니다.</p>
  </div>
  <button class="btn btn-primary" id="addWsBtn">+ 문구 추가</button>
</div>

<div class="admin-table-card">
  <div class="table-wrap">
    <table class="data-table">
      <thead>
        <tr>
          <th style="width:3rem">ID</th>
          <th>영문 문구</th>
          <th>한글 번역</th>
          <th>작품명</th>
          <th>저자</th>
          <th style="width:5rem">출판연도</th>
          <th style="width:5rem">국가</th>
          <th style="width:8rem">관리</th>
        </tr>
      </thead>
      <tbody>
        <c:choose>
          <c:when test="${not empty wiseSayings}">
            <c:forEach var="w" items="${wiseSayings}">
              <tr id="ws-row-${w.id}">
                <td style="color:var(--muted-fg)">${w.id}</td>
                <td style="max-width:16rem;white-space:normal;font-style:italic;font-size:.8125rem">${fn:escapeXml(w.english)}</td>
                <td style="max-width:14rem;white-space:normal;font-size:.8125rem">${fn:escapeXml(w.korean)}</td>
                <td>${fn:escapeXml(w.contentTitle)}</td>
                <td>${fn:escapeXml(w.authorName)}</td>
                <td style="color:var(--muted-fg)">${fn:escapeXml(w.publicationYear)}</td>
                <td style="color:var(--muted-fg)">${fn:escapeXml(w.country)}</td>
                <td>
                  <button class="btn btn-ghost btn-sm edit-ws-btn"
                    data-id="${w.id}"
                    data-english="${fn:escapeXml(w.english)}"
                    data-korean="${fn:escapeXml(w.korean)}"
                    data-author-name="${fn:escapeXml(w.authorName)}"
                    data-content-title="${fn:escapeXml(w.contentTitle)}"
                    data-publication-year="${fn:escapeXml(w.publicationYear)}"
                    data-country="${fn:escapeXml(w.country)}">수정</button>
                  <button class="btn btn-ghost btn-sm delete-ws-btn"
                    style="color:var(--destructive)"
                    data-id="${w.id}">삭제</button>
                </td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <tr><td colspan="8" style="text-align:center;padding:3rem;color:var(--muted-fg)">등록된 문구가 없습니다.</td></tr>
          </c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>
</div>

<%-- 추가/수정 모달 --%>
<div id="wsModal" style="display:none;position:fixed;inset:0;background:rgba(0,0,0,.45);z-index:1000;align-items:center;justify-content:center">
  <div style="background:#fff;border-radius:12px;width:min(580px,95vw);max-height:90vh;overflow-y:auto;padding:1.75rem">
    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:1.25rem">
      <h2 id="wsModalTitle" style="font-size:1.1rem;font-weight:var(--fw-bold)">문구 추가</h2>
      <button id="wsModalClose" style="background:none;border:none;cursor:pointer;font-size:1.25rem;color:var(--muted-fg)">&#10005;</button>
    </div>

    <div class="form-group" style="margin-bottom:1rem">
      <label class="form-label">영문 문구 <span style="color:var(--destructive)">*</span></label>
      <textarea id="fEnglish" class="form-input" rows="3" placeholder="원문 문구를 입력하세요" required></textarea>
    </div>
    <div class="form-group" style="margin-bottom:1rem">
      <label class="form-label">한글 번역 <span style="color:var(--destructive)">*</span></label>
      <textarea id="fKorean" class="form-input" rows="3" placeholder="한글 번역을 입력하세요" required></textarea>
    </div>
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:1rem;margin-bottom:1rem">
      <div class="form-group">
        <label class="form-label">작품명 <span style="color:var(--destructive)">*</span></label>
        <input type="text" id="fContentTitle" class="form-input" placeholder="예: 어린 왕자" required>
      </div>
      <div class="form-group">
        <label class="form-label">저자 <span style="color:var(--destructive)">*</span></label>
        <input type="text" id="fAuthorName" class="form-input" placeholder="예: 생텍쥐페리" required>
      </div>
    </div>
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:1rem;margin-bottom:1.25rem">
      <div class="form-group">
        <label class="form-label">출판연도</label>
        <input type="text" id="fPublicationYear" class="form-input" placeholder="예: 1943">
      </div>
      <div class="form-group">
        <label class="form-label">국가</label>
        <input type="text" id="fCountry" class="form-input" placeholder="예: 프랑스">
      </div>
    </div>

    <div style="display:flex;justify-content:flex-end;gap:.5rem">
      <button class="btn btn-outline" id="wsCancelBtn">취소</button>
      <button class="btn btn-primary" id="wsSaveBtn">저장</button>
    </div>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
$(function () {
  var editId = null;

  function openModal(id) {
    editId = id || null;
    $('#wsModalTitle').text(editId ? '문구 수정' : '문구 추가');
    $('#wsSaveBtn').prop('disabled', false).text('저장');
    if (!editId) {
      $('#fEnglish, #fKorean, #fContentTitle, #fAuthorName, #fPublicationYear, #fCountry').val('');
    }
    $('#wsModal').css('display', 'flex');
  }

  function closeModal() {
    $('#wsModal').hide();
  }

  // 추가 버튼
  $('#addWsBtn').on('click', function () {
    openModal(null);
  });

  // 수정 버튼 (data 속성으로 값 주입)
  $(document).on('click', '.edit-ws-btn', function () {
    var $btn = $(this);
    openModal($btn.attr('data-id'));
    // attr()로 읽으면 브라우저가 HTML 엔티티를 디코딩해줌
    $('#fEnglish').val($btn.attr('data-english'));
    $('#fKorean').val($btn.attr('data-korean'));
    $('#fAuthorName').val($btn.attr('data-author-name'));
    $('#fContentTitle').val($btn.attr('data-content-title'));
    $('#fPublicationYear').val($btn.attr('data-publication-year'));
    $('#fCountry').val($btn.attr('data-country'));
  });

  // 삭제 버튼
  $(document).on('click', '.delete-ws-btn', function () {
    var id = $(this).attr('data-id');
    if (!confirm('이 문구를 삭제하시겠습니까?')) return;
    $.ajax({ url: '${ctx}/admin/wise-sayings/' + id, method: 'DELETE' })
      .done(function () {
        Toast.success('삭제되었습니다.');
        $('#ws-row-' + id).remove();
      })
      .fail(function () { Toast.error('삭제에 실패했습니다.'); });
  });

  // 저장
  $('#wsSaveBtn').on('click', function () {
    var english = $('#fEnglish').val().trim();
    var korean  = $('#fKorean').val().trim();
    if (!english) { Toast.error('영문 문구를 입력하세요.'); return; }
    if (!korean)  { Toast.error('한글 번역을 입력하세요.'); return; }

    var data = {
      english: english,
      korean: korean,
      authorName: $('#fAuthorName').val().trim(),
      contentTitle: $('#fContentTitle').val().trim(),
      publicationYear: $('#fPublicationYear').val().trim(),
      country: $('#fCountry').val().trim()
    };

    var url    = '${ctx}/admin/wise-sayings';
    var method = 'POST';
    if (editId) { url += '/' + editId; method = 'PUT'; }

    $('#wsSaveBtn').prop('disabled', true).text('저장 중...');
    $.ajax({ url: url, method: method, contentType: 'application/json', data: JSON.stringify(data) })
      .done(function () {
        Toast.success('저장되었습니다.');
        setTimeout(function () { location.reload(); }, 600);
      })
      .fail(function () {
        Toast.error('저장에 실패했습니다.');
        $('#wsSaveBtn').prop('disabled', false).text('저장');
      });
  });

  // 닫기
  $('#wsModalClose, #wsCancelBtn').on('click', closeModal);
  $(document).on('click', '#wsModal', function (e) {
    if (e.target === this) closeModal();
  });
});
</script>

<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>