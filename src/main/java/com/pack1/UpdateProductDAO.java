package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class UpdateProductDAO {

	public int updateProduct(ProductBean pb) {
		int rowCount =0;
		
		Connection con = DBConnect.Connect();
		try {
			PreparedStatement pstmt = con.prepareStatement("update product set pprice=?,pqty=? where pcode=?");
			
			pstmt.setString(1, pb.getPprice());
			pstmt.setInt(2, pb.getPqty());
			pstmt.setString(3, pb.getPcode());
			
			rowCount = pstmt.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return rowCount;
	}
	
}
