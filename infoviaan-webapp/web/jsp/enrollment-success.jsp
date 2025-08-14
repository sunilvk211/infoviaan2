<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.infoviaan.model.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Enrollment Successful - Infoviaan Technologies</title>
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
                <a href="../index.jsp#contact" class="nav-link">Contact</a>
            </div>
        </div>
    </nav>

    <% 
    Course course = (Course) request.getAttribute("course");
    Enrollment enrollment = (Enrollment) request.getAttribute("enrollment");
    %>

    <!-- Success Section -->
    <section style="padding: 8rem 0; background: var(--light-color); min-height: 80vh; display: flex; align-items: center;">
        <div class="container">
            <div style="max-width: 800px; margin: 0 auto; text-align: center;">
                
                <!-- Success Animation -->
                <div style="margin-bottom: 3rem;" class="animate-bounceIn">
                    <div style="width: 120px; height: 120px; background: var(--gradient-success); border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto; margin-bottom: 2rem; position: relative;">
                        <i class="fas fa-check" style="font-size: 3rem; color: white;"></i>
                        <div style="position: absolute; width: 140px; height: 140px; border: 3px solid var(--accent-color); border-radius: 50%; opacity: 0.3; animation: pulse 2s infinite;"></div>
                    </div>
                </div>

                <h1 style="font-size: 3rem; color: var(--accent-color); margin-bottom: 1rem; font-weight: 700;">
                    Enrollment Successful!
                </h1>
                
                <p style="font-size: 1.3rem; color: var(--gray-600); margin-bottom: 3rem; line-height: 1.6;">
                    Congratulations! You have successfully enrolled in <strong style="color: var(--primary-color);"><%= course != null ? course.getTitle() : "the course" %></strong>. 
                    Our team will contact you within 24 hours to confirm your enrollment and provide further details.
                </p>

                <!-- Enrollment Details -->
                <% if (course != null && enrollment != null) { %>
                <div style="background: white; padding: 3rem; border-radius: 20px; box-shadow: var(--shadow-lg); margin-bottom: 3rem; text-align: left; border: 1px solid var(--gray-200);">
                    <h3 style="text-align: center; margin-bottom: 2rem; color: var(--dark-color);">Enrollment Details</h3>
                    
                    <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 2rem;">
                        <!-- Student Information -->
                        <div>
                            <h4 style="color: var(--primary-color); margin-bottom: 1rem; font-size: 1.2rem;">Student Information</h4>
                            <div style="background: var(--light-color); padding: 1.5rem; border-radius: 10px;">
                                <p style="margin-bottom: 0.8rem;"><strong>Name:</strong> <%= enrollment.getStudentName() %></p>
                                <p style="margin-bottom: 0.8rem;"><strong>Email:</strong> <%= enrollment.getStudentEmail() %></p>
                                <p style="margin-bottom: 0.8rem;"><strong>Phone:</strong> <%= enrollment.getStudentPhone() %></p>
                                <% if (enrollment.getStudentQualification() != null && !enrollment.getStudentQualification().isEmpty()) { %>
                                <p style="margin-bottom: 0;"><strong>Qualification:</strong> <%= enrollment.getStudentQualification() %></p>
                                <% } %>
                            </div>
                        </div>

                        <!-- Course Information -->
                        <div>
                            <h4 style="color: var(--primary-color); margin-bottom: 1rem; font-size: 1.2rem;">Course Information</h4>
                            <div style="background: var(--light-color); padding: 1.5rem; border-radius: 10px;">
                                <p style="margin-bottom: 0.8rem;"><strong>Course:</strong> <%= course.getTitle() %></p>
                                <p style="margin-bottom: 0.8rem;"><strong>Category:</strong> <%= course.getCategory() %></p>
                                <p style="margin-bottom: 0.8rem;"><strong>Duration:</strong> <%= course.getDuration() %></p>
                                <p style="margin-bottom: 0.8rem;"><strong>Schedule:</strong> <%= course.getSchedule() %></p>
                                <p style="margin-bottom: 0;"><strong>Fee:</strong> <span style="font-size: 1.2rem; font-weight: 700; color: var(--primary-color);">₹<%= String.format("%.0f", course.getPrice()) %></span></p>
                            </div>
                        </div>
                    </div>

                    <div style="background: #EFF6FF; border: 1px solid #BFDBFE; border-radius: 10px; padding: 1.5rem; margin-top: 2rem;">
                        <div style="display: flex; align-items: center; gap: 1rem;">
                            <i class="fas fa-info-circle" style="color: #3B82F6; font-size: 1.5rem;"></i>
                            <div>
                                <h5 style="color: #1D4ED8; margin-bottom: 0.5rem;">Next Steps</h5>
                                <ul style="color: #374151; margin: 0; padding-left: 1.5rem; line-height: 1.6;">
                                    <li>Check your email for enrollment confirmation</li>
                                    <li>Our team will call you within 24 hours</li>
                                    <li>Complete payment process as guided</li>
                                    <li>Receive course materials and schedule details</li>
                                </ul>
                            </div>
                        </div>
                    </div>
                </div>
                <% } %>

                <!-- Action Buttons -->
                <div style="display: flex; gap: 1.5rem; justify-content: center; flex-wrap: wrap;">
                    <a href="../index.jsp" class="btn btn-primary" style="min-width: 180px;">
                        <i class="fas fa-home"></i> Back to Home
                    </a>
                    <a href="../courses" class="btn btn-outline" style="min-width: 180px;">
                        <i class="fas fa-book"></i> Browse More Courses
                    </a>
                </div>

                <!-- Contact Information -->
                <div style="margin-top: 4rem; padding: 2rem; background: white; border-radius: 15px; box-shadow: var(--shadow-md);">
                    <h4 style="color: var(--dark-color); margin-bottom: 1rem;">Have Questions?</h4>
                    <p style="color: var(--gray-600); margin-bottom: 1.5rem;">
                        Our team is here to help! Contact us if you have any questions about your enrollment.
                    </p>
                    <div style="display: flex; gap: 2rem; justify-content: center; flex-wrap: wrap;">
                        <div style="display: flex; align-items: center; gap: 0.5rem;">
                            <i class="fas fa-phone" style="color: var(--primary-color);"></i>
                            <span>+91 98765 43210</span>
                        </div>
                        <div style="display: flex; align-items: center; gap: 0.5rem;">
                            <i class="fas fa-envelope" style="color: var(--primary-color);"></i>
                            <span>admissions@infoviaantech.com</span>
                        </div>
                    </div>
                </div>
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
            </div>
            <div class="footer-bottom">
                <p>&copy; 2025 Infoviaan Technologies. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <style>
        @keyframes checkmark {
            0% {
                transform: scale(0);
            }
            50% {
                transform: scale(1.2);
            }
            100% {
                transform: scale(1);
            }
        }

        .fas.fa-check {
            animation: checkmark 0.6s ease-in-out;
        }

        @media (max-width: 768px) {
            .container > div > div {
                grid-template-columns: 1fr !important;
                gap: 1.5rem !important;
            }
            
            h1 {
                font-size: 2.2rem !important;
            }
            
            .btn {
                min-width: 150px !important;
                font-size: 0.9rem;
            }
        }
    </style>

    <script src="../js/main.js"></script>
</body>
</html>