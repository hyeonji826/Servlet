<%--
  response_ok.jsp
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
  String name = request.getParameter("name");
  String age = request.getParameter("age");

  int a = Integer.parseInt(age);

  if(a>19){
    // 주류 구매 페이지로 이동
    response.sendRedirect("5_response_success.jsp");
  }else{
    response.sendRedirect("5_response_fail.jsp");
  }
%>
<html>
<head>
    <title>response</title>
</head>
<body>

</body>
</html>
