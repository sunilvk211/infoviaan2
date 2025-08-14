package com.infoviaan.model;

import java.sql.Timestamp;

public class Testimonial {
    private int id;
    private String studentName;
    private String studentDesignation;
    private String studentCompany;
    private String testimonialText;
    private int rating;
    private String studentImage;
    private boolean isFeatured;
    private Timestamp createdAt;

    // Default constructor
    public Testimonial() {}

    // Constructor
    public Testimonial(String studentName, String studentDesignation, String studentCompany,
                      String testimonialText, int rating, String studentImage, boolean isFeatured) {
        this.studentName = studentName;
        this.studentDesignation = studentDesignation;
        this.studentCompany = studentCompany;
        this.testimonialText = testimonialText;
        this.rating = rating;
        this.studentImage = studentImage;
        this.isFeatured = isFeatured;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getStudentName() { return studentName; }
    public void setStudentName(String studentName) { this.studentName = studentName; }

    public String getStudentDesignation() { return studentDesignation; }
    public void setStudentDesignation(String studentDesignation) { this.studentDesignation = studentDesignation; }

    public String getStudentCompany() { return studentCompany; }
    public void setStudentCompany(String studentCompany) { this.studentCompany = studentCompany; }

    public String getTestimonialText() { return testimonialText; }
    public void setTestimonialText(String testimonialText) { this.testimonialText = testimonialText; }

    public int getRating() { return rating; }
    public void setRating(int rating) { this.rating = rating; }

    public String getStudentImage() { return studentImage; }
    public void setStudentImage(String studentImage) { this.studentImage = studentImage; }

    public boolean isFeatured() { return isFeatured; }
    public void setFeatured(boolean isFeatured) { this.isFeatured = isFeatured; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    @Override
    public String toString() {
        return "Testimonial{" +
                "id=" + id +
                ", studentName='" + studentName + '\'' +
                ", studentCompany='" + studentCompany + '\'' +
                ", rating=" + rating +
                '}';
    }
}