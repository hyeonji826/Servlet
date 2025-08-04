<%--
  1_members.jsp
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>회원 목록</title>
</head>
<body>
<table border="1">
    <tr>
        <th>IDX</th>
        <th>아이디</th>
        <th>이름</th>
        <th>휴대폰</th>
        <th>이메일</th>
        <th>성별</th>
    </tr>
<c:forEach var="member" items="${memberList}">
    <tr>
        <td>${member.idx}</td>
        <td>${member.userid}</td>
        <td>${member.name}</td>
        <td>${member.hp}</td>
        <td>${member.email}</td>
        <td>${member.gender}</td>
    </tr>
</c:forEach>
</table>
</body>
</html>
