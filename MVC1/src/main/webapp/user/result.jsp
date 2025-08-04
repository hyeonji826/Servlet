<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.koreait.mvc1.data.MemberDTO"%>
<%@ page import="com.koreait.mvc1.data.MemberDAO"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%
    request.setCharacterEncoding("UTF-8");
    // action 으로 join을 통해 값을 request 함. --> 해킹 기본 방어
    String action = request.getParameter("action");
    request.setAttribute("action",action);

    // DTO 객체 생성
    MemberDTO dto = new MemberDTO();
    MemberDAO dao = new MemberDAO();
%>
<html>
<head>
    <title>result</title>
</head>
<body>
<c:choose>
    <%-- 회원가입 --%>
    <c:when test="${action eq 'join'}">
        <%
            dto.setUserid(request.getParameter("userid"));
            dto.setUserpw(request.getParameter("userpw"));
            dto.setName(request.getParameter("name"));
            dto.setHp(request.getParameter("hp"));
            dto.setEmail(request.getParameter("email"));
            dto.setGender(request.getParameter("gender"));
            dto.setSsn1(request.getParameter("ssn1"));
            dto.setSsn2(request.getParameter("ssn2"));
            dto.setZipcode(request.getParameter("zipcode"));
            dto.setAddress1(request.getParameter("address1"));
            dto.setAddress2(request.getParameter("address2"));
            dto.setAddress3(request.getParameter("address3"));
            boolean success = dao.insertMember(dto);
            request.setAttribute("success", success);
        %>
        <c:choose>
            <c:when test="${success}">
                <h2>회원가입 성공!</h2>
                <p><a href="login.jsp">로그인</a></p>
            </c:when>
            <c:otherwise>
                <h2>회원가입 실패!</h2>
                <p><a href="join.jsp">회원가입</a></p>
            </c:otherwise>
        </c:choose>
    </c:when>
    <%-- 로그인 --%>
    <c:when test="${action eq 'login'}">
        <%
            String userid = request.getParameter("userid");
            String userpw = request.getParameter("userpw");
            MemberDTO loginUser = dao.login(userid, userpw);

            if (loginUser != null) {
                session.setAttribute("user", loginUser);
                request.setAttribute("loginUser", loginUser);
            }
        %>
        <c:choose>
            <c:when test="${not empty loginUser}">
                <h2>${loginUser.userid}(${loginUser.name})님, 로그인 성공!😝😝</h2>
                <p>
                    [<a href="logout.jsp">로그아웃</a>] |
                    [<a href="info.jsp">정보수정</a>] |
                    [<a href="leave.jsp">회원탈퇴</a>]
                </p>
            </c:when>
            <c:otherwise>
                <h2>로그인 실패! 😫😫</h2>
                <p>아이디 또는 비밀번호가 올바르지 않습니다.</p>
                <p><a href="login.jsp">로그인</a></p>
            </c:otherwise>
        </c:choose>
    </c:when>
    <%-- 회원정보 수정 --%>
    <c:when test="${action eq 'info'}">
        <%
            dto.setUserid(request.getParameter("userid"));
            dto.setUserpw(request.getParameter("userpw"));
            dto.setName(request.getParameter("name"));
            dto.setHp(request.getParameter("hp"));
            dto.setEmail(request.getParameter("email"));
            dto.setGender(request.getParameter("gender"));
            dto.setSsn1(request.getParameter("ssn1"));
            dto.setSsn2(request.getParameter("ssn2"));
            dto.setZipcode(request.getParameter("zipcode"));
            dto.setAddress1(request.getParameter("address1"));
            dto.setAddress2(request.getParameter("address2"));
            dto.setAddress3(request.getParameter("address3"));
            boolean update = dao.updateMember(dto);
            request.setAttribute("update", update);

            if(update) {
                session.setAttribute("user", dto);
            }
        %>
        <c:choose>
            <c:when test="${update}">
                <h2>회원정보 수정 완료!</h2>
                <p><a href="login.jsp">로그인</a></p>
            </c:when>
            <c:otherwise>
                <h2>회원정보 수정 실패!</h2>
            </c:otherwise>
        </c:choose>
    </c:when>
    <%-- 회원탈퇴 --%>
    <c:when test="${action eq 'leave'}">
        <%
            MemberDTO user = (MemberDTO) session.getAttribute("user");
            boolean deleted = false;
            if (user != null) {
                deleted = dao.deleteMember(user.getUserid());
                session.invalidate();
            }
            request.setAttribute("deleted", deleted);
        %>
        <c:choose>
            <c:when test="${deleted}">
                <h2>회원탈퇴 완료!</h2>
                <p><a href="login.jsp">로그인</a></p>
            </c:when>
            <c:otherwise>
                <h2>회원탈퇴 실패!</h2>
            </c:otherwise>
        </c:choose>
    </c:when>
    <%-- 그 외 잘못된 요청 --%>
    <c:otherwise>
        <h2>잘못된 요청입니다.⚠️⚠️</h2>
    </c:otherwise>
</c:choose>
</body>
</html>
