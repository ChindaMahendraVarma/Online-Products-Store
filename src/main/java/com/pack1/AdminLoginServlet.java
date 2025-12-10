package com.pack1;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.Cookie;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/alogin")
public class AdminLoginServlet extends HttpServlet{

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		AdminBean ab = new AdminLoginDAO().checkAdminLogin(req.getParameter("uname"),req.getParameter("upwd"));
		
		if(ab==null)
		{
			req.getRequestDispatcher("AdminLogin.html").forward(req, resp);
		}
		
		else
		{

			HttpSession session=req.getSession();
			session.setAttribute("AdminBean", ab);
			req.getRequestDispatcher("AdminHome.jsp").forward(req, resp);
		}
		
	}
	
}
