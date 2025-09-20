CREATE TABLE Users (
  user_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  role ENUM('Student', 'Teacher', 'Admin') NOT NULL,
  interest TEXT,
  qr_code VARCHAR(255)  -- Store QR code data or URL
);

CREATE TABLE Courses (
  course_id INT AUTO_INCREMENT PRIMARY KEY,
  course_name VARCHAR(100) NOT NULL,  -- e.g., 'MCA 1', 'MCA 2'
  semester INT NOT NULL
);

CREATE TABLE Subjects (
  subject_id INT AUTO_INCREMENT PRIMARY KEY,
  subject_name VARCHAR(255) NOT NULL,
  course_id INT,
  teacher_id INT,
  FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE,
  FOREIGN KEY (teacher_id) REFERENCES Users(user_id) ON DELETE SET NULL
);



ALTER TABLE Users
ADD COLUMN weak_subject INT NULL,
ADD FOREIGN KEY (weak_subject) REFERENCES Subjects(subject_id) ON DELETE SET NULL;






CREATE TABLE Timetable (
  timetable_id INT AUTO_INCREMENT PRIMARY KEY,
  course_id INT,
  day_of_week ENUM('Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun') NOT NULL,
  slot VARCHAR(50) NOT NULL,  -- e.g. '9:00-10:00'
  subject_id INT,
  teacher_id INT,
  FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE,
  FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id) ON DELETE SET NULL,
  FOREIGN KEY (teacher_id) REFERENCES Users(user_id) ON DELETE SET NULL
);

CREATE TABLE Attendance (
  attendance_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  course_id INT,
  subject_id INT,
  attendance_date DATE NOT NULL,
  slot VARCHAR(50) NOT NULL,
  qr_code VARCHAR(255),
  status ENUM('Present', 'Absent', 'Leave') NOT NULL,
  FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
  FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE,
  FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id) ON DELETE CASCADE
);

CREATE TABLE Tasks (
  task_id INT AUTO_INCREMENT PRIMARY KEY,
  user_id INT,
  course_id INT,
  subject_id INT,
  description TEXT,
  due_date DATE,
  status ENUM('Pending', 'Completed') DEFAULT 'Pending',
  FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
  FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE,
  FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id) ON DELETE CASCADE
);


