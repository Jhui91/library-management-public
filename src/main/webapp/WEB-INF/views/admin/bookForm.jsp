<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<c:set var="pageTitle" value="도서 등록/수정" scope="request"/>
<%@ include file="/WEB-INF/views/layout/header.jsp" %>
<c:set var="ctx" value="${pageContext.request.contextPath}"/>

<div class="admin-wrap">
  <h1 style="margin-bottom:1rem;">
    <c:choose>
      <c:when test="${not empty book.bookId}">도서 수정</c:when>
      <c:otherwise>도서 등록</c:otherwise>
    </c:choose>
  </h1>

  <form method="post"
        action="${ctx}${empty book.bookId ? '/admin/books' : '/admin/books/' += book.bookId += '/edit'}">

    <div style="display:grid; gap:1rem; max-width:700px;">
      <input type="text" name="title" value="${book.title}" placeholder="제목" required style="padding:.7rem;">
      <input type="text" name="author" value="${book.author}" placeholder="저자" required style="padding:.7rem;">
      <input type="text" name="publisher" value="${book.publisher}" placeholder="발행처" style="padding:.7rem;">
      <input type="text" name="isbn" value="${book.isbn}" placeholder="ISBN" style="padding:.7rem;">
      <input type="text" name="pubdate" value="${book.pubdate}" placeholder="발행년도" style="padding:.7rem;">
      <input type="text" name="callNumber" value="${book.callNumber}" placeholder="청구기호" style="padding:.7rem;">
      <input type="text" name="location" value="${book.location}" placeholder="소장처" style="padding:.7rem;">
      <input type="text" name="category" value="${book.category}" placeholder="카테고리" style="padding:.7rem;">
      <input type="text" name="image" value="${book.image}" placeholder="표지 URL" style="padding:.7rem;">
      <textarea name="description" placeholder="설명" rows="6" style="padding:.7rem;">${book.description}</textarea>

      <button type="submit" style="padding:.8rem 1rem;">
        <c:choose>
          <c:when test="${not empty book.bookId}">수정 완료</c:when>
          <c:otherwise>등록</c:otherwise>
        </c:choose>
      </button>
    </div>
  </form>
</div>

<%@ include file="/WEB-INF/views/layout/footer.jsp" %>