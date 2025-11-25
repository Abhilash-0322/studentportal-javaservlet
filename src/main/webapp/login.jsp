<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Student Portal</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .container {
            max-width: 450px;
            width: 100%;
            background: white;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            overflow: hidden;
        }
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 40px 30px;
            text-align: center;
        }
        .header h1 {
            margin-bottom: 10px;
            font-size: 32px;
        }
        .header p {
            opacity: 0.9;
            font-size: 14px;
        }
        .content {
            padding: 40px 35px;
        }
        .info-box {
            background-color: #e7f3ff;
            border-left: 4px solid #2196F3;
            padding: 15px;
            margin-bottom: 25px;
            border-radius: 4px;
        }
        .info-box h3 {
            color: #004085;
            font-size: 16px;
            margin-bottom: 10px;
        }
        .info-box p {
            color: #0c5460;
            font-size: 14px;
            margin: 5px 0;
        }
        .student-option {
            background: #f8f9fa;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            padding: 15px;
            margin-bottom: 12px;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }
        .student-option:hover {
            border-color: #667eea;
            background-color: #f0f4ff;
            transform: translateX(5px);
        }
        .student-info {
            flex-grow: 1;
        }
        .student-name {
            font-weight: 600;
            color: #333;
            font-size: 16px;
            margin-bottom: 3px;
        }
        .student-id {
            color: #777;
            font-size: 13px;
        }
        .login-arrow {
            color: #667eea;
            font-size: 20px;
            transition: transform 0.3s;
        }
        .student-option:hover .login-arrow {
            transform: translateX(5px);
        }
        .form-section {
            margin-top: 25px;
            padding-top: 25px;
            border-top: 1px solid #e0e0e0;
        }
        .form-section h3 {
            color: #333;
            font-size: 16px;
            margin-bottom: 15px;
        }
        .form-group {
            margin-bottom: 20px;
        }
        label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #555;
            font-size: 14px;
        }
        select {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #e0e0e0;
            border-radius: 5px;
            font-size: 16px;
            background-color: white;
            cursor: pointer;
            transition: border-color 0.3s;
        }
        select:focus {
            outline: none;
            border-color: #667eea;
        }
        .btn {
            width: 100%;
            padding: 14px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
            text-align: center;
            transition: all 0.3s;
            background-color: #667eea;
            color: white;
        }
        .btn:hover {
            background-color: #5568d3;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }
        .note {
            text-align: center;
            color: #999;
            font-size: 12px;
            margin-top: 20px;
            font-style: italic;
        }
    </style>
    <script>
        function loginAsStudent(studentId) {
            document.getElementById('studentId').value = studentId;
            document.getElementById('loginForm').submit();
        }
    </script>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🎓 Student Portal</h1>
            <p>Welcome! Please select a student to login</p>
        </div>
        
        <div class="content">
            <div class="info-box">
                <h3>Demo Application</h3>
                <p>This is a demonstration application. Click on any student below to login.</p>
            </div>
            
            <!-- Quick Login Options -->
            <div class="student-option" onclick="loginAsStudent('stu1')">
                <div class="student-info">
                    <div class="student-name">John Doe</div>
                    <div class="student-id">ID: stu1</div>
                </div>
                <div class="login-arrow">→</div>
            </div>
            
            <div class="student-option" onclick="loginAsStudent('stu2')">
                <div class="student-info">
                    <div class="student-name">Jane Smith</div>
                    <div class="student-id">ID: stu2</div>
                </div>
                <div class="login-arrow">→</div>
            </div>
            
            <div class="student-option" onclick="loginAsStudent('stu3')">
                <div class="student-info">
                    <div class="student-name">Michael Johnson</div>
                    <div class="student-id">ID: stu3</div>
                </div>
                <div class="login-arrow">→</div>
            </div>
            
            <!-- Alternative: Dropdown Login -->
            <div class="form-section">
                <h3>Or select from dropdown:</h3>
                <form id="loginForm" method="post" action="${pageContext.request.contextPath}/login">
                    <div class="form-group">
                        <label for="studentId">Select Student ID:</label>
                        <select id="studentId" name="studentId" required>
                            <option value="">-- Choose a student --</option>
                            <option value="stu1">stu1 - John Doe</option>
                            <option value="stu2">stu2 - Jane Smith</option>
                            <option value="stu3">stu3 - Michael Johnson</option>
                        </select>
                    </div>
                    <button type="submit" class="btn">Login</button>
                </form>
            </div>
            
            <p class="note">
                Note: This is a demo application with no real authentication
            </p>
        </div>
    </div>
</body>
</html>
