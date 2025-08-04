<%@ page import="java.util.Arrays" %><%--
    application.jsp
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    int total = 0;

    if(application.getAttribute("total_count") != null){
        total = (int)application.getAttribute("total_count");
    }

    application.setAttribute("menu", Arrays.asList("홈","등록","구매","마이페이지"));
    application.setAttribute("total_count", ++total);

%>
<html>
<head>
    <title>application</title>
</head>
<body>
<p><a href="8_application_home.jsp">다음페이지로</a></p>
<p>누적된 총계 : <%=total%></p>
</body>
</html>
