package com.pack2;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;

import com.pack1.ProductBean;
import com.pack1.UpdateProductDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/ups")
public class CustomerUpdateServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession(false);

		if (session == null) {
			req.getRequestDispatcher("AdminLogin.html").forward(req, resp);
		}

		else {
			String pcode = req.getParameter("pcode");
			ArrayList<ProductBean> al = (ArrayList<ProductBean>) session.getAttribute("ProductList");
			Iterator<ProductBean> i = al.iterator();
			ProductBean pb = null;
			while (i.hasNext()) {
				pb = i.next();
				if (pcode.equals(pb.getPcode())) {
					break;
				}

			}

			pb.setPprice(req.getParameter("pprice"));
			pb.setPqty(Integer.parseInt(req.getParameter("pqty")));

			int rowCount = new CustomerUpdateProductDAO().updateBuyProduct(pb);
			if (rowCount > 0) {

				req.setAttribute("amount",""+(Integer.parseInt(pb.getPprice())) * pb.getPqty());
				req.getRequestDispatcher("OrderConfirmed.jsp").forward(req, resp);
			} else {
				throw new RuntimeException("Product Inventory Updation failed");
			}
		}
	}
}
