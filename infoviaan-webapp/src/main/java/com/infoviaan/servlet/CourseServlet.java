package com.infoviaan.servlet;

import com.infoviaan.dao.CourseDAO;
import com.infoviaan.model.Course;
import com.infoviaan.util.DatabaseConnection;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

public class CourseServlet extends HttpServlet {
    private CourseDAO courseDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        DatabaseConnection.initialize(getServletContext());
        courseDAO = new CourseDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String category = request.getParameter("category");
        String courseIdStr = request.getParameter("id");
        
        try {
            if ("details".equals(action) && courseIdStr != null) {
                // Show course details
                int courseId = Integer.parseInt(courseIdStr);
                Course course = courseDAO.getCourseById(courseId);
                
                if (course != null) {
                    request.setAttribute("course", course);
                    request.getRequestDispatcher("jsp/course-details.jsp").forward(request, response);
                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND);
                }
            } else if (category != null && !category.isEmpty()) {
                // Show courses by category
                List<Course> courses = courseDAO.getCoursesByCategory(category);
                request.setAttribute("courses", courses);
                request.setAttribute("category", category);
                request.getRequestDispatcher("jsp/courses.jsp").forward(request, response);
            } else {
                // Show all courses
                List<Course> courses = courseDAO.getAllCourses();
                request.setAttribute("courses", courses);
                request.getRequestDispatcher("jsp/courses.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, 
                             "Database error occurred");
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, 
                             "Invalid course ID");
        }
    }
}