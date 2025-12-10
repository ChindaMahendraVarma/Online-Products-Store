<%@page import="com.pack1.ProductBean"%>
<%@page import="com.pack2.CustomerBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Buy Product</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        background-image: url('https://imgix.bustle.com/uploads/image/2022/4/13/69dff803-db25-4a13-b87e-95ebc04b476c-moon-knight-episode-3-night-sky-scene.webp?w=374&h=187&fit=crop&crop=faces&dpr=2');
        background-size: cover;
        background-position: center;
        background-repeat: no-repeat;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        color: white;
    }
    .container {
        background: rgba(0,0,0,0.05);
        padding: 40px;
        border-radius: 15px;
        width: 400px;
        text-align: center;
    }
    .container h1 {
        margin-bottom: 20px;
        font-size: 24px;
    }
    form {
        display: flex;
        flex-direction: column;
        align-items: center;
    }
    label {
        width: 100%;
        text-align: left;
        margin-bottom: 5px;
        font-size: 16px;
    }
    input[type="text"] {
        width: 100%;
        padding: 10px;
        border-radius: 8px;
        border: none;
        margin-bottom: 15px;
        font-size: 15px;
    }
    input[type="submit"] {
        padding: 12px 20px;
        background: #00bfff;
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 18px;
        cursor: pointer;
        transition: 0.3s;
        width: 100%;
    }
    input[type="submit"]:hover {
        background: #008ecc;
    }
</style>
</head>
<body>

<div class="container">
	<h1>
	<%
	CustomerBean ab = (CustomerBean)session.getAttribute("CustomerBean");
	ProductBean pb = (ProductBean)request.getAttribute("pbitem");	
	out.println("Hello "+ab.getFname()+" Please Edit");
	%>
	</h1>

	<u>Buy Products</u><br><br>

	<form action="ups" method="post">
		<label>Pcode</label>
		<input type="text" name="pcode">

		<label>PName</label>
		<input type="text" name="pname">

		<label>PCompany</label>
		<input type="text" name="pcompany">

		<label>PPrice</label>
		<input type="text" name="pprice">

		<label>PQty</label>
		<input type="text" name="pqty">

		<input type="submit" value="Buy Product">
	</form>
</div>

</body>
</html>
