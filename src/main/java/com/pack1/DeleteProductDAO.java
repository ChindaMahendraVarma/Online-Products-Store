package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class DeleteProductDAO {

	public int deleteProduct(String code) {
		int rowCount= 0 ;
		
		Connection con = DBConnect.Connect();
		try {
			PreparedStatement pstmt = con.prepareStatement("delete from product where pcode=?");
			
			pstmt.setString(1,code);
			
			
			rowCount = pstmt.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return rowCount;
		
	}
}
