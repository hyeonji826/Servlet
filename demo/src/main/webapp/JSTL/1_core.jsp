<%--
    1. core.jsp
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="java.util.Arrays" %>
<%@ page import="java.util.List" %>
<%
  request.setAttribute("userid","apple");
  request.setAttribute("age",20);

  List<String> hobby = Arrays.asList("영화감상","음악감상","운동","게임");
  request.setAttribute("hobby",hobby);
%>
<html>
<head>
  <title>jstl</title>
</head>
<body>
<h2>안녕하세요! ${userid}님 !!</h2>
<%-- 조건문 --%>
<c:if test="${age > 19}">
  <p>성인입니다.</p>
</c:if>
<c:if test="${age <= 19}">
  <p>미성년자입니다.</p>
</c:if>

<%-- 반복문 --%>
<h2>취미</h2>
<ul>
  <c:forEach var="h" items="${hobby}">
    <li>${h}</li>
  </c:forEach>
</ul>
<hr>

<%
  // 스크립트릿 : 1~10까지 합
  int sum = 0;
  for(int i=1; i<=10 ; i++){
    sum += i;
  }
%>
<%
  // 스크립트릿 : 1~10까지 합
  int mul2 = 0;
  for(int j=1; j<=10 ; j++){
    mul2 += j;
  }
%>
<c:set var="sum" value="0"/>
<c:forEach var="i" begin="1" end="10" step="1">
  <c:set var="sum" value="${sum + i}"/>
</c:forEach>
<c:out value="${sum}"/>
<p>1~10까지의 합: <%=sum%></p>

<h2>2단부터 9단까지 구구단</h2>
<c:forEach var="i" begin="2" end="9" step="1">
    <c:forEach var="j" begin="1" end="9" step="1">
      ${i} * ${j} = ${i * j}<br>
    </c:forEach>
</c:forEach>
<hr>

<h2>배열</h2>
<c:set var="arr" value="<%=new int[]{10,20,30,40,50}%>"/>
<%-- varStatus : 한바퀴 돌때마다 배열의 정보를 알 수 있음 --%>
<c:forEach var="i" items="${arr}" varStatus="stat">
  <p>${i}</p>
  <p>i의 인덱스 : ${stat.index}</p>
  <p>i의 카운트 : ${stat.count}</p>
</c:forEach>

<h2>choose</h2>
<c:choose>
  <c:when test="${param.userid == 'apple'}">
    <p>apple님 안녕하세요!</p>
  </c:when>
  <c:when test="${param.userid == 'banana'}">
    <p>banana님 안녕하세요!</p>
  </c:when>
  <c:otherwise>
    <p>게스트님 안녕하세요!</p>
  </c:otherwise>

</c:choose><c:choose>
  <c:when test="${param.age > 19}">
    <p>성인입니다.</p>
  </c:when>
  <c:otherwise>
    <p>미성년자입니다. </p>
  </c:otherwise>
</c:choose>
</body>
</html>
