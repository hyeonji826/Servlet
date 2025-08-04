<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>영화진흥위원회 - 일일 박스오피스 검색</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
  <!-- 헤더 -->
  <header class="header">
    <div class="header-content">
      <h1>영화진흥위원회</h1>
      <p>일일 박스오피스 검색 서비스</p>
    </div>
  </header>

  <!-- 검색 폼 -->
  <div class="search-form-container">
    <div class="form-header">
      <h2>박스오피스 검색</h2>
      <p>원하는 조건을 설정하여 일일 박스오피스 정보를 검색하세요</p>
    </div>

    <form action="boxoffice" method="post" class="search-form">
      <div class="form-grid">
        <!-- 날짜 -->
        <div class="form-group">
          <label for="targetDt">날짜 <span class="required">*</span></label>
          <input type="date" id="targetDt" name="targetDt"
                 value="${targetDt}"
                 class="${errors.targetDt != null ? 'error' : ''}">
          <c:if test="${errors.targetDt != null}">
            <span class="error-message">${errors.targetDt}</span>
          </c:if>
        </div>

        <!-- 영화구분 -->
        <div class="form-group">
          <label for="movieCd">영화구분</label>
          <select id="movieCd" name="movieCd">
            <option value="" ${movieCd == '' || movieCd == null ? 'selected' : ''}>전체</option>
            <option value="F" ${movieCd == 'F' ? 'selected' : ''}>상업영화</option>
            <option value="D" ${movieCd == 'D' ? 'selected' : ''}>다양성영화</option>
          </select>
        </div>

        <!-- 국내외구분 -->
        <div class="form-group">
          <label for="repNationCd">국내외구분</label>
          <select id="repNationCd" name="repNationCd">
            <option value="" ${repNationCd == '' || repNationCd == null ? 'selected' : ''}>전체</option>
            <option value="K" ${repNationCd == 'K' ? 'selected' : ''}>한국영화</option>
            <option value="F" ${repNationCd == 'F' ? 'selected' : ''}>외국영화</option>
          </select>
        </div>

        <!-- 출력 ROW -->
        <div class="form-group">
          <label for="itemPerPage"># 출력 ROW <span class="required">*</span></label>
          <input type="number" id="itemPerPage" name="itemPerPage"
                 min="1" max="10" value="${itemPerPage != null ? itemPerPage : '10'}"
                 placeholder="1-10"
                 class="${errors.itemPerPage != null ? 'error' : ''}">
          <c:if test="${errors.itemPerPage != null}">
            <span class="error-message">${errors.itemPerPage}</span>
          </c:if>
        </div>
      </div>

      <!-- 시스템 에러 메시지 -->
      <c:if test="${errors.system != null}">
        <div class="system-error">
          에러 : ${errors.system}
        </div>
      </c:if>

      <div class="form-submit">
        <button type="submit" class="search-btn">
          검색하기
        </button>
      </div>
    </form>
  </div>

  <!-- 안내사항 -->
  <div class="info-box">
    <h3>사용 안내</h3>
    <ul>
      <li>날짜는 필수 입력사항이며, YYYY-MM-DD 형식으로 입력해주세요.</li>
      <li>출력 ROW는 1-10 사이의 값을 입력해주세요.</li>
      <li>영화구분과 국내외구분은 선택사항입니다.</li>
      <li>검색 결과는 영화진흥위원회 공식 데이터입니다.</li>
    </ul>
  </div>
</div>

<script>
  // 오늘 날짜를 기본값으로 설정 (어제 날짜로 설정 - 박스오피스는 보통 하루 늦게 업데이트)
  window.onload = function() {
    const dateInput = document.getElementById('targetDt');
    if (!dateInput.value) {
      const yesterday = new Date();
      yesterday.setDate(yesterday.getDate() - 1);
      const formattedDate = yesterday.toISOString().split('T')[0];
      dateInput.value = formattedDate;
    }
  }
</script>
</body>
</html>