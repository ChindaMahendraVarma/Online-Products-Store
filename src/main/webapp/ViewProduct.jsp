<%@page import="java.util.Iterator"%>
<%@page import="com.pack1.AdminBean"%>
<%@page import="com.pack1.ProductBean"%>
<%@page import="java.util.ArrayList"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product List</title>
<style>
body {
    background: url('https://i0.wp.com/picjumbo.com/wp-content/uploads/beautiful-beach-free-image-after-sunset-sky-free-photo.jpeg?w=2210&quality=70') no-repeat center center fixed;
    background-size: cover;
    font-family: Arial, sans-serif;
    color: #fff;
    margin: 0;
    padding: 0;
    display: flex;
    justify-content: center;
    align-items: flex-start;
    min-height: 100vh;
    padding-top: 50px;
}
.container {
    background: rgba(0, 0, 0, 0.6);
    padding: 30px;
    border-radius: 15px;
    width: 90%;
    max-width: 1000px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.5);
}
h1 {
    text-align: center;
    text-decoration: underline;
    margin-bottom: 30px;
}
table {
    width: 100%;
    border-collapse: collapse;
    margin-bottom: 20px;
}
th, td {
    padding: 15px 20px; /* increased padding for spacing */
    text-align: center;
    border-bottom: 1px solid rgba(255,255,255,0.3);
    letter-spacing: 1px;
}

/* Set minimum width for columns */
th:nth-child(1), td:nth-child(1) { min-width: 80px; }   /* PCode */
th:nth-child(2), td:nth-child(2) { min-width: 150px; }  /* PName */
th:nth-child(3), td:nth-child(3) { min-width: 120px; }  /* PCompany */
th:nth-child(4), td:nth-child(4) { min-width: 100px; }  /* PPrice */
th:nth-child(5), td:nth-child(5) { min-width: 80px; }   /* PQty */
th:nth-child(6), td:nth-child(6) { min-width: 150px; }  /* Actions */

th {
    background-color: rgba(78, 115, 223, 0.7);
}
tr:nth-child(even) {
    background-color: rgba(255,255,255,0.1);
}
a {
    text-decoration: none;
    padding: 6px 12px;
    border-radius: 6px;
    color: white;
    transition: 0.3s;
}
a[href*='edit'] {
    background-color: #1cc88a;
}
a[href*='edit']:hover {
    background-color: #17a673;
}
a[href*='delete'] {
    background-color: #e74a3b;
}
a[href*='delete']:hover {
    background-color: #c0392b;
}
.logout {
    display: block;
    width: 150px;
    margin: 20px auto 0 auto;
    padding: 10px;
    background-color: #4e73df;
    text-align: center;
    border-radius: 8px;
    transition: 0.3s;
}
.logout:hover {
    background-color: #2e59d9;
}
</style>
</head>
<body>

<div class="container">
<h1>
<%
AdminBean ab = (AdminBean)session.getAttribute("AdminBean");
ArrayList<ProductBean> al = (ArrayList<ProductBean>)session.getAttribute("ProductList");	
out.println("Hello "+ab.getA_fname()+", these are your product details");
%>
</h1>

<%
if(al == null || al.size() == 0){
    out.println("<p style='text-align:center;font-size:18px;'>Product Inventory is Empty :(</p>");
}else{
%>
<table>
<tr>
<th>PCode</th>
<th>PName</th>
<th>PCompany</th>
<th>PPrice</th>
<th>PQty</th>
<th>Actions</th>
</tr>
<%
    Iterator<ProductBean> itr = al.iterator();
    while(itr.hasNext()){
        ProductBean pb = itr.next();
%>
<tr>
<td><%= pb.getPcode() %></td>
<td><%= pb.getPname() %></td>
<td><%= pb.getPcompany() %></td>
<td><%= pb.getPprice() %></td>
<td><%= pb.getPqty() %></td>
<td>
<a href="edit?pcode=<%= pb.getPcode() %>">Edit</a>
<a href="delete?pcode=<%= pb.getPcode() %>">Delete</a>
</td>
</tr>
<%
    }
}
%>
</table>

<a href="logout" class="logout">Log Out</a>
</div>

</body>
</html>
