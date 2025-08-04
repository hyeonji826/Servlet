<%--
    sendRedirect_ok.jsp
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String userid =request.getParameter("userid");
    // request.setAttribute("userid",userid);   --> 전달안됨 / forward 에선 가능함
    // response.sendRedirect("10_sendRedirect_result.jsp");

%>
<html>
<head>
    <title>forward</title>
    <script>
        window.onload=function(){
            document.getElementById("hiddenValue").value ="<%=userid%>"
            document.getElementById("redirectForm").submit();
        }

        // location.href ='10_sendRedirect_result.jsp?userid=',"<userid>" --> 단, 망가질 수 있음.
    </script>
</head>
<body>
<form id="redirectForm" method="post" action="10_sendRedirect_result.jsp">
    <input type="hidden" id="hiddenValue" name="userid" value="">
</form>
</body>
</html>
