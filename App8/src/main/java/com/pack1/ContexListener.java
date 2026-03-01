
package com.pack1;

import javax.servlet.ServletContextAttributeEvent;
import javax.servlet.ServletContextAttributeListener;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
//@WebListener
public class ContexListener implements ServletContextListener,ServletContextAttributeListener
{
	public void contexInitialized(ServletContextEvent sce)
	{
		System.out.println("Context object Created");
		System.out.println("Application Deployed :"+sce.getServletContext().getServerInfo());
	}
	
	public void contexDestroyed(ServletContextEvent sce)
	{
		System.out.println("Create object destroyed");
		
	}
	public void attributeAdded(ServletContextAttributeEvent scae)
	{
		System.out.println("Attribute added to the context object"+scae.getName());
	}
	public void attributeRemoved(ServletContextAttributeEvent scae)
	{
		System.out.println("Attribute removed from the context object");
	}

}
