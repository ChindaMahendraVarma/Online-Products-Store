package com.pack2;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/clogin")
public class CustomerLoginServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		CustomerBean cb =   new CustomerLoginDAO().Login(req.getParameter("cname"), req.getParameter("cpwd"));
		
		
			if(cb==null) {
				req.getRequestDispatcher("Customer.html").forward(req, resp);
			}
			
			else {
				HttpSession session = req.getSession();
				session.setAttribute("CustomerBean", cb);
				req.getRequestDispatcher("CustomerLogin.jsp").forward(req, resp);
			}
		
	}
	
}
