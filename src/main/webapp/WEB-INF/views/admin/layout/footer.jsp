<%-- /WEB-INF/views/admin/layout/footer.jsp — 관리자 푸터 --%>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

    </main><%-- /.admin-main --%>
  </div><%-- /.admin-content --%>

</div><%-- /.admin-wrap --%>

<div id="toast-container" aria-live="polite"></div>

<script src="https://code.jquery.com/jquery-3.7.1.min.js"
        integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo="
        crossorigin="anonymous"></script>
<script src="${ctx}/resources/js/common.js"></script>
<c:if test="${not empty pageJs}">
  <script src="${ctx}/resources/js/${pageJs}"></script>
</c:if>

<script src="https://code.jquery.com/jquery-4.0.0.js"></script>
<script>
$(function () {
  /* 사이드바 토글 (모바일) */
  $('#adminMenuToggle').on('click', function () {
    $('#adminSidebar').toggleClass('admin-sidebar-hidden');
    $('#adminOverlay').toggleClass('open');
  });
  $('#adminOverlay').on('click', function () {
    $('#adminSidebar').addClass('admin-sidebar-hidden');
    $(this).removeClass('open');
  });

  /* 로그아웃 */
  $('#adminLogoutBtn').on('click', function () {
    if (confirm('로그아웃 하시겠습니까?')) location.href = $(this).data('href');
  });
});
</script>
</body>
</html>
