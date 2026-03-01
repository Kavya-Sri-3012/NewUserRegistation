<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Profile</title>

<style>
body {
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #11998e, #38ef7d);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.container {
    background: #ffffff;
    width: 500px;
    padding: 40px;
    border-radius: 15px;
    box-shadow: 0 20px 40px rgba(0,0,0,0.2);
}

.title {
    text-align: center;
    font-size: 22px;
    font-weight: 600;
    margin-bottom: 25px;
    color: #333;
}

.profile-row {
    margin: 12px 0;
    padding: 10px;
    background: #f8f9fc;
    border-radius: 6px;
    font-size: 15px;
}

.label {
    font-weight: bold;
    color: #444;
}

a {
    display: block;
    text-decoration: none;
    padding: 12px;
    margin-top: 15px;
    border-radius: 8px;
    text-align: center;
    font-weight: 500;
    transition: 0.3s ease;
}

.edit-btn {
    background-color: #4e73df;
    color: white;
}

.edit-btn:hover {
    background-color: #2e59d9;
}

.logout-btn {
    background-color: #e74a3b;
    color: white;
}

.logout-btn:hover {
    background-color: #c0392b;
}
</style>

</head>
<body>

<%
UserBean ub = (UserBean)application.getAttribute("UserBean");
String fn = (String)request.getAttribute("fname");
%>

<div class="container">

    <div class="title">
        <% if(fn != null){ %>
            This Session Belongs to <%= fn %>
        <% } else { %>
            Session User Not Found
        <% } %>
    </div>

    <% if(ub != null){ 
        String pwd = ub.getU_pwd();
        String confpwd = "";
        if(pwd != null && pwd.length() > 1){
            confpwd = pwd.substring(0,1) + " ******";
        }
    %>

        <div class="profile-row"><span class="label">Username:</span> <%= ub.getU_name() %></div>
        <div class="profile-row"><span class="label">Password:</span> <%= confpwd %></div>
        <div class="profile-row"><span class="label">First Name:</span> <%= ub.getU_fname() %></div>
        <div class="profile-row"><span class="label">Last Name:</span> <%= ub.getU_lname() %></div>
        <div class="profile-row"><span class="label">Email:</span> <%= ub.getU_mail() %></div>
        <div class="profile-row"><span class="label">Phone:</span> <%= ub.getU_ph() %></div>

    <% } else { %>
        <div class="profile-row">User data not available.</div>
    <% } %>

    <a href="edit" class="edit-btn">Edit Profile</a>
    <a href="Logout" class="logout-btn">Logout</a>

</div>

</body>
</html>