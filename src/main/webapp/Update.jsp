<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<style>
body {
    margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
    background: url('https://images.pexels.com/photos/376533/pexels-photo-376533.jpeg?cs=srgb&dl=pexels-maumascaro-376533.jpg&fm=jpg') no-repeat center center fixed;
    background-size: cover;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    color: #fff;
}
.container {
    background: rgba(0, 0, 0, 0.5);
    padding: 50px;
    border-radius: 15px;
    text-align: center;
    box-shadow: 0 8px 30px rgba(0,0,0,0.5);
}
h1 {
    font-size: 28px;
    margin-bottom: 30px;
    color: #ffeb3b;
    text-shadow: 2px 2px 6px rgba(0,0,0,0.7);
}
a {
    display: block;
    margin: 15px 0;
    padding: 10px 25px;
    background-color: rgba(78, 115, 223, 0.8);
    color: #fff;
    text-decoration: none;
    border-radius: 8px;
    font-size: 18px;
    transition: 0.3s;
}
a:hover {
    background-color: rgba(46, 89, 217, 0.9);
}
</style>
</head>
<body>

<div class="container">
<%
AdminBean ab  = (AdminBean)session.getAttribute("AdminBean");
String data = (String)request.getAttribute("msg");
out.println("<h1>Hello "+ab.getA_fname()+"<br><br>"+data+"</h1>");
%>

<a href="AddProduct.html">Add Product</a>
<a href="View1">View Product</a>
<a href="logout">Log Out</a>

</div>

</body>
</html>
