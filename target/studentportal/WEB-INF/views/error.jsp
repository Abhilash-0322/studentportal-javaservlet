<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error - Student Portal</title>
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
            max-width: 600px;
            width: 100%;
            background: white;
            border-radius: 10px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            overflow: hidden;
        }
        .header {
            background: linear-gradient(135deg, #dc3545 0%, #c82333 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }
        .error-icon {
            font-size: 60px;
            margin-bottom: 15px;
        }
        .header h1 {
            margin-bottom: 10px;
            font-size: 28px;
        }
        .content {
            padding: 40px;
            text-align: center;
        }
        .error-message {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
            padding: 20px;
            border-radius: 5px;
            margin-bottom: 25px;
            font-size: 16px;
            line-height: 1.6;
        }
        .error-code {
            color: #999;
            font-size: 14px;
            margin-bottom: 20px;
        }
        .actions {
            display: flex;
            gap: 10px;
            justify-content: center;
            flex-wrap: wrap;
        }
        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            font-weight: 600;
            text-decoration: none;
            display: inline-block;
            transition: all 0.3s;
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
        .details {
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #e0e0e0;
        }
        .details-toggle {
            background: none;
            border: none;
            color: #667eea;
            cursor: pointer;
            text-decoration: underline;
            font-size: 14px;
        }
        .details-content {
            display: none;
            margin-top: 15px;
            padding: 15px;
            background-color: #f8f9fa;
            border-radius: 5px;
            text-align: left;
            font-family: monospace;
            font-size: 12px;
            overflow-x: auto;
        }
        .details-content.show {
            display: block;
        }
    </style>
    <script>
        function toggleDetails() {
            var details = document.getElementById('errorDetails');
            details.classList.toggle('show');
        }
    </script>
</head>
<body>
    <div class="container">
        <div class="header">
            <div class="error-icon">⚠</div>
            <h1>Oops! Something went wrong</h1>
        </div>
        
        <div class="content">
            <!-- Display error message -->
            <div class="error-message">
                <c:choose>
                    <c:when test="${not empty errorMessage}">
                        <c:out value="${errorMessage}" />
                    </c:when>
                    <c:when test="${not empty pageContext.exception}">
                        <c:out value="${pageContext.exception.message}" />
                    </c:when>
                    <c:otherwise>
                        An unexpected error occurred. Please try again later.
                    </c:otherwise>
                </c:choose>
            </div>
            
            <!-- Error code if available -->
            <c:if test="${not empty pageContext.errorData.statusCode}">
                <div class="error-code">
                    Error Code: <c:out value="${pageContext.errorData.statusCode}" />
                </div>
            </c:if>
            
            <!-- Action buttons -->
            <div class="actions">
                <a href="javascript:history.back()" class="btn btn-secondary">Go Back</a>
                <a href="${pageContext.request.contextPath}/login.jsp" class="btn btn-primary">Go to Login</a>
            </div>
            
            <!-- Technical details (collapsible) -->
            <c:if test="${not empty pageContext.exception}">
                <div class="details">
                    <button class="details-toggle" onclick="toggleDetails()">
                        Show Technical Details
                    </button>
                    <div id="errorDetails" class="details-content">
                        <strong>Exception Type:</strong> <c:out value="${pageContext.exception.class.name}" /><br/>
                        <strong>Message:</strong> <c:out value="${pageContext.exception.message}" /><br/>
                        <c:if test="${not empty pageContext.errorData.requestURI}">
                            <strong>Request URI:</strong> <c:out value="${pageContext.errorData.requestURI}" /><br/>
                        </c:if>
                        <c:if test="${not empty pageContext.errorData.servletName}">
                            <strong>Servlet:</strong> <c:out value="${pageContext.errorData.servletName}" /><br/>
                        </c:if>
                    </div>
                </div>
            </c:if>
        </div>
    </div>
</body>
</html>
