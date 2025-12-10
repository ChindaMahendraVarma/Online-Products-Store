package com.pack1;

import java.io.IOException;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/aps")
public class AddProductServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) 
			throws ServletException, IOException 
	{
		try
		{
			HttpSession session = req.getSession(false);
			if(session == null) {
				req.getRequestDispatcher("AdminLogin.html").forward(req, resp);
			}
			else {
			
				ProductBean pb = new ProductBean();
				
				pb.setPcode(req.getParameter("pcode"));
				pb.setPname(req.getParameter("pname"));
				pb.setPcompany(req.getParameter("pcompany"));
				pb.setPprice(req.getParameter("pprice"));
				pb.setPqty(Integer.parseInt(req.getParameter("pqty")));
				
				int rowCount = new AddProductDAO().insertProduct(pb);
				
				if(rowCount>0) {
					req.setAttribute("msg", "Products Added to the elementary");
					req.getRequestDispatcher("AddProduct.jsp").forward(req, resp);
				}
//				else {
//					throw new RuntimeException("Product Inventory not Updated!!");
//				}
				
			}
		}
		catch(Exception e) {
			req.setAttribute("msg", "Duplicate product ID are Not allowed !!!");
			req.getRequestDispatcher("Error.jsp").forward(req, resp);
			}
	}
	
}
