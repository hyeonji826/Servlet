<%--
    3_object.jsp
--%>
<%@ page import="com.koreait.demo.memberDTO" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    request.setAttribute("userid","apple");
    session.setAttribute("name","김사과");
    application.setAttribute("age",20);

    memberDTO dto = new memberDTO(1,"apple", "1111", "김사과", "010-1111-1111", "apple@apple.com", "여자", "001011", "4068518", "06774", "서울 서초구 강남대로 27", "AT센터", "(양재동)","2025-06-10",1000);
    request.setAttribute("dto",dto);

    // 다른페이지로 보냄
    request.getRequestDispatcher("3_object_ok.jsp").forward(request,response);
%>
<html>
<head>
    <title>el</title>
</head>
<body>
</body>
</html>
