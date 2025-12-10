<%@page import="com.pack1.ProductBean"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Product</title>
<style>
body {
    margin: 0;
    padding: 0;
    font-family: Arial, sans-serif;
    background: url('https://images.unsplash.com/photo-1495567720989-cebdbdd97913?fm=jpg&q=60&w=3000&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8M3x8c3Vuc2V0JTIwd2FsbHBhcGVyfGVufDB8fDB8fHww') no-repeat center center fixed;
    background-size: cover;
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    color: #fff;
}
.container {
    background: rgba(0, 0, 0, 0); 
    padding: 40px;
    border-radius: 15px;
    text-align: center;
    width: 400px;
}
h1 {
    margin-bottom: 30px;
    font-size: 28px;
    color: #ffeb3b;
    text-shadow: 2px 2px 6px rgba(0,0,0,0.7);
}
form label {
    display: block;
    margin-top: 15px;
    font-size: 18px;
    color: #00ffff; 
}
form input[type="text"] {
    width: 80%;
    padding: 10px;
    margin: 10px 0;
    border-radius: 8px;
    border: 1px solid rgba(255,255,255,0.6);
    background: rgba(255,255,255,0.1);
    color: #ffffe0; 
    font-size: 16px;
}
form input[type="text"]::placeholder {
    color: rgba(255, 255, 224, 0.7);
}
form input[type="submit"] {
    padding: 10px 25px;
    margin-top: 15px;
    border-radius: 8px;
    border: none;
    background-color: rgba(78, 115, 223, 0.8);
    color: #ffeb3b; /* bright yellow button text */
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}
form input[type="submit"]:hover {
    background-color: rgba(46, 89, 217, 0.9);
}
</style>
</head>
<body>

<div class="container">
<%
AdminBean ab = (AdminBean)session.getAttribute("AdminBean");
ProductBean pb = (ProductBean)request.getAttribute("pbitem");	
out.println("<h1>Hello "+ab.getA_fname()+" Please Edit</h1><br><br>");
%>

<form action="update" method="post">
    <label>Product Price</label>
    <input type="text" name="price" value="<%= pb.getPprice()%>"><br>
    <label>Product Quantity</label>
    <input type="text" name="qty" value="<%= pb.getPqty()%>">
    <input type="hidden" name="pcode" value="<%= pb.getPcode()%>"><br>
    <input type="submit" value="Update">
</form>

</div>

</body>
</html>
