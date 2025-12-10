package com.pack2;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;  
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
@WebServlet("/custreg")
public class CustomerRegisterServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		CustomerBean cb = new CustomerBean();
		cb.setUname(req.getParameter("cname"));
		cb.setPwd(req.getParameter("cpwd"));
		cb.setFname(req.getParameter("cfname"));
		cb.setLname(req.getParameter("clname"));
		cb.setAddr(req.getParameter("caddr"));
		cb.setMail(req.getParameter("cmail"));
		cb.setPhnum(req.getParameter("cphn"));
		
		
		int rowCount = new CustomerRegisterDAO().insertCustomer(cb);
		
		if(rowCount<=0) {
			req.getRequestDispatcher("CustomerRegister.html").forward(req, resp);
		}
		else {
			PrintWriter pw= resp.getWriter();
			resp.setContentType("text/html");
			pw.println("<center><h2>Registration Sucessfull</h3></center>");
			req.getRequestDispatcher("CustomerLogin.html").include(req, resp);
			
		}
		
	}
}
