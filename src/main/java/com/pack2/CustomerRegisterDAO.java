package com.pack2;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

public class CustomerRegisterDAO {

	
	public int insertCustomer(CustomerBean cb) {
		int rowCount=0;
		
		Connection con = DBConnect.Connect();
		
		try {
			PreparedStatement pstmt = con.prepareStatement("insert into customer values (?,?,?,?,?,?,?)");
			
			pstmt.setString(1, cb.getUname());
			pstmt.setString(2, cb.getPwd());
			pstmt.setString(3, cb.getFname());
			pstmt.setString(4, cb.getLname());
			pstmt.setString(5, cb.getAddr());
			pstmt.setString(6, cb.getMail());
			pstmt.setString(7, cb.getPhnum());
			
			rowCount = pstmt.executeUpdate();
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} 
		
		return rowCount;
	}
	
}
