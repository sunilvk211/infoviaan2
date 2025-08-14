package com.infoviaan.dao;

import com.infoviaan.model.Enrollment;
import com.infoviaan.util.DatabaseConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EnrollmentDAO {
    
    public boolean enrollStudent(Enrollment enrollment) throws SQLException {
        String sql = "INSERT INTO enrollments (course_id, student_name, student_email, " +
                    "student_phone, student_qualification) VALUES (?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            
            stmt.setInt(1, enrollment.getCourseId());
            stmt.setString(2, enrollment.getStudentName());
            stmt.setString(3, enrollment.getStudentEmail());
            stmt.setString(4, enrollment.getStudentPhone());
            stmt.setString(5, enrollment.getStudentQualification());
            
            int result = stmt.executeUpdate();
            
            if (result > 0) {
                try (ResultSet generatedKeys = stmt.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        enrollment.setId(generatedKeys.getInt(1));
                    }
                }
                return true;
            }
        }
        return false;
    }
    
    public List<Enrollment> getAllEnrollments() throws SQLException {
        List<Enrollment> enrollments = new ArrayList<>();
        String sql = "SELECT * FROM enrollments ORDER BY enrollment_date DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            
            while (rs.next()) {
                Enrollment enrollment = mapResultSetToEnrollment(rs);
                enrollments.add(enrollment);
            }
        }
        return enrollments;
    }
    
    public List<Enrollment> getEnrollmentsByCourse(int courseId) throws SQLException {
        List<Enrollment> enrollments = new ArrayList<>();
        String sql = "SELECT * FROM enrollments WHERE course_id = ? ORDER BY enrollment_date DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setInt(1, courseId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Enrollment enrollment = mapResultSetToEnrollment(rs);
                    enrollments.add(enrollment);
                }
            }
        }
        return enrollments;
    }
    
    public boolean updateEnrollmentStatus(int enrollmentId, String status) throws SQLException {
        String sql = "UPDATE enrollments SET status = ? WHERE id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            
            stmt.setString(1, status);
            stmt.setInt(2, enrollmentId);
            
            return stmt.executeUpdate() > 0;
        }
    }
    
    private Enrollment mapResultSetToEnrollment(ResultSet rs) throws SQLException {
        Enrollment enrollment = new Enrollment();
        enrollment.setId(rs.getInt("id"));
        enrollment.setCourseId(rs.getInt("course_id"));
        enrollment.setStudentName(rs.getString("student_name"));
        enrollment.setStudentEmail(rs.getString("student_email"));
        enrollment.setStudentPhone(rs.getString("student_phone"));
        enrollment.setStudentQualification(rs.getString("student_qualification"));
        enrollment.setEnrollmentDate(rs.getTimestamp("enrollment_date"));
        enrollment.setStatus(rs.getString("status"));
        enrollment.setPaymentStatus(rs.getString("payment_status"));
        return enrollment;
    }
}