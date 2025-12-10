package com.pack2;

import java.io.IOException;
import java.util.ArrayList;

import com.pack1.ProductBean;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/cvp")
public class CustomerViewProductServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) 
			throws ServletException, IOException {
		
		HttpSession session = req.getSession(false);
		if(session==null) {
			req.getRequestDispatcher("CustomerLogin.html").forward(req, resp);
			
		}
		else {
			ArrayList<ProductBean>  al =new CustomerViewProductDAO().custViewProduct();
			session.setAttribute("ProductList", al);
			req.getRequestDispatcher("custviewproduct.jsp").forward(req, resp);
		}
	}
}
