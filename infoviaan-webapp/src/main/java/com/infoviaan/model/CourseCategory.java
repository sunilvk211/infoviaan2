package com.infoviaan.model;

import java.sql.Timestamp;

public class CourseCategory {
    private int id;
    private String name;
    private String description;
    private String icon;
    private String colorCode;
    private Timestamp createdAt;

    // Default constructor
    public CourseCategory() {}

    // Constructor
    public CourseCategory(int id, String name, String description, String icon, String colorCode) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.icon = icon;
        this.colorCode = colorCode;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getIcon() { return icon; }
    public void setIcon(String icon) { this.icon = icon; }

    public String getColorCode() { return colorCode; }
    public void setColorCode(String colorCode) { this.colorCode = colorCode; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    @Override
    public String toString() {
        return "CourseCategory{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", description='" + description + '\'' +
                '}';
    }
}