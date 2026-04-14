<%-- /WEB-INF/views/admin/eventsForm.jsp — 행사 수정 폼 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="공지 수정" scope="request"/>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>
<%@ include file="/WEB-INF/views/admin/layout/header.jsp" %>

<div class="admin-table-card" style=" max-width:720px;margin:0 auto; padding:1.5rem">
  <div class="admin-table-header">
    <span class="admin-table-title">공지 수정</span>
    <a href="${ctx}/admin/notices" class="btn btn-ghost btn-sm">← 목록으로</a>
  </div>

  <%-- 등록 모달과 동일한 필드 구조 --%>

  <form action="${ctx}/admin/notices/update" method="post">
    <input type="hidden" name="noticeId" value="${notice.noticeId}">
    <input type="hidden" name="isActive"  value="${notice.isActive}">  <%-- 추가 --%>
    <input type="hidden" name="viewCount" value="${notice.viewCount}"> <%-- 추가 --%>
    <input type="hidden" name="isFeatured" value="0" />

    <div class="form-group">
        <label class="form-label">공지명 <span class="form-required">*</span></label>
        <input type="text" name="title" class="form-input"
               value="${fn:escapeXml(notice.title)}" required>
    </div>

    <div style="display:grid;grid-template-columns:1fr 1fr;gap:.625rem">
        <div class="form-group">
            <label class="form-label">카테고리</label>
            <select name="category" class="form-select">
                <option value="notice"       ${notice.category eq 'notice'       ? 'selected' : ''}>공지</option>
                <option value="announcement" ${notice.category eq 'announcement' ? 'selected' : ''}>공고</option>
            </select>
        </div>
        <div class="form-group">
            <label class="form-label">메인 노출</label>
            <select name="isFeatured" class="form-select">
                <option value="0" ${notice.isFeatured == 0 ? 'selected' : ''}>미노출</option>
                <option value="1" ${notice.isFeatured == 1 ? 'selected' : ''}>노출</option>
            </select>
        </div>
    </div>

    <div class="form-group">
        <label class="form-label">내용</label>
        <textarea name="description" class="form-textarea" rows="5"
        >${fn:escapeXml(notice.description)}</textarea>
    </div>

    <div class="modal-footer" style="justify-content:flex-end">
        <a href="${ctx}/admin/notices" class="btn btn-ghost">취소</a>
        <button type="submit" class="btn btn-primary">수정 완료</button>
    </div>
</form>