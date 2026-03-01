<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>

<style>
body {
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #4e73df, #1cc88a);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.container {
    background-color: #ffffff;
    padding: 40px;
    width: 400px;
    border-radius: 12px;
    box-shadow: 0 15px 30px rgba(0,0,0,0.2);
    text-align: center;
}

.container h1 {
    margin-bottom: 10px;
    color: #333;
    font-size: 22px;
}

.session-text {
    font-size: 14px;
    color: #666;
    margin-bottom: 25px;
}

input[type="text"] {
    width: 100%;
    padding: 12px;
    margin: 8px 0 18px 0;
    border: 1px solid #ddd;
    border-radius: 6px;
    font-size: 14px;
    transition: 0.3s;
}

input[type="text"]:focus {
    border-color: #4e73df;
    outline: none;
    box-shadow: 0 0 5px rgba(78,115,223,0.3);
}

input[type="submit"] {
    width: 100%;
    padding: 12px;
    background-color: #4e73df;
    color: white;
    border: none;
    border-radius: 6px;
    font-size: 16px;
    cursor: pointer;
    transition: 0.3s;
}

input[type="submit"]:hover {
    background-color: #2e59d9;
}

label {
    font-weight: 600;
    display: block;
    text-align: left;
    margin-bottom: 5px;
    color: #444;
}
</style>

</head>
<body>

<%
UserBean ub = (UserBean)request.getAttribute("UserBean");
String fn = (String)request.getAttribute("fname");
%>

<div class="container">
    <h1>Edit Profile</h1>
    <div class="session-text">
        <% out.println("This Session belongs to " + fn); %>
    </div>

    <form action="update" method="post">
        <label>First Name</label>
        <input type="text" name="f_name" value="<%=ub.getU_fname()%>">

        <label>Last Name</label>
        <input type="text" name="l_name" value="<%=ub.getU_lname()%>">

        <label>Email</label>
        <input type="text" name="mail_id" value="<%= ub.getU_mail()%>">

        <label>Phone</label>
        <input type="text" name="phone_no" value="<%=ub.getU_ph()%>">

        <input type="submit" value="Update Profile">
    </form>
</div>

</body>
</html>