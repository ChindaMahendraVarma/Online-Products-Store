<%@page import="com.pack2.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Order Success</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        background-image: url('https://www.shutterstock.com/image-photo/sun-sets-behind-mountain-ranges-600nw-2479236003.jpg');
        background-size: cover;
        background-position: center;
        background-repeat: no-repeat;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        color: white;
        text-align: center;
    }
    .box {
        background: rgba(0,0,0,0.05);
        padding: 40px;
        border-radius: 15px;
        width: 450px;
    }
    h1 {
        margin-bottom: 25px;
    }
    a {
        display: block;
        margin: 12px 0;
        padding: 12px;
        background: #00bfff;
        color: white;
        text-decoration: none;
        border-radius: 8px;
        font-size: 18px;
        transition: 0.3s;
    }
    a:hover {
        background: #008ccc;
    }
</style>
</head>
<body>

<div class="box">
	<h1>
		<%
			CustomerBean cb = (CustomerBean)session.getAttribute("CustomerBean");
			int amount = Integer.parseInt((String)request.getAttribute("amount"));
			out.println("Hello "+cb.getFname()+"<br><br>");
			out.println("You have Charged "+amount+"/Rs<br><br>");
			out.println("Your order placed Successfully!!!");
		%>
	</h1>

	<a href="cvp">View Product</a>
	<a href="logout">Log Out</a>
</div>

</body>
</html>
