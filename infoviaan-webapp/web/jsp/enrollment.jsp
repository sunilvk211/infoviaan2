<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.infoviaan.model.Course" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Course Enrollment - Infoviaan Technologies</title>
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
                <a href="../courses" class="nav-link">Courses</a>
                <a href="../index.jsp#about" class="nav-link">About</a>
                <a href="../index.jsp#testimonials" class="nav-link">Testimonials</a>
                <a href="../index.jsp#contact" class="nav-link">Contact</a>
            </div>
        </div>
    </nav>

    <% Course course = (Course) request.getAttribute("course"); %>
    <% if (course != null) { %>

    <!-- Course Header -->
    <section class="enrollment-hero">
        <div class="hero-overlay"></div>
        <div class="container">
            <div style="padding: 8rem 0 4rem; text-align: center; color: white;">
                <h1 style="font-size: 3rem; margin-bottom: 1rem;">Enroll Now</h1>
                <h2 style="font-size: 1.8rem; margin-bottom: 1rem; opacity: 0.9;"><%= course.getTitle() %></h2>
                <p style="font-size: 1.2rem; opacity: 0.8;"><%= course.getCategory() %> • <%= course.getDuration() %></p>
            </div>
        </div>
    </section>

    <!-- Enrollment Form -->
    <section style="padding: 6rem 0; background: var(--light-color);">
        <div class="container">
            <div style="max-width: 800px; margin: 0 auto;">
                <div class="contact-content" style="grid-template-columns: 1fr 1fr; gap: 3rem;">
                    <!-- Course Details -->
                    <div style="background: white; padding: 2.5rem; border-radius: 20px; border: 1px solid var(--gray-200);">
                        <h3 style="margin-bottom: 2rem; color: var(--dark-color);">Course Details</h3>
                        
                        <div style="margin-bottom: 1.5rem;">
                            <img src="<%= course.getImageUrl() %>" alt="<%= course.getTitle() %>" 
                                 style="width: 100%; height: 200px; object-fit: cover; border-radius: 10px; margin-bottom: 1rem;">
                        </div>

                        <div class="course-info">
                            <div class="info-item" style="display: flex; align-items: center; gap: 1rem; margin-bottom: 1rem;">
                                <i class="fas fa-tag" style="color: var(--primary-color); width: 20px;"></i>
                                <span><strong>Category:</strong> <%= course.getCategory() %></span>
                            </div>
                            <div class="info-item" style="display: flex; align-items: center; gap: 1rem; margin-bottom: 1rem;">
                                <i class="fas fa-clock" style="color: var(--primary-color); width: 20px;"></i>
                                <span><strong>Duration:</strong> <%= course.getDuration() %></span>
                            </div>
                            <div class="info-item" style="display: flex; align-items: center; gap: 1rem; margin-bottom: 1rem;">
                                <i class="fas fa-calendar" style="color: var(--primary-color); width: 20px;"></i>
                                <span><strong>Schedule:</strong> <%= course.getSchedule() %></span>
                            </div>
                            <div class="info-item" style="display: flex; align-items: center; gap: 1rem; margin-bottom: 1rem;">
                                <i class="fas fa-user" style="color: var(--primary-color); width: 20px;"></i>
                                <span><strong>Instructor:</strong> <%= course.getInstructor() %></span>
                            </div>
                            <div class="info-item" style="display: flex; align-items: center; gap: 1rem; margin-bottom: 1rem;">
                                <i class="fas fa-signal" style="color: var(--primary-color); width: 20px;"></i>
                                <span><strong>Level:</strong> 
                                    <span class="course-level <%= course.getLevel().toLowerCase() %>" 
                                          style="padding: 0.2rem 0.8rem; border-radius: 15px; font-size: 0.8rem; font-weight: 600; color: white; margin-left: 0.5rem;">
                                        <%= course.getLevel() %>
                                    </span>
                                </span>
                            </div>
                            <div class="info-item" style="display: flex; align-items: center; gap: 1rem; margin-bottom: 2rem;">
                                <i class="fas fa-rupee-sign" style="color: var(--primary-color); width: 20px;"></i>
                                <span><strong>Course Fee:</strong> 
                                    <span style="font-size: 1.5rem; font-weight: 700; color: var(--primary-color);">
                                        ₹<%= String.format("%.0f", course.getPrice()) %>
                                    </span>
                                </span>
                            </div>
                        </div>

                        <div style="background: var(--light-color); padding: 1.5rem; border-radius: 10px; margin-top: 1.5rem;">
                            <h4 style="color: var(--dark-color); margin-bottom: 1rem;">Course Description</h4>
                            <p style="color: var(--gray-600); line-height: 1.6;"><%= course.getDescription() %></p>
                        </div>
                    </div>

                    <!-- Enrollment Form -->
                    <div class="contact-form">
                        <h3 style="margin-bottom: 2rem; color: var(--dark-color);">Student Information</h3>
                        
                        <% String error = (String) request.getAttribute("error"); %>
                        <% if (error != null) { %>
                        <div style="background: #FEE2E2; color: #DC2626; padding: 1rem; border-radius: 10px; margin-bottom: 1.5rem; border-left: 4px solid #DC2626;">
                            <i class="fas fa-exclamation-triangle"></i> <%= error %>
                        </div>
                        <% } %>

                        <form action="../enroll" method="post" id="enrollmentForm">
                            <input type="hidden" name="courseId" value="<%= course.getId() %>">
                            
                            <div class="form-group">
                                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; color: var(--dark-color);">
                                    Full Name <span style="color: red;">*</span>
                                </label>
                                <input type="text" name="studentName" placeholder="Enter your full name" required 
                                       value="<%= request.getParameter("studentName") != null ? request.getParameter("studentName") : "" %>">
                            </div>

                            <div class="form-group">
                                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; color: var(--dark-color);">
                                    Email Address <span style="color: red;">*</span>
                                </label>
                                <input type="email" name="studentEmail" placeholder="Enter your email address" required
                                       value="<%= request.getParameter("studentEmail") != null ? request.getParameter("studentEmail") : "" %>">
                            </div>

                            <div class="form-group">
                                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; color: var(--dark-color);">
                                    Phone Number <span style="color: red;">*</span>
                                </label>
                                <input type="tel" name="studentPhone" placeholder="Enter your phone number" required
                                       value="<%= request.getParameter("studentPhone") != null ? request.getParameter("studentPhone") : "" %>">
                            </div>

                            <div class="form-group">
                                <label style="display: block; margin-bottom: 0.5rem; font-weight: 600; color: var(--dark-color);">
                                    Educational Qualification
                                </label>
                                <select name="studentQualification">
                                    <option value="">Select your qualification</option>
                                    <option value="High School">High School</option>
                                    <option value="Diploma">Diploma</option>
                                    <option value="Bachelor's Degree">Bachelor's Degree</option>
                                    <option value="Master's Degree">Master's Degree</option>
                                    <option value="PhD">PhD</option>
                                    <option value="Other">Other</option>
                                </select>
                            </div>

                            <button type="submit" class="btn btn-primary btn-full" style="margin-top: 1rem;">
                                <i class="fas fa-user-plus"></i> Enroll Now - ₹<%= String.format("%.0f", course.getPrice()) %>
                            </button>

                            <div style="text-align: center; margin-top: 1rem; font-size: 0.9rem; color: var(--gray-500);">
                                <p>By enrolling, you agree to our terms and conditions. We'll contact you within 24 hours to confirm your enrollment.</p>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <% } else { %>
    <!-- Course Not Found -->
    <section style="padding: 8rem 0; text-align: center;">
        <div class="container">
            <i class="fas fa-exclamation-triangle" style="font-size: 4rem; color: var(--warning-color); margin-bottom: 2rem;"></i>
            <h2>Course Not Found</h2>
            <p>The course you're looking for doesn't exist or is no longer available.</p>
            <a href="../courses" class="btn btn-primary" style="margin-top: 2rem;">View All Courses</a>
        </div>
    </section>
    <% } %>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h3><i class="fas fa-graduation-cap"></i> Infoviaan Technologies</h3>
                    <p>Transforming careers through quality IT education and professional training programs.</p>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2025 Infoviaan Technologies. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <style>
        .enrollment-hero {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 100%);
            position: relative;
            min-height: 40vh;
            display: flex;
            align-items: center;
        }
        
        .enrollment-hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.3);
        }

        .course-level.beginner { background: var(--accent-color); }
        .course-level.intermediate { background: var(--warning-color); }
        .course-level.advanced { background: var(--danger-color); }

        label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
            color: var(--dark-color);
        }

        @media (max-width: 768px) {
            .contact-content {
                grid-template-columns: 1fr !important;
                gap: 2rem !important;
            }
        }
    </style>

    <script src="../js/main.js"></script>
</body>
</html>