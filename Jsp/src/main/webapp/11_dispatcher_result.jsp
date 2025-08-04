<%--
    dispatcher_result.jsp
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String userid = (String)request.getAttribute("userid");
    String name = (String)request.getAttribute("name");
    String gender = (String)request.getAttribute("gender");
    int age = (Integer) request.getAttribute("age");
%>
<html>
<head>
    <title>dispatcher</title>
</head>
<body>
<h2>forward로 넘어온 값</h2>
<p>userid: <%=userid%></p>
<p>name: <%=name%></p>
<p>gender: <%=gender%></p>
<p>age: <%=age%></p>

</body>
</html>
