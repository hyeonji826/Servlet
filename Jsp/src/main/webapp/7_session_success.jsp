<%--
    7_session_success.jsp
    세션의 유무 판단
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    if(session.getAttribute("userid")==null){
        response.sendRedirect("7_session.jsp");
    }
    // userid는 세션안의 객체를 가져오는거기때문에 형변환해야함.
    String userid = (String)session.getAttribute("userid");
%>
<html>
<head>
    <title>session</title>
</head>
<body>
<h2>환영합니다 :)</h2>
<p><%=userid%>님 로그인되었습니다.</p>
<p>[<a href="7_session_logout.jsp">로그아웃</a>]</p>
</body>
</html>
