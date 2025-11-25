<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Student Profile - Student Portal</title>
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
        }
        .container {
            max-width: 800px;
            margin: 0 auto;
            background: white;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            overflow: hidden;
        }
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }
        .header h1 {
            margin-bottom: 10px;
            font-size: 28px;
        }
        .header p {
            opacity: 0.9;
        }
        .content {
            padding: 30px;
        }
        .success-message, .info-message {
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            font-weight: 500;
        }
        .success-message {
            background-color: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }
        .info-message {
            background-color: #cce5ff;
            color: #004085;
            border: 1px solid #b8daff;
        }
        .profile-section {
            margin-bottom: 30px;
        }
        .profile-section h2 {
            color: #667eea;
            margin-bottom: 20px;
            font-size: 22px;
            border-bottom: 2px solid #667eea;
            padding-bottom: 10px;
        }
        .profile-field {
            display: flex;
            padding: 12px 0;
            border-bottom: 1px solid #e0e0e0;
        }
        .profile-field:last-child {
            border-bottom: none;
        }
        .profile-label {
            font-weight: 600;
            color: #555;
            width: 150px;
            flex-shrink: 0;
        }
        .profile-value {
            color: #333;
            flex-grow: 1;
        }
        .courses-list {
            list-style: none;
        }
        .course-item {
            background: #f8f9fa;
            padding: 12px 15px;
            margin-bottom: 10px;
            border-radius: 5px;
            border-left: 4px solid #667eea;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .course-name {
            flex-grow: 1;
        }
        .drop-course-btn {
            background-color: #dc3545;
            color: white;
            border: none;
            padding: 6px 12px;
            border-radius: 4px;
            cursor: pointer;
            font-size: 12px;
            transition: background-color 0.3s;
            text-decoration: none;
        }
        .drop-course-btn:hover {
            background-color: #c82333;
        }
        .button-group {
            display: flex;
            gap: 10px;
            margin-top: 30px;
        }
        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s;
            text-align: center;
        }
        .btn-primary {
            background-color: #667eea;
            color: white;
        }
        .btn-primary:hover {
            background-color: #5568d3;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }
        .btn-secondary {
            background-color: #6c757d;
            color: white;
        }
        .btn-secondary:hover {
            background-color: #5a6268;
        }
        .empty-courses {
            text-align: center;
            padding: 30px;
            color: #999;
            font-style: italic;
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>Student Profile</h1>
            <p>View and manage your information</p>
        </div>
        
        <div class="content">
            <!-- Success message if profile was updated -->
            <c:if test="${param.updated == 'true'}">
                <div class="success-message">
                    ✓ Profile updated successfully!
                </div>
            </c:if>
            
            <!-- Info message if course was dropped -->
            <c:if test="${param.dropped == 'true'}">
                <div class="info-message">
                    ℹ Course dropped successfully!
                </div>
            </c:if>
            
            <!-- Basic Information Section -->
            <div class="profile-section">
                <h2>Basic Information</h2>
                <div class="profile-field">
                    <span class="profile-label">Student ID:</span>
                    <span class="profile-value"><c:out value="${student.id}" /></span>
                </div>
                <div class="profile-field">
                    <span class="profile-label">Name:</span>
                    <span class="profile-value"><c:out value="${student.name}" /></span>
                </div>
                <div class="profile-field">
                    <span class="profile-label">Email:</span>
                    <span class="profile-value"><c:out value="${student.email}" /></span>
                </div>
                <div class="profile-field">
                    <span class="profile-label">Phone:</span>
                    <span class="profile-value"><c:out value="${student.phone}" /></span>
                </div>
            </div>
            
            <!-- Enrolled Courses Section -->
            <div class="profile-section">
                <h2>Enrolled Courses</h2>
                <c:choose>
                    <c:when test="${empty student.courses}">
                        <div class="empty-courses">
                            No courses enrolled yet.
                        </div>
                    </c:when>
                    <c:otherwise>
                        <ul class="courses-list">
                            <c:forEach var="course" items="${student.courses}">
                                <li class="course-item">
                                    <span class="course-name"><c:out value="${course}" /></span>
                                    <a href="${pageContext.request.contextPath}/student?action=dropcourse&id=${student.id}&course=${course}" 
                                       class="drop-course-btn"
                                       onclick="return confirm('Are you sure you want to drop this course? (This is a demo action)');">
                                        Drop
                                    </a>
                                </li>
                            </c:forEach>
                        </ul>
                    </c:otherwise>
                </c:choose>
            </div>
            
            <!-- Action Buttons -->
            <div class="button-group">
                <a href="${pageContext.request.contextPath}/student?action=edit&id=${student.id}" 
                   class="btn btn-primary">
                    Edit Profile
                </a>
                <a href="${pageContext.request.contextPath}/student?action=logout" 
                   class="btn btn-secondary"
                   onclick="return confirm('Are you sure you want to logout?');">
                    Logout
                </a>
            </div>
        </div>
    </div>
</body>
</html>
