<%-- /WEB-INF/views/admin/chatbot/unanswered.jsp — 미응답 질문 관리 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c"  uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="미응답 질문 관리" scope="request"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<%-- 통계 카드 --%>
<div style="display:grid;grid-template-columns:repeat(2,1fr);gap:1rem;margin-bottom:1.5rem">
  <style>@media(min-width:640px){.un-stats{grid-template-columns:repeat(4,1fr)!important}}</style>
  <div style="display:grid;grid-template-columns:repeat(2,1fr);gap:1rem;grid-column:1/-1" class="un-stats">
    <div class="admin-stat-card">
      <div class="admin-stat-label">전체 미응답</div>
      <div class="admin-stat-value">${not empty totalCount ? totalCount : 0}</div>
    </div>
    <div class="admin-stat-card">
      <div class="admin-stat-label" style="color:#92400e">미처리</div>
      <div class="admin-stat-value" style="color:#d97706">${not empty unresolvedCount ? unresolvedCount : 0}</div>
    </div>
    <div class="admin-stat-card">
      <div class="admin-stat-label" style="color:#166534">처리 완료</div>
      <div class="admin-stat-value" style="color:var(--success)">${not empty resolvedCount ? resolvedCount : 0}</div>
    </div>
    <div class="admin-stat-card">
      <div class="admin-stat-label">오늘 발생</div>
      <div class="admin-stat-value">${not empty todayCount ? todayCount : 0}</div>
    </div>
  </div>
</div>

<div class="admin-table-card">
  <div class="admin-table-header">
    <span class="admin-table-title">미응답 질문 목록</span>
    <p style="font-size:.8125rem;color:var(--muted-fg)">
      챗봇이 답변하지 못한 질문 목록입니다. FAQ로 등록하면 이후 동일 질문에 자동 답변됩니다.
    </p>
  </div>
  <div class="admin-toolbar">
    <select class="form-select" style="width:8rem" id="resolvedFilter" onchange="applyFilter()">
      <option value=""  ${empty param.is_resolved ? 'selected':''}>전체</option>
      <option value="0" ${param.is_resolved eq '0' ? 'selected':''}>미처리</option>
      <option value="1" ${param.is_resolved eq '1' ? 'selected':''}>처리 완료</option>
    </select>
    <input type="text" class="form-input admin-search-input" id="searchInput"
           placeholder="질문 키워드 검색" value="${fn:escapeXml(param.q)}">
    <button class="btn btn-secondary btn-sm" onclick="applyFilter()">검색</button>
  </div>

  <div class="table-wrap">
    <table class="data-table">
      <thead>
        <tr>
          <th style="width:3rem">No</th>
          <th>질문 내용</th>
          <th style="width:6rem">사용자</th>
          <th style="width:5rem">처리 상태</th>
          <th style="width:9rem">발생일시</th>
          <th style="width:12rem">처리</th>
        </tr>
      </thead>
      <tbody>
        <c:choose>
          <c:when test="${not empty logList}">
            <c:forEach var="log" items="${logList}" varStatus="st">
              <tr id="log-row-${log.log_id}">
                <td style="text-align:center;color:var(--muted-fg)">${log.log_id}</td>
                <td style="max-width:20rem">
                  <p style="font-size:.9375rem;line-height:1.6;word-break:break-all">
                    ${fn:escapeXml(log.question)}
                  </p>
                  <c:if test="${not empty log.mapped_faq_id}">
                    <span class="badge badge-blue" style="font-size:.75rem;margin-top:.25rem">
                      FAQ #${log.mapped_faq_id} 연결됨
                    </span>
                  </c:if>
                </td>
                <td style="color:var(--muted-fg);font-size:.875rem">
                  ${not empty log.user_id ? fn:escapeXml(log.user_id) : '비로그인'}
                </td>
                <td>
                  <c:choose>
                    <c:when test="${log.is_resolved eq 1}">
                      <span class="badge badge-available">완료</span>
                    </c:when>
                    <c:otherwise>
                      <span class="badge badge-pending">미처리</span>
                    </c:otherwise>
                  </c:choose>
                </td>
                <td style="color:var(--muted-fg);font-size:.8125rem;white-space:nowrap">
                  ${fn:substring(log.created_at,0,16)}
                </td>
                <td>
                  <div style="display:flex;gap:.375rem;flex-wrap:wrap">
                    <c:if test="${log.is_resolved ne 1}">
                      <%-- 이 질문으로 FAQ 바로 등록 --%>
                      <button class="btn btn-primary btn-xs"
                              onclick="openMapModal(${log.log_id},'${fn:escapeXml(log.question)}')">
                        FAQ 등록
                      </button>
                      <button class="btn btn-outline btn-xs"
                              onclick="markResolved(${log.log_id})">
                        무시
                      </button>
                    </c:if>
                  </div>
                </td>
              </tr>
            </c:forEach>
          </c:when>
          <c:otherwise>
            <tr>
              <td colspan="6" style="text-align:center;padding:3rem;color:var(--muted-fg)">
                미응답 질문이 없습니다.
              </td>
            </tr>
          </c:otherwise>
        </c:choose>
      </tbody>
    </table>
  </div>
</div>

<%-- FAQ 등록 모달 (질문 미리 채워진 채로 열림) --%>
<div class="modal-backdrop" id="mapModal" style="display:none">
  <div class="modal" style="max-width:36rem">
    <div class="modal-header">
      <h3 class="modal-title">미응답 질문 → FAQ 등록</h3>
      <button class="modal-close" data-modal-close>✕</button>
    </div>
    <form id="mapForm" action="${ctx}/admin/chatbot/unanswered/map" method="post">
      <input type="hidden" name="log_id" id="mapLogId">
      <div class="modal-body" style="display:flex;flex-direction:column;gap:.875rem">
        <div class="form-group" style="margin:0">
          <label class="form-label">원본 질문</label>
          <div id="mapOriginalQ" style="padding:.625rem;background:var(--secondary);border-radius:var(--radius);font-size:.875rem;color:var(--muted-fg);line-height:1.6"></div>
        </div>
        <div class="form-group" style="margin:0">
          <label class="form-label">FAQ 질문 (수정 가능) <span class="form-required">*</span></label>
          <input type="text" name="question" id="mapQuestion" class="form-input" required>
        </div>
        <div class="form-group" style="margin:0">
          <label class="form-label">FAQ 답변 <span class="form-required">*</span></label>
          <textarea name="answer" class="form-textarea" rows="5" required
                    placeholder="이 질문에 대한 답변을 작성하세요."></textarea>
        </div>
        <div style="display:grid;grid-template-columns:1fr 1fr;gap:.625rem">
          <div class="form-group" style="margin:0">
            <label class="form-label">카테고리</label>
            <select name="category" class="form-select">
              <option value="etc">기타</option>
              <option value="hours">이용시간</option>
              <option value="access">출입안내</option>
              <option value="recommend">도서추천</option>
              <option value="loan">대출안내</option>
              <option value="location">위치안내</option>
            </select>
          </div>
          <div class="form-group" style="margin:0">
            <label class="form-label">노출 순서</label>
            <input type="number" name="display_order" class="form-input" value="99" min="0">
          </div>
        </div>
      </div>
      <div class="modal-footer">
        <button type="button" class="btn btn-ghost" data-modal-close>취소</button>
        <button type="submit" class="btn btn-primary">FAQ 등록 + 처리 완료</button>
      </div>
    </form>
  </div>
</div>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
function applyFilter() {
  var url = new URL(location.href);
  url.searchParams.set('q',           $('#searchInput').val());
  url.searchParams.set('is_resolved', $('#resolvedFilter').val());
  url.searchParams.set('page', '1');
  location.href = url;
}
$('#searchInput').on('keydown', function(e){ if(e.key==='Enter') applyFilter(); });

function openMapModal(logId, question) {
  $('#mapLogId').val(logId);
  $('#mapOriginalQ').text(question);
  $('#mapQuestion').val(question);
  Modal.open('mapModal');
}

function markResolved(logId) {
  if (!confirm('이 질문을 무시(처리 완료) 처리하시겠습니까?')) return;
  $.post('${ctx}/admin/chatbot/unanswered/' + logId + '/resolve')
    .done(function() {
      Toast.success('처리 완료로 변경되었습니다.');
      $('#log-row-' + logId + ' td:nth-child(4)').html('<span class="badge badge-available">완료</span>');
      $('#log-row-' + logId + ' td:last-child').html('');
    })
    .fail(function() { Toast.error('처리에 실패했습니다.'); });
}
</script>

<%@ include file="/WEB-INF/views/admin/layout/footer.jsp" %>
