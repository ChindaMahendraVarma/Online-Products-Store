package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class AdminLoginDAO {

	public AdminBean checkAdminLogin(String name,String pwd) {
		AdminBean ab = null;
		Connection con = DBConnect.Connect();
		try {
			PreparedStatement pstmt = con.prepareStatement("select * from admin where uname=? and password=?");
			
			pstmt.setString(1, name);
			pstmt.setString(2, pwd);
			
			ResultSet rs =  pstmt.executeQuery();
			
			while(rs.next()) {
				ab = new AdminBean();
				ab.setA_name(rs.getString(1));
				ab.setA_pwd(rs.getString(2));
				ab.setA_fname(rs.getString(3));
				ab.setA_lname(rs.getString(4));
				ab.setA_addr(rs.getString(5));
				ab.setA_mail(rs.getString(6));
				ab.setA_phn(rs.getString(7));
				
				
			}
			
			
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		
		
		return ab;
		
	}
	
}
