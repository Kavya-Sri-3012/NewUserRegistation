package com.pack1;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
@WebServlet("/reg")

public class UserRegistationServlet extends HttpServlet
{

	protected void doPost(HttpServletRequest req,HttpServletResponse res)throws ServletException,IOException
	{
		UserBean bean=new UserBean();
		
		bean.setU_name(req.getParameter("uname"));
		bean.setU_pwd(req.getParameter("upwd"));
		bean.setU_fname(req.getParameter("ufname"));
		bean.setU_lname(req.getParameter("ulname"));
		bean.setU_mail(req.getParameter("umail"));
		bean.setU_ph(req.getParameter("uphone"));
		
		UserRegisterDAO dao_obj=new UserRegisterDAO();
		int rowCount=dao_obj.insert_NewUserRecord(bean);
		if(rowCount==0)
		{
			req.setAttribute("msg", "data not inseeted");
			req.getRequestDispatcher("register.jsp").forward(req, res);
			
		}
		else
		{
			req.setAttribute("msg", "record inserted in the database");
			req.getRequestDispatcher("register.jsp").forward(req, res);
		}
				
	}
}
