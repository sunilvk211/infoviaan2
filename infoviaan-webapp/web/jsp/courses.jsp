<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.infoviaan.model.Course" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Courses - Infoviaan Technologies</title>
    <link rel="stylesheet" href="../css/style.css">
    <link rel="stylesheet" href="../css/animations.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar" id="navbar">
        <div class="nav-container">
            <div class="nav-logo">
                <h2><i class="fas fa-graduation-cap"></i> <a href="../index.jsp" style="text-decoration: none; color: inherit;">Infoviaan Technologies</a></h2>
            </div>
            <div class="nav-menu" id="nav-menu">
                <a href="../index.jsp" class="nav-link">Home</a>
                <a href="../courses" class="nav-link active">Courses</a>
                <a href="../index.jsp#about" class="nav-link">About</a>
                <a href="../index.jsp#testimonials" class="nav-link">Testimonials</a>
                <a href="../index.jsp#contact" class="nav-link">Contact</a>
            </div>
            <div class="nav-toggle" id="nav-toggle">
                <span class="bar"></span>
                <span class="bar"></span>
                <span class="bar"></span>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section class="courses-hero">
        <div class="hero-overlay"></div>
        <div class="container">
            <div style="padding: 8rem 0 4rem; text-align: center; color: white;">
                <h1 style="font-size: 3rem; margin-bottom: 1rem;">
                    <%= request.getAttribute("category") != null ? 
                        request.getAttribute("category") + " Courses" : "All Courses" %>
                </h1>
                <p style="font-size: 1.2rem; opacity: 0.9;">
                    Discover the perfect course to advance your career in technology
                </p>
            </div>
        </div>
    </section>

    <!-- Courses Section -->
    <section style="padding: 6rem 0; background: var(--light-color);">
        <div class="container">
            <div class="courses-grid">
                <%
                List<Course> courses = (List<Course>) request.getAttribute("courses");
                if (courses != null && !courses.isEmpty()) {
                    for (Course course : courses) {
                %>
                <div class="course-card" data-aos="fade-up">
                    <div class="course-image">
                        <img src="<%= course.getImageUrl() %>" alt="<%= course.getTitle() %>">
                        <div class="course-level <%= course.getLevel().toLowerCase() %>">
                            <%= course.getLevel() %>
                        </div>
                    </div>
                    <div class="course-content">
                        <div class="course-category"><%= course.getCategory() %></div>
                        <h3><%= course.getTitle() %></h3>
                        <p><%= course.getDescription().length() > 150 ? course.getDescription().substring(0, 150) + "..." : course.getDescription() %></p>
                        <div class="course-meta">
                            <div class="meta-item">
                                <i class="fas fa-clock"></i>
                                <span><%= course.getDuration() %></span>
                            </div>
                            <div class="meta-item">
                                <i class="fas fa-calendar"></i>
                                <span><%= course.getSchedule() %></span>
                            </div>
                            <div class="meta-item">
                                <i class="fas fa-user"></i>
                                <span><%= course.getInstructor() %></span>
                            </div>
                        </div>
                        <div class="course-footer">
                            <div class="course-price">₹<%= String.format("%.0f", course.getPrice()) %></div>
                            <a href="../enroll?courseId=<%= course.getId() %>" class="btn btn-primary">Enroll Now</a>
                        </div>
                    </div>
                </div>
                <%
                    }
                } else {
                %>
                <div style="grid-column: 1 / -1; text-align: center; padding: 4rem 2rem;">
                    <i class="fas fa-search" style="font-size: 4rem; color: var(--gray-400); margin-bottom: 1rem;"></i>
                    <h3 style="color: var(--gray-600); margin-bottom: 1rem;">No courses found</h3>
                    <p style="color: var(--gray-500);">We couldn't find any courses matching your criteria. Please try again or <a href="../courses" style="color: var(--primary-color);">view all courses</a>.</p>
                </div>
                <%
                }
                %>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h3><i class="fas fa-graduation-cap"></i> Infoviaan Technologies</h3>
                    <p>Transforming careers through quality IT education and professional training programs.</p>
                </div>
                <div class="footer-section">
                    <h4>Quick Links</h4>
                    <ul>
                        <li><a href="../index.jsp">Home</a></li>
                        <li><a href="../courses">All Courses</a></li>
                        <li><a href="../index.jsp#about">About Us</a></li>
                        <li><a href="../index.jsp#contact">Contact</a></li>
                    </ul>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2025 Infoviaan Technologies. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <style>
        .courses-hero {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            position: relative;
            min-height: 40vh;
            display: flex;
            align-items: center;
        }
        
        .courses-hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.3);
        }
    </style>

    <script src="../js/main.js"></script>
</body>
</html>