
USE databasefinals;
CREATE TABLE club_advisor (
  advisor_id INT PRIMARY KEY,
  teacher_name VARCHAR(100) NOT NULL,
  department VARCHAR(100) NOT NULL
);

CREATE TABLE student (
  student_id INT PRIMARY KEY,
  full_name VARCHAR(100) NOT NULL,
  major VARCHAR(100) NOT NULL,
  contact_email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE club (
  club_id INT PRIMARY KEY,
  club_name VARCHAR(100) NOT NULL,
  founded_date DATE,
  description TEXT,
  advisor_id INT NOT NULL,
  FOREIGN KEY (advisor_id) REFERENCES club_advisor(advisor_id)
);

CREATE TABLE activity (
  activity_id INT PRIMARY KEY,
  activity_name VARCHAR(100) NOT NULL,
  activity_date DATE,
  location VARCHAR(100),
  max_participants INT NOT NULL,
  club_id INT NOT NULL,
  FOREIGN KEY (club_id) REFERENCES club(club_id)
);

CREATE TABLE club_membership (
  membership_id INT PRIMARY KEY AUTO_INCREMENT,
  student_id INT NOT NULL,
  club_id INT NOT NULL,
  join_date DATE,
  membership_status VARCHAR(50),
  member_role VARCHAR(50),
  FOREIGN KEY (student_id) REFERENCES student(student_id),
  FOREIGN KEY (club_id) REFERENCES club(club_id)
);

CREATE TABLE activity_registration (
  reg_id INT PRIMARY KEY AUTO_INCREMENT,
  student_id INT NOT NULL,
  activity_id INT NOT NULL,
  register_time DATETIME,
  registration_status VARCHAR(50),
  attendance_status VARCHAR(50),
  FOREIGN KEY (student_id) REFERENCES student(student_id),
  FOREIGN KEY (activity_id) REFERENCES activity(activity_id)
);
