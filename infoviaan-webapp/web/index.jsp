<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="com.infoviaan.dao.CourseDAO" %>
<%@ page import="com.infoviaan.dao.TestimonialDAO" %>
<%@ page import="com.infoviaan.model.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Infoviaan Technologies - Leading IT Training Institute</title>
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/animations.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar" id="navbar">
        <div class="nav-container">
            <div class="nav-logo">
                <h2><i class="fas fa-graduation-cap"></i> Infoviaan Technologies</h2>
            </div>
            <div class="nav-menu" id="nav-menu">
                <a href="#home" class="nav-link">Home</a>
                <a href="#courses" class="nav-link">Courses</a>
                <a href="#about" class="nav-link">About</a>
                <a href="#testimonials" class="nav-link">Testimonials</a>
                <a href="#contact" class="nav-link">Contact</a>
            </div>
            <div class="nav-toggle" id="nav-toggle">
                <span class="bar"></span>
                <span class="bar"></span>
                <span class="bar"></span>
            </div>
        </div>
    </nav>

    <!-- Hero Section -->
    <section id="home" class="hero">
        <div class="hero-overlay"></div>
        <div class="hero-container">
            <div class="hero-content" data-aos="fade-up" data-aos-duration="1000">
                <h1 class="hero-title">Transform Your Career with <span class="gradient-text">Professional IT Training</span></h1>
                <p class="hero-subtitle">Master the latest technologies with industry experts and launch your dream career in IT</p>
                <div class="hero-buttons">
                    <a href="#courses" class="btn btn-primary">Explore Courses</a>
                    <a href="#contact" class="btn btn-secondary">Get Started</a>
                </div>
            </div>
            <div class="hero-stats" data-aos="fade-up" data-aos-delay="200">
                <div class="stat-item">
                    <h3>5000+</h3>
                    <p>Students Trained</p>
                </div>
                <div class="stat-item">
                    <h3>95%</h3>
                    <p>Placement Rate</p>
                </div>
                <div class="stat-item">
                    <h3>50+</h3>
                    <p>Expert Instructors</p>
                </div>
                <div class="stat-item">
                    <h3>100+</h3>
                    <p>Courses Offered</p>
                </div>
            </div>
        </div>
        <div class="hero-scroll">
            <i class="fas fa-chevron-down bounce"></i>
        </div>
    </section>

    <!-- Features Section -->
    <section class="features" data-aos="fade-up">
        <div class="container">
            <h2 class="section-title">Why Choose Infoviaan Technologies?</h2>
            <div class="features-grid">
                <div class="feature-card" data-aos="flip-left" data-aos-delay="100">
                    <div class="feature-icon">
                        <i class="fas fa-users-cog"></i>
                    </div>
                    <h3>Expert Instructors</h3>
                    <p>Learn from industry professionals with 10+ years of experience</p>
                </div>
                <div class="feature-card" data-aos="flip-left" data-aos-delay="200">
                    <div class="feature-icon">
                        <i class="fas fa-laptop-code"></i>
                    </div>
                    <h3>Hands-on Training</h3>
                    <p>Practical approach with real-world projects and live coding sessions</p>
                </div>
                <div class="feature-card" data-aos="flip-left" data-aos-delay="300">
                    <div class="feature-icon">
                        <i class="fas fa-certificate"></i>
                    </div>
                    <h3>Industry Certification</h3>
                    <p>Get certified by recognized industry standards and boost your career</p>
                </div>
                <div class="feature-card" data-aos="flip-left" data-aos-delay="400">
                    <div class="feature-icon">
                        <i class="fas fa-handshake"></i>
                    </div>
                    <h3>Placement Support</h3>
                    <p>Dedicated placement assistance with top companies and startups</p>
                </div>
                <div class="feature-card" data-aos="flip-left" data-aos-delay="500">
                    <div class="feature-icon">
                        <i class="fas fa-clock"></i>
                    </div>
                    <h3>Flexible Timing</h3>
                    <p>Choose from multiple batches and timings that suit your schedule</p>
                </div>
                <div class="feature-card" data-aos="flip-left" data-aos-delay="600">
                    <div class="feature-icon">
                        <i class="fas fa-headset"></i>
                    </div>
                    <h3>24/7 Support</h3>
                    <p>Round-the-clock technical support and doubt resolution</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Course Categories -->
    <section id="courses" class="courses-section">
        <div class="container">
            <h2 class="section-title" data-aos="fade-up">Our Course Categories</h2>
            <div class="categories-grid">
                <%
                try {
                    CourseDAO courseDAO = new CourseDAO();
                    List<CourseCategory> categories = courseDAO.getAllCategories();
                    int delay = 100;
                    for(CourseCategory category : categories) {
                %>
                <div class="category-card" data-aos="zoom-in" data-aos-delay="<%= delay %>">
                    <div class="category-icon" style="background: <%= category.getColorCode() %>">
                        <i class="fas fa-<%= category.getIcon() %>"></i>
                    </div>
                    <h3><%= category.getName() %></h3>
                    <p><%= category.getDescription() %></p>
                    <a href="courses?category=<%= category.getName() %>" class="btn btn-outline">View Courses</a>
                </div>
                <%
                        delay += 100;
                    }
                } catch(Exception e) {
                    e.printStackTrace();
                }
                %>
            </div>
        </div>
    </section>

    <!-- Popular Courses -->
    <section class="popular-courses">
        <div class="container">
            <h2 class="section-title" data-aos="fade-up">Popular Courses</h2>
            <div class="courses-grid">
                <%
                try {
                    CourseDAO courseDAO = new CourseDAO();
                    List<Course> courses = courseDAO.getPopularCourses(6);
                    int courseDelay = 100;
                    for(Course course : courses) {
                %>
                <div class="course-card" data-aos="fade-up" data-aos-delay="<%= courseDelay %>">
                    <div class="course-image">
                        <img src="<%= course.getImageUrl() %>" alt="<%= course.getTitle() %>">
                        <div class="course-level <%= course.getLevel().toLowerCase() %>">
                            <%= course.getLevel() %>
                        </div>
                    </div>
                    <div class="course-content">
                        <div class="course-category"><%= course.getCategory() %></div>
                        <h3><%= course.getTitle() %></h3>
                        <p><%= course.getDescription().length() > 100 ? course.getDescription().substring(0, 100) + "..." : course.getDescription() %></p>
                        <div class="course-meta">
                            <div class="meta-item">
                                <i class="fas fa-clock"></i>
                                <span><%= course.getDuration() %></span>
                            </div>
                            <div class="meta-item">
                                <i class="fas fa-calendar"></i>
                                <span><%= course.getSchedule() %></span>
                            </div>
                        </div>
                        <div class="course-footer">
                            <div class="course-price">₹<%= String.format("%.0f", course.getPrice()) %></div>
                            <a href="enroll?courseId=<%= course.getId() %>" class="btn btn-primary">Enroll Now</a>
                        </div>
                    </div>
                </div>
                <%
                        courseDelay += 100;
                    }
                } catch(Exception e) {
                    e.printStackTrace();
                }
                %>
            </div>
            <div class="text-center" data-aos="fade-up">
                <a href="courses" class="btn btn-outline btn-large">View All Courses</a>
            </div>
        </div>
    </section>

    <!-- About Section -->
    <section id="about" class="about-section">
        <div class="container">
            <div class="about-content">
                <div class="about-text" data-aos="fade-right">
                    <h2>About Infoviaan Technologies</h2>
                    <p>Established with a vision to bridge the gap between academic learning and industry requirements, Infoviaan Technologies has been a pioneering force in IT education for over a decade.</p>
                    <p>We specialize in providing comprehensive training in the latest technologies including Programming Languages, Web Development, Data Science, Mobile Development, and much more. Our curriculum is designed by industry experts and updated regularly to match current market trends.</p>
                    <ul class="about-points">
                        <li><i class="fas fa-check"></i> 10+ Years of Excellence in IT Training</li>
                        <li><i class="fas fa-check"></i> Industry-Aligned Curriculum</li>
                        <li><i class="fas fa-check"></i> State-of-the-Art Infrastructure</li>
                        <li><i class="fas fa-check"></i> Strong Industry Partnerships</li>
                        <li><i class="fas fa-check"></i> Proven Track Record of Success</li>
                    </ul>
                </div>
                <div class="about-image" data-aos="fade-left">
                    <img src="https://images.unsplash.com/photo-1522202176988-66273c2fd55f?w=600" alt="About Infoviaan">
                    <div class="about-overlay">
                        <div class="play-button" onclick="playVideo()">
                            <i class="fas fa-play"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Testimonials -->
    <section id="testimonials" class="testimonials-section">
        <div class="container">
            <h2 class="section-title" data-aos="fade-up">What Our Students Say</h2>
            <div class="testimonials-grid">
                <%
                try {
                    TestimonialDAO testimonialDAO = new TestimonialDAO();
                    List<Testimonial> testimonials = testimonialDAO.getFeaturedTestimonials();
                    int testDelay = 100;
                    for(Testimonial testimonial : testimonials) {
                %>
                <div class="testimonial-card" data-aos="flip-up" data-aos-delay="<%= testDelay %>">
                    <div class="testimonial-content">
                        <div class="stars">
                            <% for(int i = 0; i < testimonial.getRating(); i++) { %>
                            <i class="fas fa-star"></i>
                            <% } %>
                        </div>
                        <p>"<%= testimonial.getTestimonialText() %>"</p>
                    </div>
                    <div class="testimonial-author">
                        <img src="<%= testimonial.getStudentImage() %>" alt="<%= testimonial.getStudentName() %>">
                        <div class="author-info">
                            <h4><%= testimonial.getStudentName() %></h4>
                            <p><%= testimonial.getStudentDesignation() %> at <%= testimonial.getStudentCompany() %></p>
                        </div>
                    </div>
                </div>
                <%
                        testDelay += 100;
                    }
                } catch(Exception e) {
                    e.printStackTrace();
                }
                %>
            </div>
        </div>
    </section>

    <!-- Contact Section -->
    <section id="contact" class="contact-section">
        <div class="container">
            <h2 class="section-title" data-aos="fade-up">Get In Touch</h2>
            <div class="contact-content">
                <div class="contact-info" data-aos="fade-right">
                    <h3>Contact Information</h3>
                    <div class="contact-item">
                        <i class="fas fa-map-marker-alt"></i>
                        <div>
                            <h4>Address</h4>
                            <p>123 Tech Park, Electronics City<br>Bangalore, Karnataka - 560100</p>
                        </div>
                    </div>
                    <div class="contact-item">
                        <i class="fas fa-phone"></i>
                        <div>
                            <h4>Phone</h4>
                            <p>+91 98765 43210<br>+91 87654 32109</p>
                        </div>
                    </div>
                    <div class="contact-item">
                        <i class="fas fa-envelope"></i>
                        <div>
                            <h4>Email</h4>
                            <p>info@infoviaantech.com<br>admissions@infoviaantech.com</p>
                        </div>
                    </div>
                    <div class="social-links">
                        <a href="#" class="social-link"><i class="fab fa-facebook"></i></a>
                        <a href="#" class="social-link"><i class="fab fa-twitter"></i></a>
                        <a href="#" class="social-link"><i class="fab fa-linkedin"></i></a>
                        <a href="#" class="social-link"><i class="fab fa-instagram"></i></a>
                        <a href="#" class="social-link"><i class="fab fa-youtube"></i></a>
                    </div>
                </div>
                <div class="contact-form" data-aos="fade-left">
                    <form id="contactForm" action="contact" method="post">
                        <div class="form-row">
                            <div class="form-group">
                                <input type="text" name="name" placeholder="Full Name" required>
                            </div>
                            <div class="form-group">
                                <input type="email" name="email" placeholder="Email Address" required>
                            </div>
                        </div>
                        <div class="form-row">
                            <div class="form-group">
                                <input type="tel" name="phone" placeholder="Phone Number" required>
                            </div>
                            <div class="form-group">
                                <select name="inquiry_type" required>
                                    <option value="">Select Inquiry Type</option>
                                    <option value="General">General Inquiry</option>
                                    <option value="Course">Course Information</option>
                                    <option value="Corporate">Corporate Training</option>
                                    <option value="Support">Support</option>
                                </select>
                            </div>
                        </div>
                        <div class="form-group">
                            <input type="text" name="subject" placeholder="Subject" required>
                        </div>
                        <div class="form-group">
                            <textarea name="message" placeholder="Your Message" rows="5" required></textarea>
                        </div>
                        <button type="submit" class="btn btn-primary btn-full">Send Message</button>
                    </form>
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
                    <div class="footer-social">
                        <a href="#"><i class="fab fa-facebook"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-linkedin"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                    </div>
                </div>
                <div class="footer-section">
                    <h4>Quick Links</h4>
                    <ul>
                        <li><a href="#home">Home</a></li>
                        <li><a href="#about">About Us</a></li>
                        <li><a href="#courses">Courses</a></li>
                        <li><a href="#contact">Contact</a></li>
                        <li><a href="#testimonials">Testimonials</a></li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h4>Popular Courses</h4>
                    <ul>
                        <li><a href="#">Java Programming</a></li>
                        <li><a href="#">Python & Django</a></li>
                        <li><a href="#">Full Stack Development</a></li>
                        <li><a href="#">Data Science</a></li>
                        <li><a href="#">Android Development</a></li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h4>Contact Info</h4>
                    <p><i class="fas fa-map-marker-alt"></i> Electronics City, Bangalore</p>
                    <p><i class="fas fa-phone"></i> +91 98765 43210</p>
                    <p><i class="fas fa-envelope"></i> info@infoviaantech.com</p>
                    <p><i class="fas fa-clock"></i> Mon-Sat: 9AM-8PM</p>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2025 Infoviaan Technologies. All rights reserved. | Designed with <i class="fas fa-heart"></i> for future technologists.</p>
            </div>
        </div>
    </footer>

    <!-- Scripts -->
    <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
    <script src="js/main.js"></script>
</body>
</html>