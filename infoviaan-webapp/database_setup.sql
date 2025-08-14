-- Infoviaan Technologies Database Schema
USE infoviaan_db;

-- Create courses table
CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    category VARCHAR(100) NOT NULL,
    duration VARCHAR(50),
    schedule VARCHAR(100),
    price DECIMAL(10,2),
    instructor VARCHAR(100),
    level ENUM('Beginner', 'Intermediate', 'Advanced'),
    image_url VARCHAR(500),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- Create course categories table
CREATE TABLE course_categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    icon VARCHAR(50),
    color_code VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create enrollments table
CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_id INT,
    student_name VARCHAR(100) NOT NULL,
    student_email VARCHAR(150) NOT NULL,
    student_phone VARCHAR(20),
    student_qualification VARCHAR(100),
    enrollment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('Pending', 'Confirmed', 'Completed', 'Cancelled') DEFAULT 'Pending',
    payment_status ENUM('Pending', 'Paid', 'Refunded') DEFAULT 'Pending',
    FOREIGN KEY (course_id) REFERENCES courses(id)
);

-- Create testimonials table
CREATE TABLE testimonials (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    student_designation VARCHAR(100),
    student_company VARCHAR(100),
    testimonial_text TEXT NOT NULL,
    rating INT DEFAULT 5,
    student_image VARCHAR(500),
    is_featured BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create contact inquiries table
CREATE TABLE contact_inquiries (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    phone VARCHAR(20),
    subject VARCHAR(200),
    message TEXT NOT NULL,
    inquiry_type ENUM('General', 'Course', 'Corporate', 'Support') DEFAULT 'General',
    status ENUM('New', 'In Progress', 'Resolved') DEFAULT 'New',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert course categories
INSERT INTO course_categories (name, description, icon, color_code) VALUES
('Programming Languages', 'Fundamental programming languages for software development', 'code', '#FF6B6B'),
('Web Development', 'Full-stack web development technologies', 'globe', '#4ECDC4'),
('Database Technologies', 'Database management and query languages', 'database', '#45B7D1'),
('Data Science & Analytics', 'Data analysis, visualization and machine learning', 'bar-chart', '#96CEB4'),
('Mobile Development', 'Android and cross-platform mobile development', 'smartphone', '#FFEAA7'),
('Office & Business', 'Business applications and productivity tools', 'briefcase', '#DDA0DD'),
('Design & Media', 'Creative design and multimedia software', 'palette', '#98D8C8'),
('Soft Skills', 'Communication and professional development', 'users', '#F7DC6F');

-- Insert sample courses
INSERT INTO courses (title, description, category, duration, schedule, price, instructor, level, image_url) VALUES
('Core Java Programming', 'Master Java fundamentals including OOP concepts, data structures, and exception handling', 'Programming Languages', '3 Months', 'Mon-Wed-Fri 6:30-8:30 PM', 15000.00, 'Mr. Rajesh Sharma', 'Beginner', 'https://images.unsplash.com/photo-1517180102446-f3ece451e9d8?w=500'),
('Advanced Java & Spring Boot', 'Enterprise Java development with Spring Framework, Hibernate, and Microservices', 'Programming Languages', '4 Months', 'Tue-Thu-Sat 7:00-9:00 PM', 25000.00, 'Ms. Priya Singh', 'Advanced', 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=500'),
('Full Stack Web Development', 'Complete web development with HTML5, CSS3, JavaScript, React, and Node.js', 'Web Development', '6 Months', 'Mon-Fri 10:00 AM-12:00 PM', 35000.00, 'Mr. Amit Kumar', 'Intermediate', 'https://images.unsplash.com/photo-1547658719-da2b51169166?w=500'),
('Python & Django Development', 'Python programming with Django framework for web applications', 'Programming Languages', '4 Months', 'Weekends 2:00-6:00 PM', 22000.00, 'Dr. Sarah Ahmed', 'Intermediate', 'https://images.unsplash.com/photo-1526379095098-d400fd0bf935?w=500'),
('Data Science with Python', 'Data analysis, visualization, machine learning with Python, Pandas, and Scikit-learn', 'Data Science & Analytics', '5 Months', 'Mon-Wed-Fri 8:00-10:00 PM', 30000.00, 'Mr. Vikram Patel', 'Advanced', 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=500'),
('Android App Development', 'Native Android development with Java and Kotlin', 'Mobile Development', '4 Months', 'Tue-Thu-Sat 6:00-8:00 PM', 28000.00, 'Ms. Neha Gupta', 'Intermediate', 'https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?w=500'),
('MySQL Database Administration', 'Complete MySQL database management, optimization, and administration', 'Database Technologies', '2 Months', 'Weekends 10:00 AM-2:00 PM', 18000.00, 'Mr. Ravi Verma', 'Intermediate', 'https://images.unsplash.com/photo-1544383835-bda2bc66a55d?w=500'),
('PowerBI & Data Analytics', 'Business intelligence and data visualization with Microsoft PowerBI', 'Data Science & Analytics', '2 Months', 'Mon-Wed 7:00-9:00 PM', 20000.00, 'Ms. Kavita Jain', 'Beginner', 'https://images.unsplash.com/photo-1551288049-bebda4e38f71?w=500'),
('Adobe Photoshop Mastery', 'Professional image editing and graphic design with Adobe Photoshop', 'Design & Media', '3 Months', 'Tue-Thu 5:00-7:00 PM', 15000.00, 'Mr. Arjun Das', 'Beginner', 'https://images.unsplash.com/photo-1541701494587-cb58502866ab?w=500'),
('Spoken English & Communication', 'Improve English communication skills for professional growth', 'Soft Skills', '3 Months', 'Daily 6:00-7:00 AM', 12000.00, 'Ms. Jennifer Smith', 'Beginner', 'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?w=500');

-- Insert sample testimonials
INSERT INTO testimonials (student_name, student_designation, student_company, testimonial_text, rating, student_image, is_featured) VALUES
('Rahul Krishnan', 'Software Engineer', 'TCS', 'Infoviaan Technologies provided excellent training in Java and Spring Boot. The instructors are highly knowledgeable and the hands-on approach helped me land my dream job at TCS.', 5, 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150', TRUE),
('Priya Sharma', 'Full Stack Developer', 'Infosys', 'The Full Stack Web Development course was comprehensive and well-structured. I learned everything from basic HTML to advanced React concepts. Highly recommended!', 5, 'https://images.unsplash.com/photo-1494790108755-2616b52a3bcc?w=150', TRUE),
('Amit Patel', 'Data Analyst', 'Wipro', 'Amazing experience with the Data Science course. The practical projects and real-world applications made learning enjoyable and effective.', 4, 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=150', TRUE),
('Sneha Reddy', 'Android Developer', 'Accenture', 'The Android development course helped me transition from web to mobile development seamlessly. Great mentorship and support throughout the journey.', 5, 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=150', FALSE),
('Vikash Kumar', 'Database Administrator', 'IBM', 'Excellent MySQL training with real-world scenarios. The instructor provided great insights into database optimization and administration.', 4, 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=150', FALSE);