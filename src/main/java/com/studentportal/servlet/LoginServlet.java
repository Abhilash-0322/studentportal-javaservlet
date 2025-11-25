package com.studentportal.servlet;

import com.studentportal.store.StudentStore;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * LoginServlet handles user authentication (demo purposes).
 * Creates a session for the selected student.
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String studentId = request.getParameter("studentId");
        
        // Validate student ID
        if (studentId == null || studentId.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Please select a student");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }
        
        // Check if student exists
        if (!StudentStore.studentExists(studentId)) {
            request.setAttribute("errorMessage", "Invalid student ID");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }
        
        // Create session and store student ID
        HttpSession session = request.getSession(true);
        session.setAttribute("loggedInUserId", studentId);
        session.setMaxInactiveInterval(30 * 60); // 30 minutes
        
        // Redirect to student profile
        response.sendRedirect(request.getContextPath() + "/student?action=view&id=" + studentId);
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // Redirect GET requests to login page
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }
}
