package com.pack1;

import java.io.IOException;

import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.Cookie;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
@WebServlet("/edit")
public class EditProfileServlet extends HttpServlet
{
	protected void doGet(HttpServletRequest req,HttpServletResponse res) throws ServletException, IOException
	{
		Cookie arr[]=req.getCookies();
		String fname=null;
		if(arr==null)
		{
			req.setAttribute("msg", "Session expired!!");
			req.getRequestDispatcher("register.jsp").forward(req, res);
		}
		else 
		{
			for(Cookie c:arr)
			{
				if("ck1".equals(c.getName()))
				{
					fname=c.getValue();
					ServletContext servletContext = req.getServletContext();
					UserBean ub = (UserBean)servletContext.getAttribute("UserBean");
					System.out.println("user bean id edit profile"+ub);
					req.setAttribute("fname", fname);
					req.setAttribute("UserBean", ub);
					req.getRequestDispatcher("EditProfile.jsp").forward(req, res);
							
				}
			}
			
			
			
		}
	}

}
