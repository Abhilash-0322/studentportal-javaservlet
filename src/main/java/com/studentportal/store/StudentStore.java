package com.studentportal.store;

import com.studentportal.model.Student;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.ConcurrentHashMap;

/**
 * In-memory data store for Student objects.
 * Uses a thread-safe ConcurrentHashMap to store student data.
 */
public class StudentStore {
    
    // Thread-safe map to store students
    private static final Map<String, Student> students = new ConcurrentHashMap<>();
    
    /**
     * Private constructor to prevent instantiation
     */
    private StudentStore() {
    }
    
    /**
     * Initialize the store with sample student data.
     * This method should be called when the application starts.
     */
    public static void initializeData() {
        // Clear existing data
        students.clear();
        
        // Create sample student 1
        Student student1 = new Student(
            "stu1",
            "John Doe",
            "john.doe@university.edu",
            "+1-555-0101",
            Arrays.asList(
                "CS101 - Introduction to Computer Science",
                "MATH201 - Calculus II",
                "ENG105 - English Composition",
                "PHYS201 - Physics I"
            )
        );
        
        // Create sample student 2
        Student student2 = new Student(
            "stu2",
            "Jane Smith",
            "jane.smith@university.edu",
            "+1-555-0102",
            Arrays.asList(
                "CS202 - Data Structures",
                "CS305 - Database Systems",
                "MATH301 - Linear Algebra",
                "HIST101 - World History"
            )
        );
        
        // Create sample student 3
        Student student3 = new Student(
            "stu3",
            "Michael Johnson",
            "michael.johnson@university.edu",
            "+1-555-0103",
            Arrays.asList(
                "CS401 - Software Engineering",
                "CS450 - Operating Systems",
                "BUS201 - Business Management"
            )
        );
        
        // Add students to the store
        students.put(student1.getId(), student1);
        students.put(student2.getId(), student2);
        students.put(student3.getId(), student3);
        
        System.out.println("StudentStore initialized with " + students.size() + " students.");
    }
    
    /**
     * Fetch a student by their ID
     * @param id The student ID
     * @return The Student object or null if not found
     */
    public static Student getStudentById(String id) {
        if (id == null || id.trim().isEmpty()) {
            return null;
        }
        return students.get(id);
    }
    
    /**
     * Update a student's contact information (email and phone)
     * @param id The student ID
     * @param email The new email address
     * @param phone The new phone number
     * @return true if update was successful, false otherwise
     */
    public static boolean updateStudentContact(String id, String email, String phone) {
        if (id == null || id.trim().isEmpty()) {
            return false;
        }
        
        Student student = students.get(id);
        if (student == null) {
            return false;
        }
        
        // Update email if provided
        if (email != null && !email.trim().isEmpty()) {
            student.setEmail(email);
        }
        
        // Update phone if provided
        if (phone != null && !phone.trim().isEmpty()) {
            student.setPhone(phone);
        }
        
        return true;
    }
    
    /**
     * Get all students (for administrative purposes)
     * @return Map of all students
     */
    public static Map<String, Student> getAllStudents() {
        return new HashMap<>(students);
    }
    
    /**
     * Check if a student exists by ID
     * @param id The student ID
     * @return true if student exists, false otherwise
     */
    public static boolean studentExists(String id) {
        return id != null && students.containsKey(id);
    }
    
    /**
     * Remove a course from a student's enrolled courses
     * @param studentId The student ID
     * @param courseName The course name to remove
     * @return true if successful, false otherwise
     */
    public static boolean removeCourseFromStudent(String studentId, String courseName) {
        if (studentId == null || courseName == null) {
            return false;
        }
        
        Student student = students.get(studentId);
        if (student == null) {
            return false;
        }
        
        return student.removeCourse(courseName);
    }
    
    /**
     * Get the total number of students in the store
     * @return The count of students
     */
    public static int getStudentCount() {
        return students.size();
    }
}
