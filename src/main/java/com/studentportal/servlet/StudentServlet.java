package com.studentportal.servlet;

import com.studentportal.model.Student;
import com.studentportal.store.StudentStore;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.regex.Pattern;

/**
 * StudentServlet handles all student-related requests.
 * Supports actions: view, edit, update, and drop course.
 * Implements basic session-based authentication.
 */
public class StudentServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    // Simple email validation pattern
    private static final Pattern EMAIL_PATTERN = Pattern.compile(
        "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"
    );
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check for session (simple authentication check)
        if (!isUserLoggedIn(request)) {
            // Redirect to login page if not logged in
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        // Handle missing or invalid action
        if (action == null || action.trim().isEmpty()) {
            action = "view"; // Default action
        }
        
        try {
            switch (action.toLowerCase()) {
                case "view":
                    handleViewAction(request, response);
                    break;
                case "edit":
                    handleEditAction(request, response);
                    break;
                case "dropcourse":
                    handleDropCourseAction(request, response);
                    break;
                case "logout":
                    handleLogout(request, response);
                    break;
                default:
                    request.setAttribute("errorMessage", "Invalid action: " + action);
                    request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Check for session
        if (!isUserLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if (action == null || action.trim().isEmpty()) {
            request.setAttribute("errorMessage", "No action specified");
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
            return;
        }
        
        try {
            if ("update".equalsIgnoreCase(action)) {
                handleUpdateAction(request, response);
            } else {
                request.setAttribute("errorMessage", "Invalid POST action: " + action);
                request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", "An error occurred: " + e.getMessage());
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
        }
    }
    
    /**
     * Handle view action - display student profile
     */
    private void handleViewAction(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String studentId = request.getParameter("id");
        
        // If no ID provided, use the logged-in user's ID
        if (studentId == null || studentId.trim().isEmpty()) {
            HttpSession session = request.getSession(false);
            if (session != null) {
                studentId = (String) session.getAttribute("loggedInUserId");
            }
        }
        
        // Validate student ID
        if (studentId == null || studentId.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Student ID is required");
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
            return;
        }
        
        // Fetch student from store
        Student student = StudentStore.getStudentById(studentId);
        
        if (student == null) {
            request.setAttribute("errorMessage", "Student not found with ID: " + studentId);
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
            return;
        }
        
        // Set student as request attribute and forward to profile JSP
        request.setAttribute("student", student);
        request.getRequestDispatcher("/WEB-INF/views/profile.jsp").forward(request, response);
    }
    
    /**
     * Handle edit action - display edit form
     */
    private void handleEditAction(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String studentId = request.getParameter("id");
        
        // Validate student ID
        if (studentId == null || studentId.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Student ID is required");
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
            return;
        }
        
        // Fetch student from store
        Student student = StudentStore.getStudentById(studentId);
        
        if (student == null) {
            request.setAttribute("errorMessage", "Student not found with ID: " + studentId);
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
            return;
        }
        
        // Set student as request attribute and forward to edit JSP
        request.setAttribute("student", student);
        request.getRequestDispatcher("/WEB-INF/views/edit.jsp").forward(request, response);
    }
    
    /**
     * Handle update action - process form submission
     */
    private void handleUpdateAction(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String studentId = request.getParameter("id");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        
        // Validate student ID
        if (studentId == null || studentId.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Student ID is required");
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
            return;
        }
        
        // Validate email format
        if (email == null || email.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Email is required");
            request.setAttribute("student", StudentStore.getStudentById(studentId));
            request.getRequestDispatcher("/WEB-INF/views/edit.jsp").forward(request, response);
            return;
        }
        
        if (!EMAIL_PATTERN.matcher(email).matches()) {
            request.setAttribute("errorMessage", "Invalid email format");
            request.setAttribute("student", StudentStore.getStudentById(studentId));
            request.getRequestDispatcher("/WEB-INF/views/edit.jsp").forward(request, response);
            return;
        }
        
        // Validate phone
        if (phone == null || phone.trim().isEmpty()) {
            request.setAttribute("errorMessage", "Phone number is required");
            request.setAttribute("student", StudentStore.getStudentById(studentId));
            request.getRequestDispatcher("/WEB-INF/views/edit.jsp").forward(request, response);
            return;
        }
        
        // Update student contact information
        boolean success = StudentStore.updateStudentContact(studentId, email, phone);
        
        if (!success) {
            request.setAttribute("errorMessage", "Failed to update student information");
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
            return;
        }
        
        // Redirect to view page after successful update (POST-Redirect-GET pattern)
        response.sendRedirect(request.getContextPath() + "/student?action=view&id=" + studentId + "&updated=true");
    }
    
    /**
     * Handle drop course action (bonus feature)
     */
    private void handleDropCourseAction(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String studentId = request.getParameter("id");
        String courseName = request.getParameter("course");
        
        if (studentId == null || courseName == null) {
            request.setAttribute("errorMessage", "Student ID and course name are required");
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
            return;
        }
        
        // Remove course from student
        boolean success = StudentStore.removeCourseFromStudent(studentId, courseName);
        
        if (success) {
            // Redirect back to profile with success message
            response.sendRedirect(request.getContextPath() + "/student?action=view&id=" + studentId + "&dropped=true");
        } else {
            request.setAttribute("errorMessage", "Failed to drop course");
            request.getRequestDispatcher("/WEB-INF/views/error.jsp").forward(request, response);
        }
    }
    
    /**
     * Handle logout action
     */
    private void handleLogout(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }
    
    /**
     * Check if user is logged in by checking session
     */
    private boolean isUserLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("loggedInUserId") != null;
    }
}
