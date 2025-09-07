<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login Result</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 20px;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }
        
        .container {
            background-color: white;
            border: 2px solid #28a745;
            border-radius: 8px;
            padding: 30px;
            width: 400px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            text-align: center;
        }
        
        .success {
            color: #28a745;
            font-size: 24px;
            margin-bottom: 20px;
        }
        
        .error {
            color: #dc3545;
            font-size: 24px;
            margin-bottom: 20px;
        }
        
        .back-btn {
            background-color: #007bff;
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
            text-decoration: none;
            display: inline-block;
            margin-top: 20px;
        }
        
        .back-btn:hover {
            background-color: #0056b3;
        }
    </style>
</head>
<body>
<fmt:setBundle basename="resource" scope="session"/>

<div class="container">
    <%
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        // Simple validation
        if (username != null && password != null && 
            username.equals("admin") && password.equals("123456")) {
    %>
        <div class="success">✓ <fmt:message key="loginSuccess" /></div>
        <p><fmt:message key="welcome" />: <%= username %></p>
    <%
        } else {
    %>
        <div class="error">✗ <fmt:message key="loginError" /></div>
        <p><fmt:message key="invalidCredentials" /></p>
    <%
        }
    %>
    
    <a href="index.jsp" class="back-btn"><fmt:message key="backToLogin" /></a>
</div>

</body>
</html>
