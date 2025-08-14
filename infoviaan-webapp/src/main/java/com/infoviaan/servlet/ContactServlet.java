package com.infoviaan.servlet;

import com.infoviaan.dao.ContactDAO;
import com.infoviaan.model.ContactInquiry;
import com.infoviaan.util.DatabaseConnection;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

public class ContactServlet extends HttpServlet {
    private ContactDAO contactDAO;
    
    @Override
    public void init() throws ServletException {
        super.init();
        DatabaseConnection.initialize(getServletContext());
        contactDAO = new ContactDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        // Show contact form
        request.getRequestDispatcher("jsp/contact.jsp").forward(request, response);
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String subject = request.getParameter("subject");
        String message = request.getParameter("message");
        String inquiryType = request.getParameter("inquiry_type");
        
        // Validate input
        if (name == null || email == null || subject == null || message == null ||
            name.trim().isEmpty() || email.trim().isEmpty() || 
            subject.trim().isEmpty() || message.trim().isEmpty()) {
            
            request.setAttribute("error", "Please fill in all required fields.");
            request.getRequestDispatcher("jsp/contact.jsp").forward(request, response);
            return;
        }
        
        // Validate email format
        String emailRegex = "^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$";
        if (!email.matches(emailRegex)) {
            request.setAttribute("error", "Please enter a valid email address.");
            request.getRequestDispatcher("jsp/contact.jsp").forward(request, response);
            return;
        }
        
        try {
            ContactInquiry inquiry = new ContactInquiry();
            inquiry.setName(name.trim());
            inquiry.setEmail(email.trim());
            inquiry.setPhone(phone != null ? phone.trim() : "");
            inquiry.setSubject(subject.trim());
            inquiry.setMessage(message.trim());
            inquiry.setInquiryType(inquiryType != null ? inquiryType : "General");
            
            boolean success = contactDAO.saveContactInquiry(inquiry);
            
            if (success) {
                response.setContentType("application/json");
                response.getWriter().write("{\"success\": true, \"message\": \"Thank you for your inquiry! We will get back to you soon.\"}");
            } else {
                response.setContentType("application/json");
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.getWriter().write("{\"success\": false, \"message\": \"Failed to submit inquiry. Please try again.\"}");
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
            response.setContentType("application/json");
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"success\": false, \"message\": \"Database error occurred. Please try again.\"}");
        }
    }
}