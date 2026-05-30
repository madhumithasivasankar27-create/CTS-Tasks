CREATE DATABASE EventManagementDB;
USE EventManagementDB;

CREATE TABLE Users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    city VARCHAR(100) NOT NULL,
    registration_date DATE NOT NULL
);

CREATE TABLE Events (
    event_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    city VARCHAR(100) NOT NULL,
    start_date DATETIME NOT NULL,
    end_date DATETIME NOT NULL,
    status ENUM('upcoming','completed','cancelled'),
    organizer_id INT,
    FOREIGN KEY (organizer_id) REFERENCES Users(user_id)
);

CREATE TABLE Sessions (
    session_id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT,
    title VARCHAR(200) NOT NULL,
    speaker_name VARCHAR(100) NOT NULL,
    start_time DATETIME NOT NULL,
    end_time DATETIME NOT NULL,
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);

CREATE TABLE Registrations (
    registration_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    event_id INT,
    registration_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);

CREATE TABLE Feedback (
    feedback_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    event_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5),
    comments TEXT,
    feedback_date DATE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id),
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);

CREATE TABLE Resources (
    resource_id INT PRIMARY KEY AUTO_INCREMENT,
    event_id INT,
    resource_type ENUM('pdf','image','link'),
    resource_url VARCHAR(255) NOT NULL,
    uploaded_at DATETIME NOT NULL,
    FOREIGN KEY (event_id) REFERENCES Events(event_id)
);

INSERT INTO Users (user_id, full_name, email, city, registration_date) VALUES
(1,'Alice Johnson','alice@example.com','New York','2024-12-01'),
(2,'Bob Smith','bob@example.com','Los Angeles','2024-12-05'),
(3,'Charlie Lee','charlie@example.com','Chicago','2024-12-10'),
(4,'Diana King','diana@example.com','New York','2025-01-15'),
(5,'Ethan Hunt','ethan@example.com','Los Angeles','2025-02-01'),
(6,'Fiona Green','fiona@example.com','Houston','2025-02-10'),
(7,'George White','george@example.com','Seattle','2025-02-15'),
(8,'Hannah Brown','hannah@example.com','Boston','2025-02-20'),
(9,'Ian Black','ian@example.com','Miami','2025-02-25'),
(10,'Julia Adams','julia@example.com','Dallas','2025-03-01');

INSERT INTO Events (event_id,title,description,city,start_date,end_date,status,organizer_id) VALUES
(1,'Tech Innovators Meetup','A meetup for tech enthusiasts','New York','2025-06-10 10:00:00','2025-06-10 16:00:00','upcoming',1),
(2,'AI & ML Conference','Conference on AI and ML advancements','Chicago','2025-05-15 09:00:00','2025-05-15 17:00:00','completed',3),
(3,'Frontend Development Bootcamp','Hands-on training on frontend tech','Los Angeles','2025-07-01 10:00:00','2025-07-03 16:00:00','upcoming',2),
(4,'Cloud Computing Summit','Cloud technologies and services','Houston','2025-08-10 09:00:00','2025-08-10 17:00:00','upcoming',6),
(5,'Cyber Security Workshop','Security best practices','Seattle','2025-04-15 10:00:00','2025-04-15 16:00:00','completed',7),
(6,'Data Science Expo','Latest trends in data science','Boston','2025-09-05 09:00:00','2025-09-05 18:00:00','upcoming',8),
(7,'Mobile App Conference','Android and iOS development','Miami','2025-03-20 09:00:00','2025-03-20 17:00:00','completed',9),
(8,'DevOps Meetup','CI/CD and automation','Dallas','2025-10-01 10:00:00','2025-10-01 15:00:00','upcoming',10);

INSERT INTO Sessions (session_id,event_id,title,speaker_name,start_time,end_time) VALUES
(1,1,'Opening Keynote','Dr. Tech','2025-06-10 10:00:00','2025-06-10 11:00:00'),
(2,1,'Future of Web Dev','Alice Johnson','2025-06-10 11:15:00','2025-06-10 12:30:00'),
(3,2,'AI in Healthcare','Charlie Lee','2025-05-15 09:30:00','2025-05-15 11:00:00'),
(4,3,'Intro to HTML5','Bob Smith','2025-07-01 10:00:00','2025-07-01 12:00:00'),
(5,4,'Introduction to Cloud','Fiona Green','2025-08-10 09:00:00','2025-08-10 10:30:00'),
(6,5,'Network Security','George White','2025-04-15 10:00:00','2025-04-15 11:30:00'),
(7,6,'Data Analytics','Hannah Brown','2025-09-05 09:30:00','2025-09-05 11:00:00'),
(8,7,'Flutter Development','Ian Black','2025-03-20 09:00:00','2025-03-20 10:30:00'),
(9,8,'DevOps Pipeline','Julia Adams','2025-10-01 10:00:00','2025-10-01 11:30:00');

INSERT INTO Registrations (registration_id,user_id,event_id,registration_date) VALUES
(1,1,1,'2025-05-01'),
(2,2,1,'2025-05-02'),
(3,3,2,'2025-04-30'),
(4,4,2,'2025-04-28'),
(5,5,3,'2025-06-15'),
(6,6,4,'2025-07-25'),
(7,7,5,'2025-04-01'),
(8,8,6,'2025-08-20'),
(9,9,7,'2025-03-01'),
(10,10,8,'2025-09-10');

INSERT INTO Feedback (feedback_id,user_id,event_id,rating,comments,feedback_date) VALUES
(1,3,2,4,'Great insights!','2025-05-16'),
(2,4,2,5,'Very informative.','2025-05-16'),
(3,2,1,3,'Could be better.','2025-06-11'),
(4,7,5,5,'Excellent workshop','2025-04-16'),
(5,9,7,4,'Very useful session','2025-03-21'),
(6,6,4,5,'Well organized','2025-08-11'),
(7,8,6,4,'Informative event','2025-09-06'),
(8,10,8,5,'Great DevOps insights','2025-10-02');

INSERT INTO Resources (resource_id,event_id,resource_type,resource_url,uploaded_at) VALUES
(1,1,'pdf','https://portal.com/resources/tech_meetup_agenda.pdf','2025-05-01 10:00:00'),
(2,2,'image','https://portal.com/resources/ai_poster.jpg','2025-04-20 09:00:00'),
(3,3,'link','https://portal.com/resources/html5_docs','2025-06-25 15:00:00'),
(4,4,'pdf','https://portal.com/resources/cloud_guide.pdf','2025-08-01 10:00:00'),
(5,5,'image','https://portal.com/resources/security_banner.jpg','2025-04-10 09:00:00'),
(6,6,'link','https://portal.com/resources/data_science_docs','2025-08-25 14:00:00'),
(7,7,'pdf','https://portal.com/resources/mobile_app_notes.pdf','2025-03-15 11:00:00'),
(8,8,'image','https://portal.com/resources/devops_poster.jpg','2025-09-25 16:00:00');