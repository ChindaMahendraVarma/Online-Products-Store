package com.pack2;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnect {
	
	private static String driverName = "oracle.jdbc.driver.OracleDriver";
	private static String ur1 = "jdbc:oracle:thin:@localhost:1521:orcl";
	private static String userName = "maahiadvjava";
	private static String pwd = "1234";
	private static Connection con;
	
	private DBConnect()
	{
		
	}
	
	static
	{
		try {
			Class.forName(driverName);
			con=DriverManager.getConnection(ur1,userName,pwd);
			
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
	
	public static Connection Connect()
	{
		return con;
	}
	
	
}

