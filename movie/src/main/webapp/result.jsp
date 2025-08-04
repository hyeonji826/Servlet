<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>박스오피스 검색 결과 - 영화진흥위원회</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
<div class="container">
    <!-- 헤더 -->
    <header class="header">
        <div class="header-content">
            <h1>영화진흥위원회</h1>
            <p>일일 박스오피스 검색 결과</p>
        </div>
    </header>

    <!-- 검색 조건 표시 -->
    <div class="search-info">
        <h3>검색 조건</h3>
        <div class="search-conditions">
            <span class="condition-item">검색일자: ${searchDate}</span>
            <span class="condition-item">영화구분:
                    <c:choose>
                        <c:when test="${movieCd == 'F'}">상업영화</c:when>
                        <c:when test="${movieCd == 'D'}">다양성영화</c:when>
                        <c:otherwise>전체</c:otherwise>
                    </c:choose>
                </span>
            <span class="condition-item">국내외구분:
                    <c:choose>
                        <c:when test="${repNationCd == 'K'}">한국영화</c:when>
                        <c:when test="${repNationCd == 'F'}">외국영화</c:when>
                        <c:otherwise>전체</c:otherwise>
                    </c:choose>
                </span>
            <span class="condition-item"># 출력건수: ${itemPerPage}건</span>
        </div>
    </div>

    <!-- 검색 결과 테이블 -->
    <div class="result-container">
        <div class="result-header">
            <h2>박스오피스 순위</h2>
            <p>${searchDate} 일일 박스오피스 결과 (총 ${boxOfficeList.size()}건)</p>
        </div>

        <c:choose>
            <c:when test="${boxOfficeList != null && boxOfficeList.size() > 0}">
                <div class="table-container">
                    <table class="result-table">
                        <thead>
                        <tr>
                            <th>순위</th>
                            <th>영화명(국문)</th>
                            <th>누적관객수</th>
                            <th>전일대비 순위 증감분</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="movie" items="${boxOfficeList}" varStatus="status">
                            <tr class="table-row">
                                <td class="rank-cell">
                                            <span class="rank-badge rank-${movie.rank <= 3 ? movie.rank : 'other'}">
                                                    ${movie.rank}
                                            </span>
                                </td>
                                <td class="movie-name">${movie.movieNm}</td>
                                <td class="audience-count">
                                    <c:choose>
                                        <c:when test="${movie.audiAcc != null && movie.audiAcc != ''}">
                                            ${movie.audiAcc}명
                                        </c:when>
                                        <c:otherwise>
                                            정보없음
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td class="rank-change">
                                    <c:choose>
                                        <c:when test="${movie.rankInten > 0}">
                                            <span class="rank-up">+${movie.rankInten}</span>
                                        </c:when>
                                        <c:when test="${movie.rankInten < 0}">
                                            <span class="rank-down">${movie.rankInten}</span>
                                        </c:when>
                                        <c:when test="${movie.rankInten == 0}">
                                            <span class="rank-same">-</span>
                                        </c:when>
                                        <c:otherwise>
                                            <c:choose>
                                                <c:when test="${movie.rankInten == 'NEW'}">
                                                    <span class="rank-new">신규</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="rank-same">-</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:when>
            <c:otherwise>
                <div class="no-result">
                    <h3>검색 결과가 없습니다</h3>
                    <p>해당 조건으로 검색된 박스오피스 정보가 없습니다.</p>
                    <p>다른 날짜나 조건으로 다시 검색해보세요.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </div>

    <!-- 버튼 영역 -->
    <div class="button-area">
        <a href="boxoffice" class="back-btn">다시 검색하기</a>
    </div>

    <!-- 데이터 출처 -->
    <div class="data-source">
        <p>데이터 출처: 영화진흥위원회 (KOBIS)</p>
        <p>업데이트: 매일 오전 10시경</p>
    </div>
</div>
</body>
</html>