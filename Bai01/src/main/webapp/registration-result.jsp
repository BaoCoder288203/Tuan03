<%@ page import="fit.iuh.se.tuan03.entity.Student" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Registration Result</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #e6f3ff;
            margin: 0;
            padding: 20px;
        }
        .result-container {
            max-width: 800px;
            margin: 0 auto;
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        h1 {
            text-align: center;
            color: #333;
            margin-bottom: 30px;
        }
        .info-section {
            margin-bottom: 20px;
            padding: 15px;
            background-color: #f9f9f9;
            border-radius: 5px;
        }
        .info-section h3 {
            color: #2c5aa0;
            margin-top: 0;
        }
        .info-item {
            margin-bottom: 10px;
        }
        .info-label {
            font-weight: bold;
            color: #333;
        }
        .back-link {
            text-align: center;
            margin-top: 30px;
        }
        .back-link a {
            background-color: #4CAF50;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 5px;
        }
        .back-link a:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <div class="result-container">
        <h1>Registration Successful!</h1>
        
        <%
            Student student = (Student) request.getAttribute("student");
            if (student != null) {
        %>
        
        <div class="info-section">
            <h3>Personal Information</h3>
            <div class="info-item">
                <span class="info-label">First Name:</span> <%= student.getFirstName() %>
            </div>
            <div class="info-item">
                <span class="info-label">Last Name:</span> <%= student.getLastName() %>
            </div>
            <div class="info-item">
                <span class="info-label">Birth Date:</span> <%= student.getBirthDate() %>
            </div>
            <div class="info-item">
                <span class="info-label">Email:</span> <%= student.getEmail() %>
            </div>
            <div class="info-item">
                <span class="info-label">Mobile Number:</span> <%= student.getMobileNumber() %>
            </div>
            <div class="info-item">
                <span class="info-label">Gender:</span> <%= student.getGender() %>
            </div>
            <div class="info-item">
                <span class="info-label">Address:</span> <%= student.getAddress() %>
            </div>
        </div>
        
        <div class="info-section">
            <h3>Hobbies</h3>
            <div class="info-item">
                <span class="info-label">Selected Hobbies:</span> 
                <%= student.getHobbies() != null ? String.join(", ", student.getHobbies()) : "None" %>
            </div>
        </div>
        
        <div class="info-section">
            <h3>Course Information</h3>
            <div class="info-item">
                <span class="info-label">Course Applied:</span> <%= student.getCourseApplied() %>
            </div>
        </div>
        
        <%
            } else {
        %>
        <div class="info-section">
            <p>No student information found.</p>
        </div>
        <%
            }
        %>
        
        <div class="back-link">
            <a href="<%= request.getContextPath() %>/">Back to Registration Form</a>
        </div>
    </div>
</body>
</html>
