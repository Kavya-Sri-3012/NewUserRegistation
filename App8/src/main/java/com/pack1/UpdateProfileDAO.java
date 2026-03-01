package com.pack1;

import java.sql.Connection;
import java.sql.PreparedStatement;

public class UpdateProfileDAO
{
	public int updateData(UserBean ub)
	{
		int rowCount=0;
		
		try 
		{
			Connection con=DBconnect.connect();
			PreparedStatement pstm=con.prepareStatement(" update registetion set FIRSTNAME=?,LASTNAME=?,EMAIL_ID=?,PHONE=? where USERNAME=?");
			pstm.setString(1, ub.getU_fname());
			pstm.setString(2, ub.getU_lname());
			pstm.setString(3, ub.getU_mail());
			pstm.setString(4, ub.getU_ph());
			pstm.setString(5, ub.getU_name());
			  rowCount=pstm.executeUpdate();
			
		}
		catch(Exception e)
		{
			e.printStackTrace();
		}
		return rowCount;
	}

}
