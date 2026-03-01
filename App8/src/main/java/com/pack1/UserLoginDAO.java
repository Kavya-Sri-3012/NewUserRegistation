package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class UserLoginDAO 
{
	
	public UserBean checkLogin(String uname,String upwd)
	{
		UserBean ub=null;
		
		try {
			Connection con=DBconnect.connect();
			PreparedStatement pstm=con.prepareStatement("select * from registetion where username=? and password=?");
			pstm.setString(1,uname);
			pstm.setString(2, upwd);

		
		ResultSet rs=pstm.executeQuery();
		
		
		while(rs.next())
		{
			ub=new UserBean();
			
			ub.setU_name(rs.getString(1));
			ub.setU_pwd(rs.getString(2));
			ub.setU_fname(rs.getString(3));
			ub.setU_lname(rs.getString(4));
			ub.setU_mail(rs.getString(5));
			ub.setU_ph(rs.getString(6));
			
			
		}
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return ub;
	}

}
