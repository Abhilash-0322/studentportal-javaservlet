package com.studentportal.model;

import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;

/**
 * Student model class representing a student entity.
 * Contains basic information and enrolled courses.
 */
public class Student implements Serializable {
    private static final long serialVersionUID = 1L;

    private String id;
    private String name;
    private String email;
    private String phone;
    private List<String> courses;

    /**
     * Default constructor
     */
    public Student() {
        this.courses = new ArrayList<>();
    }

    /**
     * Parameterized constructor for creating a student with all fields
     */
    public Student(String id, String name, String email, String phone, List<String> courses) {
        this.id = id;
        this.name = name;
        this.email = email;
        this.phone = phone;
        this.courses = courses != null ? new ArrayList<>(courses) : new ArrayList<>();
    }

    /**
     * Constructor without courses (empty list by default)
     */
    public Student(String id, String name, String email, String phone) {
        this(id, name, email, phone, new ArrayList<>());
    }

    // Getters and Setters

    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public List<String> getCourses() {
        return courses;
    }

    public void setCourses(List<String> courses) {
        this.courses = courses != null ? new ArrayList<>(courses) : new ArrayList<>();
    }

    /**
     * Add a course to the student's enrolled courses
     */
    public void addCourse(String course) {
        if (course != null && !course.trim().isEmpty()) {
            this.courses.add(course);
        }
    }

    /**
     * Remove a course from the student's enrolled courses
     */
    public boolean removeCourse(String course) {
        return this.courses.remove(course);
    }

    @Override
    public String toString() {
        return "Student{" +
                "id='" + id + '\'' +
                ", name='" + name + '\'' +
                ", email='" + email + '\'' +
                ", phone='" + phone + '\'' +
                ", courses=" + courses +
                '}';
    }
}
