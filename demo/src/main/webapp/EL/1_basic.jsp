<%--
    core.jsp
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
</body>
</html>
