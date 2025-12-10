package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class AddProductDAO { 

	public int insertProduct(ProductBean pb) throws Exception {
		int rowCount = 0;
		Connection con = DBConnect.Connect();
		try {
			PreparedStatement pstmt = con.prepareStatement("insert into product values(?,?,?,?,?)");
			
			pstmt.setString(1, pb.getPcode());
			pstmt.setString(2,pb.getPname());
			pstmt.setString(3,pb.getPcompany());
			pstmt.setString(4,pb.getPprice());
			pstmt.setInt(5,pb.getPqty());
			
			rowCount = pstmt.executeUpdate();
		} catch (SQLException e) {
			// e.printStackTrace();
			throw e;
		}
		
		return rowCount;
	}
	
}
