package com.pack2;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;

import com.pack1.ProductBean;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
@WebServlet("/buyproduct")
public class BuyProductServlet extends HttpServlet {

	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		
		HttpSession session = req.getSession(false);
		
		if(session == null) {
			req.getRequestDispatcher("CustomerLogin.html").forward(req, resp);
		}
		else {
			String pcode=req.getParameter("pcode");
			ArrayList<ProductBean> al = (ArrayList<ProductBean>)session.getAttribute("ProductList");
			Iterator<ProductBean> i = al.iterator();
			ProductBean pb = null;
			while(i.hasNext()) {
				pb = i.next();
				if(pcode.equals(pb.getPcode())) {
					break;
				}
			}
			req.setAttribute("pbitem", pb);
			req.getRequestDispatcher("BuyProduct.jsp").forward(req, resp);
			
		}
	}
}
