package com.pack2;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import com.pack1.DBConnect;
import com.pack1.ProductBean;

public class CustomerUpdateProductDAO {

	public int updateBuyProduct(ProductBean pb) {
		int rowCount =0;
		
		Connection con = DBConnect.Connect();
		try {
			PreparedStatement pstmt = con.prepareStatement("update product set pqty=pqty-? where pcode=?");
			
			pstmt.setInt(1, pb.getPqty());
			pstmt.setString(2, pb.getPcode());
			
			rowCount = pstmt.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return rowCount;
	}
}
