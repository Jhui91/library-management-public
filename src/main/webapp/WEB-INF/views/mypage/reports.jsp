<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="서가부재 신고 내역" scope="request"/>
<c:set var="pageCss" value="mypage.css" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="my-layout">
<%@ include file="/WEB-INF/views/mypage/_sidebar.jsp" %>
<div class="my-content">
  <h1 style="margin-bottom:1.5rem;">서가부재 신고 내역</h1>

  <c:choose>
    <c:when test="${not empty reportList}">
      <div style="display:flex; flex-direction:column; gap:1rem;">
        <c:forEach var="r" items="${reportList}">
          <div style="border:1px solid #ddd; border-radius:12px; padding:1rem; display:flex; gap:1rem; align-items:flex-start;">
            <c:choose>
              <c:when test="${not empty r.bookImage}">
                <img src="${fn:escapeXml(r.bookImage)}"
                     style="width:56px; height:76px; object-fit:cover; border-radius:6px; flex-shrink:0;">
              </c:when>
              <c:otherwise>
                <div style="width:56px; height:76px; background:#f3f3f3; border-radius:6px; flex-shrink:0;
                            display:flex; align-items:center; justify-content:center; font-size:.7rem; color:#999;">없음</div>
              </c:otherwise>
            </c:choose>
            <div style="flex:1; min-width:0;">
              <h3 style="margin:0 0 .3rem 0; font-size:1rem;">
                <a href="${ctx}/book/${r.bookId}/view" style="color:inherit; text-decoration:none;">${fn:escapeXml(r.bookTitle)}</a>
              </h3>
              <c:if test="${not empty r.memo}">
                <p style="margin:0 0 .4rem 0; font-size:.875rem; color:#555;">신고 내용: ${fn:escapeXml(r.memo)}</p>
              </c:if>
              <p style="margin:0 0 .4rem 0;">
                <c:choose>
                  <c:when test="${r.status eq 'pending'}">
                    <span style="display:inline-block; padding:.2rem .6rem; border-radius:999px; background:#fff3cd; color:#92400e; font-size:.8125rem;">검토 중</span>
                  </c:when>
                  <c:when test="${r.status eq 'approved'}">
                    <span style="display:inline-block; padding:.2rem .6rem; border-radius:999px; background:#d1fae5; color:#065f46; font-size:.8125rem;">승인됨</span>
                  </c:when>
                  <c:when test="${r.status eq 'rejected'}">
                    <span style="display:inline-block; padding:.2rem .6rem; border-radius:999px; background:#fee2e2; color:#991b1b; font-size:.8125rem;">반려됨</span>
                  </c:when>
                  <c:when test="${r.status eq 'resolved'}">
                    <span style="display:inline-block; padding:.2rem .6rem; border-radius:999px; background:#e0e7ff; color:#3730a3; font-size:.8125rem;">처리완료</span>
                  </c:when>
                  <c:otherwise>
                    <span style="display:inline-block; padding:.2rem .6rem; border-radius:999px; background:#f3f4f6; color:#374151; font-size:.8125rem;">${r.status}</span>
                  </c:otherwise>
                </c:choose>
              </p>
              <c:if test="${not empty r.approveNote}">
                <p style="margin:.2rem 0 0 0; font-size:.875rem; color:#065f46;">사서 메모: ${fn:escapeXml(r.approveNote)}</p>
              </c:if>
              <c:if test="${not empty r.rejectReason}">
                <p style="margin:.2rem 0 0 0; font-size:.875rem; color:#991b1b;">반려 사유: ${fn:escapeXml(r.rejectReason)}</p>
              </c:if>
              <p style="margin:.4rem 0 0 0; font-size:.8125rem; color:#999;">신고일: ${r.createdAt}</p>
            </div>
          </div>
        </c:forEach>
      </div>
    </c:when>
    <c:otherwise>
      <div style="padding:1rem; border:1px solid #eee; border-radius:12px; color:#777;">
        서가 부재 신고 내역이 없습니다.
      </div>
    </c:otherwise>
  </c:choose>
</div>
</div>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>