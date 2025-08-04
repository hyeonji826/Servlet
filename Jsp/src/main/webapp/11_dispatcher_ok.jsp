<%--
    11_dispatcher_ok.jsp
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String userid = request.getParameter("userid");

    request.setAttribute("userid",userid);
    request.setAttribute("name","김사과");
    request.setAttribute("age",20);
    request.setAttribute("gender","여자");

    // pom.xml에 servlet api 추가
    RequestDispatcher rd = request.getRequestDispatcher("11_dispatcher_result.jsp");
    // 이동
    rd.forward(request,response);
%>
<html>
<head>
    <title>dispatcher</title>
</head>
<body>

</body>
</html>
