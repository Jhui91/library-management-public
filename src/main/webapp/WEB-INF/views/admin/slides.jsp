<%-- /WEB-INF/views/admin/slides.jsp — 슬라이드 관리 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="슬라이드 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div style="margin-bottom:1.5rem;display:flex;align-items:center;justify-content:space-between">
  <div>
    <h1 style="font-size:1.375rem;font-weight:var(--fw-bold);margin-bottom:.25rem">슬라이드 관리</h1>
    <p style="font-size:.875rem;color:var(--muted-fg)">홈 화면 슬라이드를 등록·수정·삭제합니다. 최대 4개 활성화 가능합니다.</p>
  </div>
  <button class="btn btn-primary" id="addSlideBtn">+ 슬라이드 추가</button>
</div>

<div class="admin-table-card">
  <div class="table-wrap">
    <table class="data-table">
      <thead>
        <tr>
          <th style="width:3rem">순서</th>
          <th>소제목</th>
          <th>제목</th>
          <th>설명</th>
          <th style="width:6rem">테마</th>
          <th style="width:5rem">상태</th>
          <th style="width:8rem">관리</th>
        </tr>
      </thead>
      <tbody>
        <c:choose>
          <c:when test="${not empty slides}">
            <c:forEach var="s" items="${slides}">
              <tr id="slide-row-${s.slideId}">
                <td style="text-align:center">${s.sortOrder}</td>
                <td>${fn:escapeXml(s.subtitle)}</td>
                <td style="white-space:pre-line">${fn:escapeXml(s.title)}</td>
                <td style="max-width:18rem;white-space:normal;font-size:.8125rem;color:var(--muted-fg)">${fn:escapeXml(s.description)}</td>
                <td>
                  <span class="slide-theme-dot theme-${s.bgIndex}"
                    style="display:inline-block;width:14px;height:14px;border-radius:50%;vertical-align:middle;margin-right:.3rem"></span>
                  테마 ${s.bgIndex}
                </td>
                <td>
                  <c:choose>
                    <c:when test="${s.isActive eq 1}"><span class="badge badge-available">활성</span></c:when>
                    <c:otherwise><span class="badge badge-outline">비활성</span></c:otherwise>
                  </c:choose>
                </td>
                <td>
                  <button class="btn btn-ghost btn-sm edit-slide-btn"
                    data-id="${s.slideId}"
                    data-subtitle="${fn:escapeXml(s.subtitle)}"
                    data-title="${fn:escapeXml(s.title)}"
                    data-description="${fn:escapeXml(s.description)}"
                    data-image-url="${fn:escapeXml(s.imageUrl)}"
                    data-bg-index="${s.bgIndex}"
                    data-sort-order="${s.sortOrder}"
                    data-is-active="${s.isActive}">수정</button>
                  <button class="btn btn-ghost btn-sm delete-slide-btn"
                    style="color:var(--destructive)"
                    data-id="${s.slideId}">삭제</button>
                </td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <tr><td colspan="7" style="text-align:center;padding:3rem;color:var(--muted-fg)">등록된 슬라이드가 없습니다.</td></tr>
          </c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>
</div>

<%-- 테마 색상 미리보기 CSS --%>
<style>
.theme-1 { background: linear-gradient(135deg, #312e81, #831843); }
.theme-2 { background: linear-gradient(135deg, #1e3a8a, #164e63); }
.theme-3 { background: linear-gradient(135deg, #065f46, #0f766e); }
.theme-4 { background: linear-gradient(135deg, #78350f, #7c3aed); }
</style>

<%-- 추가/수정 모달 --%>
<div id="slideModal" style="display:none;position:fixed;inset:0;background:rgba(0,0,0,.45);z-index:1000;align-items:center;justify-content:center">
  <div style="background:#fff;border-radius:12px;width:min(560px,95vw);max-height:90vh;overflow-y:auto;padding:1.75rem">
    <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:1.25rem">
      <h2 id="slideModalTitle" style="font-size:1.1rem;font-weight:var(--fw-bold)">슬라이드 추가</h2>
      <button id="slideModalClose" style="background:none;border:none;cursor:pointer;font-size:1.25rem;color:var(--muted-fg)">&#10005;</button>
    </div>

    <div class="form-group" style="margin-bottom:1rem">
      <label class="form-label">소제목 <span style="color:var(--muted-fg);font-size:.8rem">(선택)</span></label>
      <input type="text" id="fSubtitle" class="form-input" placeholder="예: 해설이 있는 K-컬처">
    </div>
    <div class="form-group" style="margin-bottom:1rem">
      <label class="form-label">제목 <span style="color:var(--destructive)">*</span></label>
      <textarea id="fTitle" class="form-input" rows="2" placeholder="줄바꿈은 Enter로 입력"></textarea>
    </div>
    <div class="form-group" style="margin-bottom:1rem">
      <label class="form-label">설명 <span style="color:var(--muted-fg);font-size:.8rem">(선택)</span></label>
      <textarea id="fDescription" class="form-input" rows="2" placeholder="슬라이드 하단 설명 문구"></textarea>
    </div>
    <div class="form-group" style="margin-bottom:1rem">
      <label class="form-label">배경 이미지 URL <span style="color:var(--muted-fg);font-size:.8rem">(선택)</span></label>
      <input type="text" id="fImageUrl" class="form-input" placeholder="https://...">
    </div>
    <div style="display:grid;grid-template-columns:1fr 1fr;gap:1rem;margin-bottom:1rem">
      <div class="form-group">
        <label class="form-label">색상 테마</label>
        <select id="fBgIndex" class="form-select">
          <option value="1">테마 1 (보라-자주)</option>
          <option value="2">테마 2 (파랑-청록)</option>
          <option value="3">테마 3 (초록-민트)</option>
          <option value="4">테마 4 (황토-보라)</option>
        </select>
      </div>
      <div class="form-group">
        <label class="form-label">순서</label>
        <input type="number" id="fSortOrder" class="form-input" value="0" min="0" max="99">
      </div>
    </div>
    <div class="form-group" style="margin-bottom:1.25rem">
      <label class="form-label">활성 여부</label>
      <select id="fIsActive" class="form-select">
        <option value="1">활성</option>
        <option value="0">비활성</option>
      </select>
    </div>

    <div style="display:flex;justify-content:flex-end;gap:.5rem">
      <button class="btn btn-outline" id="slideCancelBtn">취소</button>
      <button class="btn btn-primary" id="slideSaveBtn">저장</button>
    </div>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
$(function () {
  var editId = null;

  function openModal(id) {
    editId = id || null;
    $('#slideModalTitle').text(editId ? '슬라이드 수정' : '슬라이드 추가');
    $('#slideSaveBtn').prop('disabled', false).text('저장');
    if (!editId) {
      $('#fSubtitle, #fTitle, #fDescription, #fImageUrl').val('');
      $('#fBgIndex').val('1');
      $('#fSortOrder').val('0');
      $('#fIsActive').val('1');
    }
    $('#slideModal').css('display', 'flex');
  }

  function closeModal() {
    $('#slideModal').hide();
  }

  // 추가 버튼
  $('#addSlideBtn').on('click', function () {
    openModal(null);
  });

  // 수정 버튼
  $(document).on('click', '.edit-slide-btn', function () {
    var $btn = $(this);
    openModal($btn.attr('data-id'));
    $('#fSubtitle').val($btn.attr('data-subtitle'));
    $('#fTitle').val($btn.attr('data-title'));
    $('#fDescription').val($btn.attr('data-description'));
    $('#fImageUrl').val($btn.attr('data-image-url'));
    $('#fBgIndex').val($btn.attr('data-bg-index'));
    $('#fSortOrder').val($btn.attr('data-sort-order'));
    $('#fIsActive').val($btn.attr('data-is-active'));
  });

  // 삭제 버튼
  $(document).on('click', '.delete-slide-btn', function () {
    var id = $(this).attr('data-id');
    if (!confirm('이 슬라이드를 삭제하시겠습니까?')) return;
    $.ajax({ url: '${ctx}/admin/slides/' + id, method: 'DELETE' })
      .done(function () {
        Toast.success('삭제되었습니다.');
        $('#slide-row-' + id).remove();
      })
      .fail(function () { Toast.error('삭제에 실패했습니다.'); });
  });

  // 저장
  $('#slideSaveBtn').on('click', function () {
    var title = $('#fTitle').val().trim();
    if (!title) { Toast.error('제목을 입력하세요.'); return; }

    var data = {
      subtitle: $('#fSubtitle').val().trim(),
      title: title,
      description: $('#fDescription').val().trim(),
      imageUrl: $('#fImageUrl').val().trim(),
      bgIndex: parseInt($('#fBgIndex').val()),
      sortOrder: parseInt($('#fSortOrder').val()) || 0,
      isActive: parseInt($('#fIsActive').val())
    };

    var url    = '${ctx}/admin/slides';
    var method = 'POST';
    if (editId) { url += '/' + editId; method = 'PUT'; }

    $('#slideSaveBtn').prop('disabled', true).text('저장 중...');
    $.ajax({ url: url, method: method, contentType: 'application/json', data: JSON.stringify(data) })
      .done(function () {
        Toast.success('저장되었습니다.');
        setTimeout(function () { location.reload(); }, 600);
      })
      .fail(function (xhr) {
        var msg = (xhr.responseJSON && xhr.responseJSON.message) ? xhr.responseJSON.message : '저장에 실패했습니다.';
        Toast.error(msg);
        $('#slideSaveBtn').prop('disabled', false).text('저장');
      });
  });

  // 닫기
  $('#slideModalClose, #slideCancelBtn').on('click', closeModal);
  $(document).on('click', '#slideModal', function (e) {
    if (e.target === this) closeModal();
  });
});
</script>

<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>