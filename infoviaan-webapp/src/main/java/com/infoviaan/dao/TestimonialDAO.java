package com.infoviaan.dao;

import com.infoviaan.model.Testimonial;
import com.infoviaan.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TestimonialDAO {
    
    public List<Testimonial> getAllTestimonials() throws SQLException {
        List<Testimonial> testimonials = new ArrayList<>();
        String sql = "SELECT * FROM testimonials ORDER BY created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Testimonial testimonial = mapResultSetToTestimonial(rs);
                testimonials.add(testimonial);
            }
        }
        return testimonials;
    }
    
    public List<Testimonial> getFeaturedTestimonials() throws SQLException {
        List<Testimonial> testimonials = new ArrayList<>();
        String sql = "SELECT * FROM testimonials WHERE is_featured = true ORDER BY created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Testimonial testimonial = mapResultSetToTestimonial(rs);
                testimonials.add(testimonial);
            }
        }
        return testimonials;
    }
    
    public boolean addTestimonial(Testimonial testimonial) throws SQLException {
        String sql = "INSERT INTO testimonials (student_name, student_designation, student_company, " +
                    "testimonial_text, rating, student_image, is_featured) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, testimonial.getStudentName());
            stmt.setString(2, testimonial.getStudentDesignation());
            stmt.setString(3, testimonial.getStudentCompany());
            stmt.setString(4, testimonial.getTestimonialText());
            stmt.setInt(5, testimonial.getRating());
            stmt.setString(6, testimonial.getStudentImage());
            stmt.setBoolean(7, testimonial.isFeatured());
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    private Testimonial mapResultSetToTestimonial(ResultSet rs) throws SQLException {
        Testimonial testimonial = new Testimonial();
        testimonial.setId(rs.getInt("id"));
        testimonial.setStudentName(rs.getString("student_name"));
        testimonial.setStudentDesignation(rs.getString("student_designation"));
        testimonial.setStudentCompany(rs.getString("student_company"));
        testimonial.setTestimonialText(rs.getString("testimonial_text"));
        testimonial.setRating(rs.getInt("rating"));
        testimonial.setStudentImage(rs.getString("student_image"));
        testimonial.setFeatured(rs.getBoolean("is_featured"));
        testimonial.setCreatedAt(rs.getTimestamp("created_at"));
        return testimonial;
    }
}