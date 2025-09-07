<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Login Form</title>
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
            border: 2px solid #87CEEB;
            border-radius: 8px;
            padding: 30px;
            width: 400px;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        
        .language-section {
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid #ddd;
        }
        
        .language-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        
        .language-label {
            font-weight: bold;
            color: #333;
            margin-right: 15px;
        }
        
        .radio-group {
            display: flex;
            gap: 15px;
            margin-right: 15px;
        }
        
        .radio-group label {
            display: flex;
            align-items: center;
            font-weight: normal;
            cursor: pointer;
        }
        
        .radio-group input[type="radio"] {
            margin-right: 5px;
            accent-color: #007bff;
        }
        
        .select-btn {
            background-color: #e9ecef;
            color: #333;
            border: 1px solid #ced4da;
            padding: 6px 12px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 14px;
        }
        
        .select-btn:hover {
            background-color: #dee2e6;
        }
        
        .login-section {
            margin-top: 20px;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        .form-group label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
            color: #333;
        }
        
        .form-group input[type="text"],
        .form-group input[type="password"] {
            width: 100%;
            padding: 8px 12px;
            border: 1px solid #ced4da;
            border-radius: 4px;
            font-size: 14px;
            box-sizing: border-box;
        }
        
        .form-group input[type="text"]:focus,
        .form-group input[type="password"]:focus {
            outline: none;
            border-color: #007bff;
            box-shadow: 0 0 0 2px rgba(0,123,255,0.25);
        }
        
        .login-btn {
            width: 100%;
            background-color: #e9ecef;
            color: #333;
            border: 1px solid #ced4da;
            padding: 10px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            margin-top: 10px;
        }
        
        .login-btn:hover {
            background-color: #dee2e6;
        }
    </style>
</head>
<body>
<c:set var="languageCode" value="${param.radlanguageCode}" />
<c:if test="${not empty languageCode}">
    <fmt:setLocale value="${languageCode}" scope="session"/>
</c:if>
<c:if test="${empty languageCode}">
    <fmt:setLocale value="vi" scope="session"/>
</c:if>
<fmt:setBundle basename="resource" scope="session"/>

<div class="container">
    <form action="index.jsp" method="post">
        <div class="language-section">
            <div class="language-row">
                <span class="language-label">
                    <fmt:message key="languageMessage" />
                </span>
                <div class="radio-group">
                    <label>
                        <input type="radio" name="radlanguageCode" value="vi"
                               <c:if test="${languageCode == 'vi'}">checked</c:if>/>
                        <fmt:message key="vn" />
                    </label>
                    <label>
                        <input type="radio" name="radlanguageCode" value="en"
                               <c:if test="${languageCode == 'en'}">checked</c:if>/>
                        <fmt:message key="en" />
                    </label>
                </div>
                <button type="submit" class="select-btn">
                    <fmt:message key="chooseButton" />
                </button>
            </div>
        </div>
    </form>
    
    <!-- Login Form Section -->
    <div class="login-section">
        <form action="login.jsp" method="post">
            <div class="form-group">
                <label for="username">
                    <fmt:message key="username" />
                </label>
                <input type="text" id="username" name="username">
            </div>
            
            <div class="form-group">
                <label for="password">
                    <fmt:message key="pass" />
                </label>
                <input type="password" id="password" name="password">
            </div>
            
            <button type="submit" class="login-btn">
                <fmt:message key="login" />
            </button>
        </form>
    </div>
</div>

</body>
</html>