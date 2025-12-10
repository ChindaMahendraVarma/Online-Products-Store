<%@page import="com.pack2.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        background-image: url('https://images.unsplash.com/photo-1503264116251-35a269479413');
        background-size: cover;
        background-position: center;
        background-repeat: no-repeat;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        color: white;
    }
    .container {
        background: rgba(0,0,0,0.6);
        padding: 40px;
        border-radius: 15px;
        text-align: center;
        width: 350px;
    }
    .container a {
        display: block;
        margin: 15px 0;
        padding: 12px;
        text-decoration: none;
        color: white;
        background: #007bff;
        border-radius: 8px;
        font-size: 18px;
        transition: 0.3s;
    }
    .container a:hover {
        background: #0056b3;
    }
    h1 {
        margin-bottom: 20px;
    }
</style>
</head>
<body>

<div class="container">
	<h1>
		<%
		CustomerBean ub = (CustomerBean)session.getAttribute("CustomerBean");
		out.println("Welcome "+ub.getFname());
		%>
	</h1>
	<a href="cvp">View Product</a>
	<a href="logout">Log Out</a>
</div>

</body>
</html>
