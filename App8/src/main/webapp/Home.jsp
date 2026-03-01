<%@page import="com.pack1.UserBean" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home</title>

<style>
body {
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #667eea, #764ba2);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.container {
    background: #ffffff;
    padding: 50px;
    width: 420px;
    border-radius: 15px;
    box-shadow: 0 20px 40px rgba(0,0,0,0.2);
    text-align: center;
}

h1 {
    color: #333;
    font-size: 22px;
    margin-bottom: 30px;
}

.welcome {
    font-size: 18px;
    font-weight: 600;
    color: #444;
    margin-bottom: 30px;
}

a {
    display: block;
    text-decoration: none;
    padding: 12px;
    margin: 12px 0;
    border-radius: 8px;
    font-size: 16px;
    font-weight: 500;
    transition: 0.3s ease;
}

.view-btn {
    background-color: #4e73df;
    color: white;
}

.view-btn:hover {
    background-color: #2e59d9;
}

.edit-btn {
    background-color: #1cc88a;
    color: white;
}

.edit-btn:hover {
    background-color: #17a673;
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
%>

<div class="container">
    <div class="welcome">
        <% if(ub != null){ %>
            Welcome : <%= ub.getU_fname() %> !!!
        <% } else { %>
            User not found!
        <% } %>
    </div>

    <a href="view" class="view-btn">View Profile</a>
    <a href="edit" class="edit-btn">Edit Profile</a>
    <a href="Logout" class="logout-btn">Logout</a>
</div>

</body>
</html>