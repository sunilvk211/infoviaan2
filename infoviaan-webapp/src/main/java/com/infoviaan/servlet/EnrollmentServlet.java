package com.infoviaan.servlet;

import com.infoviaan.dao.CourseDAO;
import com.infoviaan.dao.EnrollmentDAO;
import com.infoviaan.model.Course;
import com.infoviaan.model.Enrollment;
import com.infoviaan.util.DatabaseConnection;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

public class EnrollmentServlet extends HttpServlet {
    private EnrollmentDAO enrollmentDAO;
    private CourseDAO courseDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        DatabaseConnection.initialize(getServletContext());
        enrollmentDAO = new EnrollmentDAO();
        courseDAO = new CourseDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String courseIdStr = request.getParameter("courseId");
        
        if (courseIdStr != null) {
            try {
                int courseId = Integer.parseInt(courseIdStr);
                Course course = courseDAO.getCourseById(courseId);
                
                if (course != null) {
                    request.setAttribute("course", course);
                    request.getRequestDispatcher("jsp/enrollment.jsp").forward(request, response);
                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND);
                }
            } catch (SQLException e) {
                e.printStackTrace();
                response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            } catch (NumberFormatException e) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST);
            }
        } else {
            response.sendRedirect("index.jsp");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String courseIdStr = request.getParameter("courseId");
        String studentName = request.getParameter("studentName");
        String studentEmail = request.getParameter("studentEmail");
        String studentPhone = request.getParameter("studentPhone");
        String studentQualification = request.getParameter("studentQualification");
        
        // Validate input
        if (courseIdStr == null || studentName == null || studentEmail == null || 
            studentName.trim().isEmpty() || studentEmail.trim().isEmpty()) {
            
            request.setAttribute("error", "Please fill in all required fields.");
            doGet(request, response);
            return;
        }
        
        try {
            int courseId = Integer.parseInt(courseIdStr);
            
            // Check if course exists
            Course course = courseDAO.getCourseById(courseId);
            if (course == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
                return;
            }
            
            // Create enrollment
            Enrollment enrollment = new Enrollment();
            enrollment.setCourseId(courseId);
            enrollment.setStudentName(studentName.trim());
            enrollment.setStudentEmail(studentEmail.trim());
            enrollment.setStudentPhone(studentPhone != null ? studentPhone.trim() : "");
            enrollment.setStudentQualification(studentQualification != null ? studentQualification.trim() : "");
            
            boolean success = enrollmentDAO.enrollStudent(enrollment);
            
            if (success) {
                request.setAttribute("success", true);
                request.setAttribute("course", course);
                request.setAttribute("enrollment", enrollment);
                request.getRequestDispatcher("jsp/enrollment-success.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Failed to process enrollment. Please try again.");
                request.setAttribute("course", course);
                request.getRequestDispatcher("jsp/enrollment.jsp").forward(request, response);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error occurred. Please try again.");
            doGet(request, response);
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST);
        }
    }
}