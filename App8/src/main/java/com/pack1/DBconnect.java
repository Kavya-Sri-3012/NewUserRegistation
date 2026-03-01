package com.pack1;

import java.sql.Connection;
import java.sql.DriverManager;



public class DBconnect 
{
	private static Connection con=null;
	private void DbConnect() {}
	
	static {
		
		try {
			Class.forName("oracle.jdbc.OracleDriver");
			con=DriverManager.getConnection(DBinfo.url,DBinfo.user,DBinfo.Pwd);
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
	}
	public static Connection connect()
	{
		return con;
	}



}
