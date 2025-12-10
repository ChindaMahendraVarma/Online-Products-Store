<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>


<center>
	<h1>
		<%
			session.invalidate();
			out.println("User Logged Out Sucessfully!!!");
		%>
	</h1>
	<jsp:include page="index.html"></jsp:include>
	

</body>
</html>