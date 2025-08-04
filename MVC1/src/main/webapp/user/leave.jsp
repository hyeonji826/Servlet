<%@ page import="com.koreait.mvc1.data.MemberDTO" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    MemberDTO user = (MemberDTO) session.getAttribute("user");
    if(user == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<html>
<head>
    <title>회원탈퇴</title>
</head>
<body>
<h2>정말로 탈퇴하시겠습니까?</h2>
<form method="post" action="result.jsp?action=leave">
    <input type="hidden" name="userid" value="<%= user.getUserid() %>"/>
    <button type="submit">탈퇴하기</button>
</form>
</body>
</html>
