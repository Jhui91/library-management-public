<%-- /WEB-INF/views/admin/chatbot/faq.jsp — 챗봇 FAQ 관리 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="챗봇 FAQ 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="admin-table-card">
  <div class="admin-table-header">
    <span class="admin-table-title">FAQ 답변 목록</span>
    <button class="btn btn-primary btn-sm" data-modal-open="faqAddModal">+ FAQ 등록</button>
  </div>
  <div class="admin-toolbar">
    <select class="form-select" style="width:8rem" id="categoryFilter" onchange="applyFilter()">
      <option value="">전체 카테고리</option>
      <option value="hours" ${param.category eq 'hours' ? 'selected':''}>이용시간</option>
      <option value="access" ${param.category eq 'access' ? 'selected':''}>출입안내</option>
      <option value="recommend" ${param.category eq 'recommend' ? 'selected':''}>도서추천</option>
      <option value="intro" ${param.category eq 'intro' ? 'selected':''}>초보자안내</option>
      <option value="loan" ${param.category eq 'loan' ? 'selected':''}>대출안내</option>
      <option value="location" ${param.category eq 'location' ? 'selected':''}>위치안내</option>
    </select>
    <select class="form-select" style="width:7rem" id="activeFilter" onchange="applyFilter()">
      <option value="">전체 상태</option>
      <option value="1" ${param.is_active eq '1' ? 'selected':''}>활성</option>
      <option value="0" ${param.is_active eq '0' ? 'selected':''}>비활성</option>
    </select>
    <input type="text" class="form-input admin-search-input" id="searchInput"
           placeholder="질문 키워드 검색" value="${fn:escapeXml(param.q)}">
    <button class="btn btn-secondary btn-sm" onclick="applyFilter()">검색</button>
  </div>

  <div class="table-wrap">
    <table class="data-table">
      <thead>
        <tr>
          <th style="width:3rem">순서</th>
          <th>질문</th>
          <th style="width:8rem">카테고리</th>
          <th style="width:5rem">상태</th>
          <th style="width:7rem">등록일</th>
          <th style="width:8rem">관리</th>
        </tr>
      </thead>
      <tbody>
        <c:choose>
          <c:when test="${not empty faqList}">
            <c:forEach var="faq" items="${faqList}">
              <tr id="faq-row-${faq.faq_id}">
                <td style="text-align:center;color:var(--muted-fg)">${faq.display_order}</td>
                <td>
                  <p style="font-weight:var(--fw-medium);margin-bottom:.25rem">${fn:escapeXml(faq.question)}</p>
                  <p style="font-size:.8125rem;color:var(--muted-fg);overflow:hidden;text-overflow:ellipsis;white-space:nowrap;max-width:28rem">
                    ${fn:escapeXml(fn:substring(faq.answer,0,80))}...
                  </p>
                </td>
                <td><span class="badge badge-outline">${fn:escapeXml(faq.category)}</span></td>
                <td>
                  <c:choose>
                    <c:when test="${faq.is_active eq 1}"><span class="badge badge-available">활성</span></c:when>
                    <c:otherwise><span class="badge badge-secondary">비활성</span></c:otherwise>
                  </c:choose>
                </td>
                <td style="color:var(--muted-fg);font-size:.8125rem">${fn:substring(faq.created_at,0,10)}</td>
                <td>
                  <div style="display:flex;gap:.375rem">
                    <button class="btn btn-outline btn-xs"
                            onclick="openEditModal(${faq.faq_id},'${fn:escapeXml(faq.question)}','${fn:escapeXml(faq.category)}',${faq.display_order},${faq.is_active})">
                      수정
                    </button>
                    <button class="btn btn-ghost btn-xs" style="color:var(--destructive)"
                            onclick="toggleActive(${faq.faq_id}, ${faq.is_active})">
                      ${faq.is_active eq 1 ? '비활성화' : '활성화'}
                    </button>
                  </div>
                </td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <tr><td colspan="6" style="text-align:center;padding:3rem;color:var(--muted-fg)">등록된 FAQ가 없습니다.</td></tr>
          </c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>
</div>

<%-- FAQ 등록 모달 --%>
<div class="modal-backdrop" id="faqAddModal" style="display:none">
  <div class="modal" style="max-width:36rem">
    <div class="modal-header">
      <h3 class="modal-title">FAQ 등록</h3>
      <button class="modal-close" data-modal-close>✕</button>
    </div>
    <form action="${ctx}/admin/chatbot/faq" method="post">
      <div class="modal-body" style="display:flex;flex-direction:column;gap:.875rem">
        <div class="form-group" style="margin:0">
          <label class="form-label">질문 (퀵버튼 제목) <span class="form-required">*</span></label>
          <input type="text" name="question" class="form-input" required
                 placeholder="예: 이용시간 안내">
        </div>
        <div class="form-group" style="margin:0">
          <label class="form-label">답변 <span class="form-required">*</span></label>
          <textarea name="answer" class="form-textarea" rows="6" required
                    placeholder="사용자에게 보여줄 답변 내용을 입력하세요."></textarea>
        </div>
        <div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:.625rem">
          <div class="form-group" style="margin:0">
            <label class="form-label">카테고리</label>
            <select name="category" class="form-select">
              <option value="hours">이용시간</option>
              <option value="access">출입안내</option>
              <option value="recommend">도서추천</option>
              <option value="intro">초보자안내</option>
              <option value="loan">대출안내</option>
              <option value="location">위치안내</option>
              <option value="etc">기타</option>
            </select>
          </div>
          <div class="form-group" style="margin:0">
            <label class="form-label">노출 순서</label>
            <input type="number" name="display_order" class="form-input" value="0" min="0">
          </div>
          <div class="form-group" style="margin:0">
            <label class="form-label">활성 여부</label>
            <select name="is_active" class="form-select">
              <option value="1">활성</option>
              <option value="0">비활성</option>
            </select>
          </div>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-ghost" data-modal-close>취소</button>
        <button type="submit" class="btn btn-primary">등록</button>
      </div>
    </form>
  </div>
</div>

<%-- FAQ 수정 모달 --%>
<div class="modal-backdrop" id="faqEditModal" style="display:none">
  <div class="modal" style="max-width:36rem">
    <div class="modal-header">
      <h3 class="modal-title">FAQ 수정</h3>
      <button class="modal-close" data-modal-close>✕</button>
    </div>
    <form id="faqEditForm" method="post">
      <input type="hidden" name="_method" value="PUT">
      <div class="modal-body" style="display:flex;flex-direction:column;gap:.875rem">
        <div class="form-group" style="margin:0">
          <label class="form-label">질문 <span class="form-required">*</span></label>
          <input type="text" name="question" id="editQuestion" class="form-input" required>
        </div>
        <div class="form-group" style="margin:0">
          <label class="form-label">답변 <span class="form-required">*</span></label>
          <textarea name="answer" id="editAnswer" class="form-textarea" rows="6" required></textarea>
        </div>
        <div style="display:grid;grid-template-columns:1fr 1fr 1fr;gap:.625rem">
          <div class="form-group" style="margin:0">
            <label class="form-label">카테고리</label>
            <select name="category" id="editCategory" class="form-select">
              <option value="hours">이용시간</option>
              <option value="access">출입안내</option>
              <option value="recommend">도서추천</option>
              <option value="intro">초보자안내</option>
              <option value="loan">대출안내</option>
              <option value="location">위치안내</option>
              <option value="etc">기타</option>
            </select>
          </div>
          <div class="form-group" style="margin:0">
            <label class="form-label">노출 순서</label>
            <input type="number" name="display_order" id="editOrder" class="form-input" min="0">
          </div>
          <div class="form-group" style="margin:0">
            <label class="form-label">활성 여부</label>
            <select name="is_active" id="editActive" class="form-select">
              <option value="1">활성</option>
              <option value="0">비활성</option>
            </select>
          </div>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-ghost" data-modal-close>취소</button>
        <button type="submit" class="btn btn-primary">저장</button>
      </div>
    </form>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
function applyFilter() {
  var url = new URL(location.href);
  url.searchParams.set('q', $('#searchInput').val());
  url.searchParams.set('category', $('#categoryFilter').val());
  url.searchParams.set('is_active', $('#activeFilter').val());
  url.searchParams.set('page', '1');
  location.href = url;
}
$('#searchInput').on('keydown', function(e){ if(e.key==='Enter') applyFilter(); });

function openEditModal(id, question, category, order, isActive) {
  /* GET으로 전체 답변 조회 후 채우기 */
  $.get('${ctx}/admin/chatbot/faq/' + id)
    .done(function(faq) {
      $('#faqEditForm').attr('action', '${ctx}/admin/chatbot/faq/' + id);
      $('#editQuestion').val(faq.question);
      $('#editAnswer').val(faq.answer);
      $('#editCategory').val(faq.category);
      $('#editOrder').val(faq.display_order);
      $('#editActive').val(faq.is_active);
      Modal.open('faqEditModal');
    })
    .fail(function() {
      /* fallback: 전달받은 값으로 채우기 */
      $('#faqEditForm').attr('action', '${ctx}/admin/chatbot/faq/' + id);
      $('#editQuestion').val(question);
      $('#editCategory').val(category);
      $('#editOrder').val(order);
      $('#editActive').val(isActive);
      Modal.open('faqEditModal');
    });
}

function toggleActive(id, current) {
  var next = current == 1 ? 0 : 1;
  $.post('${ctx}/admin/chatbot/faq/' + id + '/status', { is_active: next })
    .done(function() {
      Toast.success(next == 1 ? '활성화되었습니다.' : '비활성화되었습니다.');
      setTimeout(function(){ location.reload(); }, 800);
    })
    .fail(function() { Toast.error('처리에 실패했습니다.'); });
}
</script>

<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
