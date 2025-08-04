<%--
    7_session_ok.jsp
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String userid = request.getParameter("userid");
    String userpw = request.getParameter("userpw");

    if(userid.equals("admin") && userpw.equals("1234")){
        // session 보안용
        session.setAttribute("userid",userid);
        response.sendRedirect("7_session_success.jsp");
    }else{
        response.sendRedirect("7_session_fail.jsp");
    }

%>
<html>
<head>
    <title>session</title>
</head>
<body>

</body>
</html>
