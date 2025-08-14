package com.infoviaan.model;

import java.sql.Timestamp;

public class Enrollment {
    private int id;
    private int courseId;
    private String studentName;
    private String studentEmail;
    private String studentPhone;
    private String studentQualification;
    private Timestamp enrollmentDate;
    private String status;
    private String paymentStatus;

    // Default constructor
    public Enrollment() {}

    // Constructor
    public Enrollment(int courseId, String studentName, String studentEmail, 
                     String studentPhone, String studentQualification) {
        this.courseId = courseId;
        this.studentName = studentName;
        this.studentEmail = studentEmail;
        this.studentPhone = studentPhone;
        this.studentQualification = studentQualification;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getCourseId() { return courseId; }
    public void setCourseId(int courseId) { this.courseId = courseId; }

    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }

    public String getStudentEmail() { return studentEmail; }
    public void setStudentEmail(String studentEmail) { this.studentEmail = studentEmail; }

    public String getStudentPhone() { return studentPhone; }
    public void setStudentPhone(String studentPhone) { this.studentPhone = studentPhone; }

    public String getStudentQualification() { return studentQualification; }
    public void setStudentQualification(String studentQualification) { this.studentQualification = studentQualification; }

    public Timestamp getEnrollmentDate() { return enrollmentDate; }
    public void setEnrollmentDate(Timestamp enrollmentDate) { this.enrollmentDate = enrollmentDate; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getPaymentStatus() { return paymentStatus; }
    public void setPaymentStatus(String paymentStatus) { this.paymentStatus = paymentStatus; }

    @Override
    public String toString() {
        return "Enrollment{" +
                "id=" + id +
                ", studentName='" + studentName + '\'' +
                ", studentEmail='" + studentEmail + '\'' +
                ", status='" + status + '\'' +
                '}';
    }
}