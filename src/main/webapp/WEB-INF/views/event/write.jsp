
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title> 행사 등록</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <style>
    body { background-color: #f8f9fa; padding: 40px 0; }
    .form-container { background: white; padding: 30px; border-radius: 10px; box-shadow: 0 4px 6px rgba(0,0,0,0.1); }
    .required::after { content: " *"; color: red; }
  </style>
</head>
<body>

<div class="container">
  <div class="row justify-content-center">
    <div class="col-lg-8">
      <div class="form-container">
        <h3 class="mb-4 text-center fw-bold">📅  이벤트 등록</h3>
        <hr>

        <form th:action="@{/events/create}" th:object="${eventForm}" method="post">

          <div class="mb-3">
            <label for="title" class="form-label required">행사 제목</label>
            <input type="text" th:field="*{title}" class="form-label required form-control" id="title" placeholder="[행사] 세종 문화의 밤 11월 방구석 북토크 안내" required>
          </div>

          <div class="mb-3">
            <label for="posterImage" class="form-label">포스터 이미지 경로 (URL)</label>
            <input type="text" th:field="*{posterImage}" class="form-control" id="posterImage" placeholder="/images/poster_11.jpg">
          </div>

          <div class="mb-3">
            <label for="location" class="form-label">장소</label>
            <input type="text" th:field="*{location}" class="form-control" id="location" placeholder="서울도서관 1층 생각마루(일반자료실)">
          </div>

          <div class="row">
            <div class="col-md-6 mb-3">
              <label for="startAt" class="form-label required">행사 시작 일시</label>
              <input type="datetime-local" th:field="*{startAt}" class="form-control" id="startAt" required>
            </div>
            <div class="col-md-6 mb-3">
              <label for="endAt" class="form-label required">행사 종료 일시</label>
              <input type="datetime-local" th:field="*{endAt}" class="form-control" id="endAt" required>
            </div>
          </div>

          <div class="mb-3">
            <label for="capacity" class="form-label">모집 정원 (명)</label>
            <input type="number" th:field="*{capacity}" class="form-control" id="capacity" placeholder="50">
          </div>

          <div class="mb-3">
            <label for="description" class="form-label">상세 내용 (회차별 정보 등)</label>
            <textarea th:field="*{description}" class="form-control" id="description" rows="5" placeholder="1회차: 최연구 - 인공지능 시대에는 누가 부자가 되는가..."></textarea>
          </div>

          <div class="row mb-4">
            <div class="col-md-6">
              <div class="form-check form-switch">
                <input class="form-check-input" type="checkbox" th:field="*{isSingleDay}" id="isSingleDay">
                <label class="form-check-label" for="isSingleDay">단 하루 행사 여부</label>
              </div>
            </div>
            <div class="col-md-6">
              <div class="form-check form-switch">
                <input class="form-check-input" type="checkbox" th:field="*{isActive}" id="isActive" checked>
                <label class="form-check-label" for="isActive">게시 활성화</label>
              </div>
            </div>
          </div>

          <div class="d-grid gap-2 d-md-flex justify-content-md-end">
            <button type="reset" class="btn btn-secondary me-md-2">초기화</button>
            <button type="submit" class="btn btn-primary px-5">등록하기</button>
          </div>
        </form>
      </div>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
  // URL에 success=true가 있는지 확인합니다.
  const urlParams = new URLSearchParams(window.location.search);
  if (urlParams.get('success') === 'true') {
    alert('🎉 이벤트가 성공적으로 등록되었습니다!');

    // 알림창을 닫은 후 URL의 지저분한 쿼리스트링(?success=true)을 깔끔하게 지워줍니다.
    window.history.replaceState({}, document.title, window.location.pathname);
  }
</script>
</body>
</html>