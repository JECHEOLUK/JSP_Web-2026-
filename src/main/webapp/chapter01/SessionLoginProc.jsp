<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>SessionLoginProc</title>
<link rel="stylesheet" type="text/css" href="../css/table.css">

</head>
<body>
<%
request.setCharacterEncoding("utf-8");
//Requset 영역에서 받음
String id= request.getParameter("id");
String pass=request.getParameter("pass");
// session 영역 저장
session.setAttribute("id", id);
session.setAttribute("pass", pass);
//5초 세션영역 저장
session.setMaxInactiveInterval(5);

%>
<h2><%= id %>님 환영합니다.</h2>
<a href="SessionShopping.jsp">SolShop</a>
<!-- 5초뒤에 세션영역 저장된 정보 소멸 -->
<%-- 세션유지시간: <%=session.getMaxInactiveInterval(5) %> --%>
<%-- 세션유지시간: <%=session.getMaxInactiveInterval(-1) %> 무제한(브라우저 닫을 때 까지) --%>
<%-- 세션유지시간: <%=session.getMaxInactiveInterval(604800) %> --%>  <!-- 7일 -->
</body>
</html>