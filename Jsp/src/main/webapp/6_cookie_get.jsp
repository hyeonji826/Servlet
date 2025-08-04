<%--
    cookie_get.jsp
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    // 쿠키가 만약 있다면 가져오게 만듦
    Cookie[] cookies = request.getCookies();
    if(cookies != null){
        for(Cookie cookie:cookies){
            String cookieName = cookie.getName();
            if(cookieName.equals("userid")){
                String cookieValue = cookie.getValue();
                out.print("userid 쿠키의 값: "+ cookieValue);
            }
        }
    }else {
        out.print("쿠키가 존재하지 않습니다.");
    }
%>
<html>
<head>
    <title>Title</title>
</head>
<body>
<h2>쿠키 가져오기</h2>
</body>
</html>
