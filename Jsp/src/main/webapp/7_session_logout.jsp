<%--
    7_session_logout.jsp
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // 세션 아이디 삭제
    session.invalidate();

    // 다시 로그인 페이지로 이동
    response.sendRedirect("7_session.jsp");
%>
<html>
<head>
    <title>Title</title>
</head>
<body>

</body>
</html>
