<%@page import="java.util.Iterator"%>
<%@page import="com.pack2.CustomerBean"%>
<%@page import="com.pack1.ProductBean"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Products</title>
<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        background-image: url('https://media.gettyimages.com/id/637876546/video/4k-time-lapse-of-beautiful-night-sky-milky-way-stars.jpg?s=640x640&k=20&c=Y_SSF0i0ln7nVA3ZeLqYhPJPsmFn4QLATXTc4s6c0II=');
        background-size: cover;
        background-position: center;
        background-repeat: no-repeat;
        min-height: 100vh;
        color: white;
        display: flex;
        justify-content: center;
        align-items: center;
    }
    .container {
        width: 700px;
        background: rgba(0,0,0,0.5);
        padding: 30px;
        border-radius: 15px;
        text-align: center;
    }
    .product {
        background: rgba(255,255,255,0.1);
        padding: 15px;
        border-radius: 10px;
        margin: 15px 0;
        font-size: 18px;
    }
    .product a {
        color: #00d4ff;
        font-weight: bold;
        text-decoration: none;
        margin-left: 10px;
        transition: 0.3s;
    }
    .product a:hover {
        color: #0099cc;
    }
    a.logout {
        display: inline-block;
        margin-top: 20px;
        padding: 10px 20px;
        background: #ff4747;
        color: white;
        text-decoration: none;
        border-radius: 8px;
        font-size: 18px;
        transition: 0.3s;
    }
    a.logout:hover {
        background: #cc0000;
    }
    h1 {
        margin-bottom: 25px;
    }
</style>
</head>
<body>

<div class="container">
	<h1>
		<%
		CustomerBean cb = (CustomerBean)session.getAttribute("CustomerBean");
		out.println("Hello "+cb.getFname());
		ArrayList<ProductBean> al = (ArrayList<ProductBean>)session.getAttribute("ProductList");
		%>
	</h1>

	<%
	if(al.size()==0){
		out.println("<div class='product'>Product Inventory is Empty</div>");
	} else {
		Iterator<ProductBean> itr = al.iterator();
		while(itr.hasNext()){
			ProductBean pb = itr.next();
			out.println(
				"<div class='product'>"+
				pb.getPcode()+" | "+pb.getPname()+" | "+pb.getPcompany()+" | ₹"+pb.getPprice()+
				"<a href='buyproduct?pcode="+pb.getPcode()+"'>Buy</a>"+
				"</div>"
			);
		}
	}
	%>

	<a class="logout" href="logout">Log Out</a>
</div>

</body>
</html>
