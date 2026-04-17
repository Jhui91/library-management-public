<%-- /WEB-INF/views/admin/events.jsp — 행사 관리 (모달 등록/수정) --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="행사 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>

<div class="admin-table-card">
  <div class="admin-table-header">
    <span class="admin-table-title">행사 목록</span>
    <button class="btn btn-primary btn-sm" onclick="openAddModal()">+ 행사 등록</button>
  </div>

  <div class="admin-toolbar">
    <select class="form-select" style="width:7rem" id="activeFilter" onchange="applyFilter()">
      <option value=""  ${empty param.isActive              ? 'selected':''}>전체</option>
      <option value="1" ${param.isActive eq '1' ? 'selected':''}>활성</option>
      <option value="0" ${param.isActive eq '0' ? 'selected':''}>비활성</option>
    </select>
    <input type="text" class="form-input admin-search-input" id="searchInput"
           placeholder="행사명 검색" value="${fn:escapeXml(param.q)}">
    <button class="btn btn-secondary btn-sm" onclick="applyFilter()">검색</button>
    <span style="margin-left:auto;font-size:.875rem;color:var(--muted-fg)">
      총 <strong>${totalCount}</strong>건
    </span>
  </div>

  <div class="table-wrap">
    <table class="data-table">
      <thead>
        <tr>
          <th style="width:5rem">포스터</th>
          <th>제목</th>
          <th style="width:7rem">시작일</th>
          <th style="width:7rem">종료일</th>
          <th style="width:5rem">정원</th>
          <th style="width:5rem">조회수</th>
          <th style="width:5rem">상태</th>
          <th style="width:8rem">관리</th>
        </tr>
      </thead>
      <tbody>
        <c:choose>
          <c:when test="${not empty eventList}">
            <c:forEach var="ev" items="${eventList}">
              <tr id="ev-row-${ev.eventId}">
                <td>
                  <div style="width:4rem;height:2.75rem;border-radius:var(--radius-sm);overflow:hidden;background:var(--secondary)">
                    <c:choose>
                      <c:when test="${not empty ev.posterImage}">
                        <img src="${ctx}/upload/${fn:escapeXml(ev.posterImage)}" alt=""
                             style="width:100%;height:100%;object-fit:cover">
                      </c:when>
                      <c:otherwise>
                        <div style="width:100%;height:100%;display:flex;align-items:center;justify-content:center">
                          <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="var(--muted-fg)" stroke-width="1.5">
                            <rect x="3" y="4" width="18" height="18" rx="2"/>
                            <line x1="16" y1="2" x2="16" y2="6"/>
                            <line x1="8"  y1="2" x2="8"  y2="6"/>
                            <line x1="3"  y1="10" x2="21" y2="10"/>
                          </svg>
                        </div>
                      </c:otherwise>
                    </c:choose>
                  </div>
                </td>
                <td>
                  <a href="${ctx}/events/${ev.eventId}"
                     style="color:var(--primary);font-weight:var(--fw-medium)" target="_blank">
                    ${fn:escapeXml(ev.title)}
                  </a>
                  <c:if test="${not empty ev.location}">
                    <p style="font-size:.75rem;color:var(--muted-fg);margin-top:.125rem">
                      <svg style="width:.8125rem;height:.8125rem;vertical-align:-.125em;margin-right:.2rem" viewBox="0 0 24 24"fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M21 10c0 7-9 13-9 13S3 17 3 10a9 9 0 1 1 18 0z"/><circle cx="12" cy="10" r="3"/></svg>
                       ${fn:escapeXml(ev.location)}
                    </p>
                  </c:if>
                </td>
                <td style="color:var(--muted-fg);font-size:.875rem">${ev.startAt}</td>
                <td style="color:var(--muted-fg);font-size:.875rem">${ev.endAt}</td>
                <td style="text-align:center">${not empty ev.capacity ? ev.capacity : '무제한'}</td>
                <td style="text-align:center;color:var(--muted-fg)">${ev.viewCount}</td>
                <td style="text-align:center">
                  <c:choose>
                    <c:when test="${ev.isActive eq 1}"><span class="badge badge-available">활성</span></c:when>
                    <c:otherwise><span class="badge badge-secondary">비활성</span></c:otherwise>
                  </c:choose>
                </td>
                <td>
                  <div style="display:flex;gap:.375rem">
                    <button class="btn btn-outline btn-xs"
                            onclick="openEditModal(${ev.eventId})">수정</button>
                    <button class="btn btn-ghost btn-xs" style="color:var(--destructive)"
                            onclick="deleteEvent(${ev.eventId})">삭제</button>
                  </div>
                </td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <tr>
              <td colspan="8" style="text-align:center;padding:3rem;color:var(--muted-fg)">
                등록된 행사가 없습니다.
              </td>
            </tr>
          </c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>

  <c:if test="${totalPages > 1}">
    <div style="display:flex;justify-content:center;gap:.375rem;padding:1.25rem">
      <c:forEach begin="1" end="${totalPages}" var="p">
        <a href="?q=${fn:escapeXml(param.q)}&isActive=${param.isActive}&page=${p}"
           class="page-btn ${p eq currentPage ? 'active':''}">${p}</a>
      </c:forEach>
    </div>
  </c:if>
</div>

<%-- ════════════════════════════════════
     행사 등록 모달
     ════════════════════════════════════ --%>
<div class="modal-backdrop" id="eventAddModal" style="display:none">
  <div class="modal" style="max-width:38rem">
    <div class="modal-header">
      <h3 class="modal-title">행사 등록</h3>
      <button class="modal-close" onclick="closeModal('eventAddModal')">✕</button>
    </div>
    <form id="addForm" enctype="multipart/form-data">
      <div class="modal-body" style="display:flex;flex-direction:column;gap:.875rem">

        <div class="form-group" style="margin:0">
          <label class="form-label">행사명 <span class="form-required">*</span></label>
          <input type="text" name="title" class="form-input" required maxlength="200"
                 placeholder="행사명을 입력하세요">
        </div>

        <div style="display:grid;grid-template-columns:1fr 1fr;gap:.625rem">
          <div class="form-group" style="margin:0">
            <label class="form-label">시작일 <span class="form-required">*</span></label>
            <input type="date" name="startAt" class="form-input" required>
          </div>
          <div class="form-group" style="margin:0">
            <label class="form-label">종료일 <span class="form-required">*</span></label>
            <input type="date" name="endAt" class="form-input" required>
          </div>
        </div>

        <div style="display:grid;grid-template-columns:1fr 1fr;gap:.625rem">
          <div class="form-group" style="margin:0">
            <label class="form-label">장소</label>
            <input type="text" name="location" class="form-input" placeholder="예: 1층 강당">
          </div>
          <div class="form-group" style="margin:0">
            <label class="form-label">정원 (명)</label>
            <input type="number" name="capacity" class="form-input" min="0"
                   placeholder="미입력 시 무제한">
          </div>
        </div>

        <div class="form-group" style="margin:0">
          <label class="form-label">행사 내용</label>
          <textarea name="description" class="form-textarea" rows="4"
                    placeholder="행사 내용을 입력하세요."></textarea>
        </div>

        <div class="form-group" style="margin:0">
          <label class="form-label">포스터 이미지</label>
          <input type="file" name="posterImageFile" class="form-input"
                 accept="image/*" onchange="previewImg(this,'addPreview')"
                 style="padding:.375rem .625rem">
          <span class="form-hint">jpg, png, gif, webp / 최대 10MB</span>
          <div id="addPreview" style="display:none;margin-top:.5rem">
            <img src="" alt="미리보기"
                 style="max-height:9rem;border-radius:var(--radius);object-fit:contain;border:1px solid var(--border)">
          </div>
        </div>

      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-ghost" onclick="closeModal('eventAddModal')">취소</button>
        <button type="submit" class="btn btn-primary" id="addBtn">등록</button>
      </div>
    </form>
  </div>
</div>

<%-- ════════════════════════════════════
     행사 수정 모달
     ════════════════════════════════════ --%>
<div class="modal-backdrop" id="eventEditModal" style="display:none">
  <div class="modal" style="max-width:38rem">
    <div class="modal-header">
      <h3 class="modal-title">행사 수정</h3>
      <button class="modal-close" onclick="closeModal('eventEditModal')">✕</button>
    </div>
    <form id="editForm" enctype="multipart/form-data">
      <input type="hidden" name="eventId" id="editEventId">
      <div class="modal-body" style="display:flex;flex-direction:column;gap:.875rem">

        <div class="form-group" style="margin:0">
          <label class="form-label">행사명 <span class="form-required">*</span></label>
          <input type="text" name="title" id="editTitle" class="form-input" required maxlength="200">
        </div>

        <div style="display:grid;grid-template-columns:1fr 1fr;gap:.625rem">
          <div class="form-group" style="margin:0">
            <label class="form-label">시작일 <span class="form-required">*</span></label>
            <input type="date" name="startAt" id="editStartAt" class="form-input" required>
          </div>
          <div class="form-group" style="margin:0">
            <label class="form-label">종료일 <span class="form-required">*</span></label>
            <input type="date" name="endAt" id="editEndAt" class="form-input" required>
          </div>
        </div>

        <div style="display:grid;grid-template-columns:1fr 1fr;gap:.625rem">
          <div class="form-group" style="margin:0">
            <label class="form-label">장소</label>
            <input type="text" name="location" id="editLocation" class="form-input">
          </div>
          <div class="form-group" style="margin:0">
            <label class="form-label">정원 (명)</label>
            <input type="number" name="capacity" id="editCapacity" class="form-input" min="0">
          </div>
        </div>

        <div class="form-group" style="margin:0">
          <label class="form-label">행사 내용</label>
          <textarea name="description" id="editDescription" class="form-textarea" rows="4"></textarea>
        </div>

        <div class="form-group" style="margin:0">
          <label class="form-label">포스터 이미지 교체 (선택)</label>
          <input type="file" name="posterImageFile" class="form-input"
                 accept="image/*" onchange="previewImg(this,'editPreview')"
                 style="padding:.375rem .625rem">
          <span class="form-hint">선택하지 않으면 기존 이미지 유지</span>
          <div id="editPreview" style="margin-top:.5rem">
            <img id="editCurrentImg" src="" alt="현재 포스터"
                 style="max-height:8rem;border-radius:var(--radius);object-fit:contain;border:1px solid var(--border);display:none">
          </div>
        </div>

      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-ghost" onclick="closeModal('eventEditModal')">취소</button>
        <button type="submit" class="btn btn-primary" id="editBtn">수정 완료</button>
      </div>
    </form>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
var CTX = '${ctx}';

/* ── 필터/검색 ─────────────────────────── */
function applyFilter() {
  var url = new URL(location.href);
  url.searchParams.set('q',        $('#searchInput').val());
  url.searchParams.set('isActive', $('#activeFilter').val());
  url.searchParams.set('page', '1');
  location.href = url;
}
$('#searchInput').on('keydown', function(e){ if (e.key === 'Enter') applyFilter(); });

/* ── 모달 열기/닫기 ─────────────────────── */
function openModal(id) {
  document.getElementById(id).style.display = 'flex';
  document.body.style.overflow = 'hidden';
}
function closeModal(id) {
  document.getElementById(id).style.display = 'none';
  document.body.style.overflow = '';
}
/* 배경 클릭 시 닫기 */
document.querySelectorAll('.modal-backdrop').forEach(function(el) {
  el.addEventListener('click', function(e) {
    if (e.target === el) closeModal(el.id);
  });
});

/* ── 이미지 미리보기 ────────────────────── */
function previewImg(input, wrapId) {
  if (!input.files || !input.files[0]) return;
  var reader = new FileReader();
  reader.onload = function(e) {
    var wrap = document.getElementById(wrapId);
    wrap.style.display = 'block';
    var img  = wrap.querySelector('img');
    img.src  = e.target.result;
    img.style.display = 'block';
  };
  reader.readAsDataURL(input.files[0]);
}

/* ── 등록 모달 열기 ─────────────────────── */
function openAddModal() {
  document.getElementById('addForm').reset();
  document.getElementById('addPreview').style.display = 'none';
  openModal('eventAddModal');
}

/* ── 등록 처리: POST /admin/events/insert ── */
$('#addForm').on('submit', function(e) {
  e.preventDefault();
  if ($('[name=endAt]', this).val() < $('[name=startAt]', this).val()) {
    Toast.error('종료일은 시작일 이후여야 합니다.');
    return;
  }
  var $btn = $('#addBtn').text('등록 중...').prop('disabled', true);
  $.ajax({
    url:         CTX + '/admin/events/insert',
    type:        'POST',
    data:        new FormData(this),
    processData: false,
    contentType: false
  })
  .done(function(res) {
    if (res.result === 'success') {
      Toast.success(res.message);
      closeModal('eventAddModal');
      setTimeout(function(){ location.reload(); }, 800);
    } else {
      Toast.error(res.message);
    }
  })
  .fail(function() { Toast.error('등록에 실패했습니다.'); })
  .always(function() { $btn.text('등록').prop('disabled', false); });
});

/* ── 수정 모달 열기: POST /admin/events/editForm ── */
function openEditModal(id) {
  $.post(CTX + '/admin/events/editForm', { eventId: id })
    .done(function(res) {
      if (res.result !== 'success') { Toast.error(res.message); return; }
      var ev = res.event;
      $('#editEventId').val(ev.eventId);
      $('#editTitle').val(ev.title);
      $('#editStartAt').val(ev.startAt);
      $('#editEndAt').val(ev.endAt);
      $('#editLocation').val(ev.location    || '');
      $('#editCapacity').val(ev.capacity    || '');
      $('#editDescription').val(ev.description || '');
      var $img = $('#editCurrentImg');
      if (ev.posterImage) {
        $img.attr('src', CTX + '/upload/' + ev.posterImage).show();
      } else {
        $img.hide();
      }
      /* 파일 input 초기화 */
      $('#editForm [name=posterImageFile]').val('');
      openModal('eventEditModal');
    })
    .fail(function() { Toast.error('행사 정보를 불러올 수 없습니다.'); });
}

/* ── 수정 처리: POST /admin/events/update ── */
$('#editForm').on('submit', function(e) {
  e.preventDefault();
  if ($('#editEndAt').val() < $('#editStartAt').val()) {
    Toast.error('종료일은 시작일 이후여야 합니다.');
    return;
  }
  var $btn = $('#editBtn').text('저장 중...').prop('disabled', true);
  $.ajax({
    url:         CTX + '/admin/events/update',
    type:        'POST',
    data:        new FormData(this),
    processData: false,
    contentType: false
  })
  .done(function(res) {
    if (res.result === 'success') {
      Toast.success(res.message);
      closeModal('eventEditModal');
      setTimeout(function(){ location.reload(); }, 800);
    } else {
      Toast.error(res.message);
    }
  })
  .fail(function() { Toast.error('수정에 실패했습니다.'); })
  .always(function() { $btn.text('수정 완료').prop('disabled', false); });
});

/* ── 삭제: POST /admin/events/delete ──── */
function deleteEvent(id) {
  if (!confirm('이 행사를 삭제하시겠습니까?')) return;
  $.post(CTX + '/admin/events/delete', { eventId: id })
    .done(function(res) {
      if (res.result === 'success') {
        Toast.success(res.message);
        $('#ev-row-' + id).fadeOut(300, function(){ $(this).remove(); });
      } else {
        Toast.error(res.message);
      }
    })
    .fail(function() { Toast.error('삭제에 실패했습니다.'); });
}
</script>

<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
