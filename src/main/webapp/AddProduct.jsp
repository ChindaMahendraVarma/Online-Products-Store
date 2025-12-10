<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="AddProduct.css">
</head>
<body>

<center>
	<h1>
		<%
			AdminBean ab =  (AdminBean)session.getAttribute("AdminBean");
			String data = (String)request.getAttribute("msg");
			out.println(data+" Mr. "+ab.getA_fname()+"<br><br>");
		%>
		
		<a href="AddProduct.html">Add Product</a><br><br>
		<a href="View1">View Product</a><br><br>
		<a href="logout">LogOut</a>
	</h1>
	

</body>
</html>