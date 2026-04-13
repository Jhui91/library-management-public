<%-- /WEB-INF/views/admin/chatbot/quickmenu.jsp — 퀵메뉴 관리 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="챗봇 퀵메뉴 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<%-- 안내 배너 --%>
<div class="alert alert-info" style="margin-bottom:1.25rem">
  <svg class="alert-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
    <circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/>
  </svg>
  <div>퀵메뉴는 챗봇 하단 [퀵메뉴] 버튼 클릭 시 나타나는 서비스 바로가기 모달입니다.<br>
       최대 6개까지 노출되며 노출 순서(display_order) 오름차순으로 표시됩니다.</div>
</div>

<div class="admin-table-card">
  <div class="admin-table-header">
    <span class="admin-table-title">퀵메뉴 목록</span>
    <button class="btn btn-primary btn-sm" data-modal-open="qmAddModal">+ 퀵메뉴 추가</button>
  </div>

  <div class="table-wrap">
    <table class="data-table">
      <thead>
        <tr>
          <th style="width:4rem">순서</th>
          <th style="width:6rem">아이콘</th>
          <th>메뉴 이름</th>
          <th>링크 URL</th>
          <th style="width:5rem">상태</th>
          <th style="width:9rem">관리</th>
        </tr>
      </thead>
      <tbody id="qmTableBody">
        <c:choose>
          <c:when test="${not empty menuList}">
            <c:forEach var="m" items="${menuList}">
              <tr id="qm-row-${m.menu_id}">
                <td style="text-align:center">
                  <span class="qm-order-badge">${m.display_order}</span>
                </td>
                <td style="text-align:center">
                  <%-- 아이콘 미리보기 --%>
                  <div class="qm-icon-preview" data-icon="${fn:escapeXml(m.icon)}">
                    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                      <c:choose>
                        <c:when test="${m.icon eq 'search'}">
                          <circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/>
                        </c:when>
                        <c:when test="${m.icon eq 'book-plus'}">
                          <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/><line x1="12" y1="10" x2="12" y2="16"/><line x1="9" y1="13" x2="15" y2="13"/>
                        </c:when>
                        <c:when test="${m.icon eq 'book-open'}">
                          <path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/><path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/>
                        </c:when>
                        <c:when test="${m.icon eq 'calendar'}">
                          <rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/>
                        </c:when>
                        <c:when test="${m.icon eq 'bell'}">
                          <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/><path d="M13.73 21a2 2 0 0 1-3.46 0"/>
                        </c:when>
                        <c:when test="${m.icon eq 'clock'}">
                          <circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/>
                        </c:when>
                        <c:otherwise>
                          <rect x="3" y="3" width="7" height="7"/><rect x="14" y="3" width="7" height="7"/><rect x="14" y="14" width="7" height="7"/><rect x="3" y="14" width="7" height="7"/>
                        </c:otherwise>
                      </c:choose>
                    </svg>
                    <small>${fn:escapeXml(m.icon)}</small>
                  </div>
                </td>
                <td style="font-weight:var(--fw-medium)">${fn:escapeXml(m.label)}</td>
                <td>
                  <code style="font-size:.8125rem;color:var(--primary)">
                    ${fn:escapeXml(m.link_url)}
                  </code>
                </td>
                <td>
                  <c:choose>
                    <c:when test="${m.is_active eq 1}">
                      <span class="badge badge-available">노출</span>
                    </c:when>
                    <c:otherwise>
                      <span class="badge badge-secondary">숨김</span>
                    </c:otherwise>
                  </c:choose>
                </td>
                <td>
                  <div style="display:flex;gap:.375rem">
                    <button class="btn btn-outline btn-xs"
                            onclick="openEditModal(${m.menu_id})">수정</button>
                    <button class="btn btn-ghost btn-xs" style="color:var(--destructive)"
                            onclick="deleteMenu(${m.menu_id})">삭제</button>
                  </div>
                </td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <tr><td colspan="6" style="text-align:center;padding:3rem;color:var(--muted-fg)">
              등록된 퀵메뉴가 없습니다.
            </td></tr>
          </c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>
</div>

<%-- 아이콘 선택 가이드 --%>
<div class="card" style="margin-top:1.25rem">
  <div style="padding:1.25rem 1.5rem">
    <h3 style="font-size:.9375rem;font-weight:var(--fw-bold);margin-bottom:.875rem">사용 가능한 아이콘</h3>
    <div style="display:flex;flex-wrap:wrap;gap:.75rem">
      <c:forEach items="search,book-plus,book-open,calendar,bell,clock,home,user,heart,star" var="ico">
        <div class="qm-icon-guide" onclick="copyIcon('${ico}')">
          <div class="qm-icon-preview">
            <svg viewBox="0 0 24 24" fill="none" stroke="var(--primary)" stroke-width="2">
              <c:choose>
                <c:when test="${ico eq 'search'}"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></c:when>
                <c:when test="${ico eq 'book-plus'}"><path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"/><path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"/><line x1="12" y1="10" x2="12" y2="16"/><line x1="9" y1="13" x2="15" y2="13"/></c:when>
                <c:when test="${ico eq 'book-open'}"><path d="M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z"/><path d="M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z"/></c:when>
                <c:when test="${ico eq 'calendar'}"><rect x="3" y="4" width="18" height="18" rx="2"/><line x1="16" y1="2" x2="16" y2="6"/><line x1="8" y1="2" x2="8" y2="6"/><line x1="3" y1="10" x2="21" y2="10"/></c:when>
                <c:when test="${ico eq 'bell'}"><path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"/><path d="M13.73 21a2 2 0 0 1-3.46 0"/></c:when>
                <c:when test="${ico eq 'clock'}"><circle cx="12" cy="12" r="10"/><polyline points="12 6 12 12 16 14"/></c:when>
                <c:when test="${ico eq 'home'}"><path d="M3 9l9-7 9 7v11a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2z"/><polyline points="9 22 9 12 15 12 15 22"/></c:when>
                <c:when test="${ico eq 'user'}"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"/><circle cx="12" cy="7" r="4"/></c:when>
                <c:when test="${ico eq 'heart'}"><path d="M20.84 4.61a5.5 5.5 0 0 0-7.78 0L12 5.67l-1.06-1.06a5.5 5.5 0 0 0-7.78 7.78l1.06 1.06L12 21.23l7.78-7.78 1.06-1.06a5.5 5.5 0 0 0 0-7.78z"/></c:when>
                <c:when test="${ico eq 'star'}"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></c:when>
              </c:choose>
            </svg>
            <small>${ico}</small>
          </div>
        </div>
      </c:forEach>
    </div>
    <p style="font-size:.75rem;color:var(--muted-fg);margin-top:.625rem">
      클릭하면 아이콘 이름이 복사됩니다. 등록/수정 시 아이콘 필드에 붙여넣으세요.
    </p>
  </div>
</div>

<%-- 퀵메뉴 추가 모달 --%>
<div class="modal-backdrop" id="qmAddModal" style="display:none">
  <div class="modal" style="max-width:26rem">
    <div class="modal-header">
      <h3 class="modal-title">퀵메뉴 추가</h3>
      <button class="modal-close" data-modal-close>✕</button>
    </div>
    <form action="${ctx}/admin/chatbot/quickmenu" method="post">
      <div class="modal-body" style="display:flex;flex-direction:column;gap:.875rem">
        <div class="form-group" style="margin:0">
          <label class="form-label">메뉴 이름 <span class="form-required">*</span></label>
          <input type="text" name="label" class="form-input" required
                 placeholder="예: 통합검색" maxlength="20">
        </div>
        <div class="form-group" style="margin:0">
          <label class="form-label">링크 URL <span class="form-required">*</span></label>
          <input type="text" name="link_url" class="form-input" required
                 placeholder="예: /search  (컨텍스트 패스 제외)">
          <span class="form-hint">도메인 없이 경로만 입력 (예: /mypage/loans)</span>
        </div>
        <div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:.625rem">
          <div class="form-group" style="margin:0;grid-column:1/3">
            <label class="form-label">아이콘</label>
            <input type="text" name="icon" id="addIcon" class="form-input"
                   placeholder="예: search" value="book-open">
          </div>
          <div class="form-group" style="margin:0">
            <label class="form-label">노출 순서</label>
            <input type="number" name="display_order" class="form-input"
                   value="99" min="1" max="99">
          </div>
        </div>
        <div class="form-group" style="margin:0">
          <label class="form-label">노출 여부</label>
          <select name="is_active" class="form-select">
            <option value="1">노출</option>
            <option value="0">숨김</option>
          </select>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-ghost" data-modal-close>취소</button>
        <button type="submit" class="btn btn-primary">추가</button>
      </div>
    </form>
  </div>
</div>

<%-- 퀵메뉴 수정 모달 --%>
<div class="modal-backdrop" id="qmEditModal" style="display:none">
  <div class="modal" style="max-width:26rem">
    <div class="modal-header">
      <h3 class="modal-title">퀵메뉴 수정</h3>
      <button class="modal-close" data-modal-close>✕</button>
    </div>
    <form id="qmEditForm" method="post">
      <div class="modal-body" style="display:flex;flex-direction:column;gap:.875rem">
        <div class="form-group" style="margin:0">
          <label class="form-label">메뉴 이름 <span class="form-required">*</span></label>
          <input type="text" name="label" id="editLabel" class="form-input" required maxlength="20">
        </div>
        <div class="form-group" style="margin:0">
          <label class="form-label">링크 URL <span class="form-required">*</span></label>
          <input type="text" name="link_url" id="editLinkUrl" class="form-input" required>
        </div>
        <div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:.625rem">
          <div class="form-group" style="margin:0;grid-column:1/3">
            <label class="form-label">아이콘</label>
            <input type="text" name="icon" id="editIcon" class="form-input">
          </div>
          <div class="form-group" style="margin:0">
            <label class="form-label">노출 순서</label>
            <input type="number" name="display_order" id="editOrder" class="form-input" min="1">
          </div>
        </div>
        <div class="form-group" style="margin:0">
          <label class="form-label">노출 여부</label>
          <select name="is_active" id="editActive" class="form-select">
            <option value="1">노출</option>
            <option value="0">숨김</option>
          </select>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-ghost" data-modal-close>취소</button>
        <button type="submit" class="btn btn-primary">저장</button>
      </div>
    </form>
  </div>
</div>

<style>
.qm-icon-preview {
  display:flex;flex-direction:column;align-items:center;gap:.25rem;
  padding:.5rem;
}
.qm-icon-preview svg { width:1.375rem;height:1.375rem;stroke:#2563eb; }
.qm-icon-preview small { font-size:.625rem;color:var(--muted-fg); }
.qm-order-badge {
  display:inline-flex;align-items:center;justify-content:center;
  width:1.75rem;height:1.75rem;border-radius:.375rem;
  background:var(--secondary);font-size:.875rem;font-weight:var(--fw-bold);
  color:var(--muted-fg);
}
.qm-icon-guide {
  border:1px solid var(--border);border-radius:var(--radius);
  cursor:pointer;transition:border-color .15s,background .15s;
  min-width:4.5rem;
}
.qm-icon-guide:hover { border-color:var(--primary);background:var(--primary-l,#eff6ff); }
</style>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
function openEditModal(id) {
  $.get('${ctx}/admin/chatbot/quickmenu/' + id)
    .done(function(m) {
      $('#qmEditForm').attr('action', '${ctx}/admin/chatbot/quickmenu/' + id);
      $('#editLabel').val(m.label);
      $('#editLinkUrl').val(m.link_url);
      $('#editIcon').val(m.icon);
      $('#editOrder').val(m.display_order);
      $('#editActive').val(m.is_active);
      Modal.open('qmEditModal');
    })
    .fail(function(){ Toast.error('정보를 불러올 수 없습니다.'); });
}

function deleteMenu(id) {
  if (!confirm('이 퀵메뉴를 삭제하시겠습니까?')) return;
  $.post('${ctx}/admin/chatbot/quickmenu/' + id + '/delete')
    .done(function() {
      Toast.success('삭제되었습니다.');
      $('#qm-row-' + id).fadeOut(300, function(){ $(this).remove(); });
    })
    .fail(function(){ Toast.error('삭제에 실패했습니다.'); });
}

function copyIcon(name) {
  if (navigator.clipboard) {
    navigator.clipboard.writeText(name).then(function(){
      Toast.success('"' + name + '" 복사됨');
    });
  }
}
</script>

<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
