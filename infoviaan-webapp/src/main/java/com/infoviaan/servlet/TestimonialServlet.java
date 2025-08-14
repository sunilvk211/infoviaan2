package com.infoviaan.servlet;

import com.infoviaan.dao.TestimonialDAO;
import com.infoviaan.model.Testimonial;
import com.infoviaan.util.DatabaseConnection;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

public class TestimonialServlet extends HttpServlet {
    private TestimonialDAO testimonialDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        DatabaseConnection.initialize(getServletContext());
        testimonialDAO = new TestimonialDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        try {
            List<Testimonial> testimonials = testimonialDAO.getAllTestimonials();
            request.setAttribute("testimonials", testimonials);
            request.getRequestDispatcher("jsp/testimonials.jsp").forward(request, response);
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, 
                             "Database error occurred");
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String studentName = request.getParameter("studentName");
        String studentDesignation = request.getParameter("studentDesignation");
        String studentCompany = request.getParameter("studentCompany");
        String testimonialText = request.getParameter("testimonialText");
        String ratingStr = request.getParameter("rating");
        String studentImage = request.getParameter("studentImage");
        
        // Validate input
        if (studentName == null || testimonialText == null || ratingStr == null ||
            studentName.trim().isEmpty() || testimonialText.trim().isEmpty()) {
            
            request.setAttribute("error", "Please fill in all required fields.");
            doGet(request, response);
            return;
        }
        
        try {
            int rating = Integer.parseInt(ratingStr);
            if (rating < 1 || rating > 5) {
                throw new NumberFormatException();
            }
            
            Testimonial testimonial = new Testimonial();
            testimonial.setStudentName(studentName.trim());
            testimonial.setStudentDesignation(studentDesignation != null ? studentDesignation.trim() : "");
            testimonial.setStudentCompany(studentCompany != null ? studentCompany.trim() : "");
            testimonial.setTestimonialText(testimonialText.trim());
            testimonial.setRating(rating);
            testimonial.setStudentImage(studentImage != null ? studentImage.trim() : "");
            testimonial.setFeatured(false); // New testimonials are not featured by default
            
            boolean success = testimonialDAO.addTestimonial(testimonial);
            
            if (success) {
                request.setAttribute("success", "Thank you for your testimonial!");
            } else {
                request.setAttribute("error", "Failed to submit testimonial. Please try again.");
            }
            
            doGet(request, response);
            
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error occurred. Please try again.");
            doGet(request, response);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Please provide a valid rating (1-5).");
            doGet(request, response);
        }
    }
}