<%--
    cookie_set.jsp
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // 쿠키는 서버에서 생성, 클라이언트로 전달
    // (key,value)
    Cookie cookie1 = new Cookie("userid","apple");
    Cookie cookie2 = new Cookie("username","김사과");

    // 얼마나 유지할 것 인지?
    cookie1.setMaxAge(1800); //1800s
    cookie2.setMaxAge(30); //30s

    response.addCookie(cookie1);
    response.addCookie(cookie2);
%>
<html>
<head>
    <title>cookie</title>
</head>
<body>
<h2>쿠키 설정</h2>
<p><a href="6_cookie_get.jsp">쿠키 가져오기 🍪</a> </p>
</body>
</html>
