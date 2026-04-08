<%-- /WEB-INF/views/error/500.jsp --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" isErrorPage="true" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<c:set var="pageTitle" value="서버 오류" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div style="min-height:60vh;display:flex;align-items:center;justify-content:center;text-align:center;padding:2rem">
  <div>
    <div style="font-size:6rem;font-weight:var(--fw-bold);color:var(--border);line-height:1;margin-bottom:1rem">500</div>
    <h1 style="font-size:1.5rem;font-weight:var(--fw-bold);margin-bottom:.75rem">서버 내부 오류가 발생했습니다</h1>
    <p style="font-size:.9375rem;color:var(--muted-fg);margin-bottom:2rem;max-width:28rem">
      일시적인 문제가 발생했습니다. 잠시 후 다시 시도해 주세요.
    </p>
    <div style="display:flex;gap:.75rem;justify-content:center;flex-wrap:wrap">
      <a href="${ctx}/" class="btn btn-primary">홈으로 가기</a>
      <button class="btn btn-outline" onclick="location.reload()">다시 시도</button>
    </div>
  </div>
</div>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>
