package com.pack2;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class BuyProductDAO {

	public int updateQty(int quantity,String pcode) {
		int rowCount = 0;
		
		Connection con = DBConnect.Connect();
		try {
			PreparedStatement pstmt = con.prepareStatement("update product set pqty=pqty-? where pcode=?");
			
			pstmt.setInt(1, quantity);
			pstmt.setString(2, pcode);
			
			rowCount = pstmt.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return rowCount;
	}
	
}
