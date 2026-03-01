<%@page import="com.pack1.UserBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Status Page</title>

<style>
body {
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    background: linear-gradient(135deg, #36d1dc, #5b86e5);
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.container {
    background: #ffffff;
    width: 450px;
    padding: 40px;
    border-radius: 15px;
    box-shadow: 0 20px 40px rgba(0,0,0,0.2);
    text-align: center;
}

.title {
    font-size: 20px;
    font-weight: 600;
    color: #333;
    margin-bottom: 20px;
}

.message {
    font-size: 16px;
    color: #555;
    margin-bottom: 25px;
    padding: 12px;
    background-color: #f8f9fc;
    border-left: 4px solid #4e73df;
    border-radius: 6px;
}

a {
    display: block;
    text-decoration: none;
    padding: 12px;
    margin: 12px 0;
    border-radius: 8px;
    font-size: 15px;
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
String data = (String)request.getAttribute("msg");
String fn = (String)request.getAttribute("fname");
UserBean ub = (UserBean)application.getAttribute("UserBean");
%>

<div class="container">
    
    <div class="title">
        <% if(fn != null){ %>
            This Session Belongs to <%= fn %>
        <% } else { %>
            Session User Not Found
        <% } %>
    </div>

    <div class="message">
        <% if(data != null){ %>
            <%= data %>
        <% } else { %>
            No message available.
        <% } %>
    </div>

    <a href="view" class="view-btn">View Profile</a>
    <a href="Logout" class="logout-btn">Logout</a>

</div>

</body>
</html>