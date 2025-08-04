<%--
    8_application_home.jsp
--%>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    List<String> list = (List)application.getAttribute("menu");
    int total = (int)application.getAttribute("total_count");
%>
<html>
<head>
    <title>application</title>
</head>
<body>
<ul>
    <% for(String menu:list){ %>
        <li><%=menu%></li>
    <%}%>
</ul>
<p><%=total%></p>
</body>
</html>
