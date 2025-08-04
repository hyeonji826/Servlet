<%--
    10_forward_result.jsp
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String userid =request.getParameter("userid");
%>
<html>
<head>
    <title>forward</title>
</head>
<body>
<p>전달받은 userid: <%=userid%></p>
</body>
</html>
