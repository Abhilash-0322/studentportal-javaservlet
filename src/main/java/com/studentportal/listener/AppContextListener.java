package com.studentportal.listener;

import com.studentportal.store.StudentStore;

import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;

/**
 * Application context listener that initializes the student data store
 * when the web application starts.
 */
public class AppContextListener implements ServletContextListener {
    
    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("===================================");
        System.out.println("Student Portal Application Starting");
        System.out.println("===================================");
        
        // Initialize the student store with sample data
        StudentStore.initializeData();
        
        System.out.println("Application initialized successfully!");
        System.out.println("===================================");
    }
    
    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        System.out.println("===================================");
        System.out.println("Student Portal Application Stopping");
        System.out.println("===================================");
    }
}
