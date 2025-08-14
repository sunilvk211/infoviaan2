package com.infoviaan.dao;

import com.infoviaan.model.ContactInquiry;
import com.infoviaan.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ContactDAO {
    
    public boolean saveContactInquiry(ContactInquiry inquiry) throws SQLException {
        String sql = "INSERT INTO contact_inquiries (name, email, phone, subject, message, inquiry_type) " +
                    "VALUES (?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            stmt.setString(1, inquiry.getName());
            stmt.setString(2, inquiry.getEmail());
            stmt.setString(3, inquiry.getPhone());
            stmt.setString(4, inquiry.getSubject());
            stmt.setString(5, inquiry.getMessage());
            stmt.setString(6, inquiry.getInquiryType());
            
            int result = stmt.executeUpdate();
            
            if (result > 0) {
                try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        inquiry.setId(generatedKeys.getInt(1));
                    }
                }
                return true;
            }
        }
        return false;
    }
    
    public List<ContactInquiry> getAllInquiries() throws SQLException {
        List<ContactInquiry> inquiries = new ArrayList<>();
        String sql = "SELECT * FROM contact_inquiries ORDER BY created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                ContactInquiry inquiry = mapResultSetToContactInquiry(rs);
                inquiries.add(inquiry);
            }
        }
        return inquiries;
    }
    
    public List<ContactInquiry> getInquiriesByType(String inquiryType) throws SQLException {
        List<ContactInquiry> inquiries = new ArrayList<>();
        String sql = "SELECT * FROM contact_inquiries WHERE inquiry_type = ? ORDER BY created_at DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, inquiryType);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    ContactInquiry inquiry = mapResultSetToContactInquiry(rs);
                    inquiries.add(inquiry);
                }
            }
        }
        return inquiries;
    }
    
    public boolean updateInquiryStatus(int inquiryId, String status) throws SQLException {
        String sql = "UPDATE contact_inquiries SET status = ? WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, status);
            stmt.setInt(2, inquiryId);
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    private ContactInquiry mapResultSetToContactInquiry(ResultSet rs) throws SQLException {
        ContactInquiry inquiry = new ContactInquiry();
        inquiry.setId(rs.getInt("id"));
        inquiry.setName(rs.getString("name"));
        inquiry.setEmail(rs.getString("email"));
        inquiry.setPhone(rs.getString("phone"));
        inquiry.setSubject(rs.getString("subject"));
        inquiry.setMessage(rs.getString("message"));
        inquiry.setInquiryType(rs.getString("inquiry_type"));
        inquiry.setStatus(rs.getString("status"));
        inquiry.setCreatedAt(rs.getTimestamp("created_at"));
        return inquiry;
    }
}