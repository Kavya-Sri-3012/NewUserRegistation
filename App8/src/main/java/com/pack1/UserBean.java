package com.pack1;

public class UserBean
{
	private String U_name,U_pwd,U_fname,U_lname,u_mail,U_ph;
	 public UserBean() {}
	public UserBean(String u_name, String u_pwd, String u_fname, String u_lname, String u_mail, String u_ph) {
		super();
		U_name = u_name;
		U_pwd = u_pwd;
		U_fname = u_fname;
		U_lname = u_lname;
		this.u_mail = u_mail;
		U_ph = u_ph;
	}
	public String getU_name() {
		return U_name;
	}
	public void setU_name(String u_name) {
		U_name = u_name;
	}
	public String getU_pwd() {
		return U_pwd;
	}
	public void setU_pwd(String u_pwd) {
		U_pwd = u_pwd;
	}
	public String getU_fname() {
		return U_fname;
	}
	public void setU_fname(String u_fname) {
		U_fname = u_fname;
	}
	public String getU_lname() {
		return U_lname;
	}
	public void setU_lname(String u_lname) {
		U_lname = u_lname;
	}
	public String getU_mail() {
		return u_mail;
	}
	public void setU_mail(String u_mail) {
		this.u_mail = u_mail;
	}
	public String getU_ph() {
		return U_ph;
	}
	public void setU_ph(String u_ph) {
		U_ph = u_ph;
	}
	@Override
	public String toString() {
		return "UserBean [U_name=" + U_name + ", U_pwd=" + U_pwd + ", U_fname=" + U_fname + ", U_lname=" + U_lname
				+ ", u_mail=" + u_mail + ", U_ph=" + U_ph + "]";
	}
	

}
