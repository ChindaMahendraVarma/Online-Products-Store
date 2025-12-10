package com.pack2;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

public class CustomerLoginDAO {

	
	
	public CustomerBean Login(String name,String password){
		CustomerBean cb = null;;
		Connection con = DBConnect.Connect();
		
		try {
			PreparedStatement pstmt = con.prepareStatement("select * from customer where uname=? and password=?");
			
			pstmt.setString(1, name);
			pstmt.setString(2, password);
			
			
			ResultSet rs = pstmt.executeQuery();
			
			while(rs.next()) {
				cb = new CustomerBean();
				cb.setUname(rs.getString(1));
				cb.setPwd(rs.getString(2));
				cb.setFname(rs.getString(3));
				cb.setLname(rs.getString(4));
				cb.setAddr(rs.getString(5));
				cb.setMail(rs.getString(6));
				cb.setPhnum(rs.getString(7));
			}
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		return cb;
	}
}
