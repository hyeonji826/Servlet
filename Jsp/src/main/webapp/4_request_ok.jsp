<%--
  # 넘어가면 name값으로 받음
  # checkbox는 여러개가 넘어오기 때문에 getPrameterValues를 사용해야함 + 배열로 받아야함
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Arrays" %>
<%
    String userid = request.getParameter("userid");
    String userpw = request.getParameter("userpw");
    String[] hobby = request.getParameterValues("hobby");
%>
<html>
<head>
    <title>request</title>
</head>
<body>
    <p>아이디: <%= userid%></p>
    <p>비밀번호: <%= userpw%></p>
    <p>취미 : <%=Arrays.toString(hobby)%></p>
</body>
</html>
