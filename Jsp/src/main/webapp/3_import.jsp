<%--
    import는 가장 최상위에 써주는 것을 권장함
--%>
<%@ page import="java.util.Arrays" %>
<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Import</title>
</head>
<body>
<%
    List<String> list = Arrays.asList("apple","banana","orange","melon");
%>
<h2>select 태그에 list의 값을 반복문으로 생성</h2>
<select>
<% for (int i=0; i< list.size();i++){ %>
    <%-- html코드와 jsp코드가 합쳐지기 때문에 아래처럼 출력자를 사용해야함.--%>
    <option value="<%=list.get(i)%>"><%=list.get(i)%></option>;
<% } %>
</select>
</body>
</html>
