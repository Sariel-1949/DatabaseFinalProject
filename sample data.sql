-- 1. Advisors
INSERT INTO club_advisor (advisor_id, teacher_name, department) VALUES
(1, 'Dr. Kwame Mensah', 'Computer Science'),
(2, 'Prof. Li Wei',      'Business Administration'),
(3, 'Dr. Ama Owusu',     'Mathematics');

-- 2. Students FIRST
INSERT INTO student (student_id, full_name, major, contact_email) VALUES
(1001, 'Daniel Boateng',  'Computer Science',   'daniel.boateng@stu.edu.cn'),
(1002, 'Ama Serwaa',      'Computer Science',   'ama.serwaa@stu.edu.cn'),
(1003, 'Kwesi Appiah',    'Software Engineering','kwesi.appiah@stu.edu.cn'),
(1004, 'Li Na',           'Business Administration','lina@stu.edu.cn'),
(1005, 'Zhang Wei',       'Mathematics',        'zhangwei@stu.edu.cn'),
(1006, 'Akosua Mensah',   'Computer Science',   'akosua.mensah@stu.edu.cn'),
(1007, 'Chen Jie',        'Business Administration','chenjie@stu.edu.cn'),
(1008, 'Yaw Osei',        'Mathematics',        'yaw.osei@stu.edu.cn'),
(1009, 'Fatima Abubakar', 'Software Engineering','fatima.a@stu.edu.cn'),
(1010, 'Wang Fang',       'Computer Science',   'wangfang@stu.edu.cn');

-- 3. Clubs
INSERT INTO club (club_id, club_name, founded_date, description, advisor_id) VALUES
(10, 'Coding Club',            '2021-09-01', 'Programming contests, hackathons and tech workshops', 1),
(11, 'Entrepreneurship Society','2020-03-15','Startup pitch events and business plan competitions',   2),
(12, 'Math & Chess Club',      '2022-02-10', 'Weekly chess matches and math problem-solving sessions',3),
(13, 'Basketball Club',        '2019-11-05', 'Inter-faculty basketball league and training',           2);

-- 4. Activities
INSERT INTO activity (activity_id, activity_name, activity_date, location, max_participants, club_id) VALUES
(20, 'Annual Hackathon 2026',      '2026-11-14', 'Engineering Hall A203', 30, 10),
(21, 'Python Basics Workshop',     '2026-11-21', 'Lab B105',               2, 10),
(22, 'Startup Pitch Night',        '2026-11-28', 'Business School Auditorium', 100, 11),
(23, 'Chess Tournament',           '2026-12-05', 'Library Room 302',       16, 12),
(24, 'Inter-Faculty Basketball',   '2026-12-06', 'Main Sports Court',      12, 13),
(25, 'AI in Business Seminar',     '2026-12-10', 'Business School Hall',   50, 11),
(26, 'Algorithm Training Camp',    '2026-12-12', 'Lab A401',               20, 10),
(27, 'Math Olympiad Training',     '2026-12-15', 'Science Building 210',   15, 12);

-- 5. Club memberships
INSERT INTO club_membership (student_id, club_id, join_date, membership_status, member_role) VALUES
(1001, 10, '2025-09-10', 'active', 'president'),
(1002, 10, '2025-09-12', 'active', 'member'),
(1003, 10, '2025-09-15', 'active', 'treasurer'),
(1006, 10, '2025-10-01', 'active', 'member'),
(1010, 10, '2026-02-20', 'active', 'member'),
(1004, 11, '2025-09-20', 'active', 'president'),
(1007, 11, '2025-10-05', 'active', 'secretary'),
(1001, 11, '2025-11-11', 'active', 'member'),
(1002, 11, '2026-01-15', 'inactive', 'member'),
(1005, 12, '2025-09-18', 'active', 'president'),
(1008, 12, '2025-09-25', 'active', 'member'),
(1006, 12, '2026-03-02', 'active', 'member'),
(1003, 13, '2025-10-10', 'active', 'captain'),
(1009, 13, '2025-10-12', 'active', 'member'),
(1008, 13, '2026-01-08', 'active', 'member'),
(1010, 13, '2026-09-01', 'inactive', 'member');

-- 6. Activity registrations
INSERT INTO activity_registration (student_id, activity_id, register_time, registration_status, attendance_status) VALUES
(1001, 20, '2026-10-20 09:15:00', 'approved', 'attended'),
(1002, 20, '2026-10-20 10:02:00', 'approved', 'attended'),
(1003, 20, '2026-10-21 14:30:00', 'approved', 'attended'),
(1006, 20, '2026-10-22 08:45:00', 'approved', 'absent'),
(1009, 20, '2026-10-25 16:20:00', 'cancelled', NULL),
(1002, 21, '2026-11-01 12:00:00', 'approved', 'attended'),
(1006, 21, '2026-11-02 09:30:00', 'approved', 'attended'),
(1010, 21, '2026-11-03 11:10:00', 'pending',  NULL),
(1004, 22, '2026-11-10 10:00:00', 'approved', 'attended'),
(1007, 22, '2026-11-10 10:05:00', 'approved', 'attended'),
(1001, 22, '2026-11-12 19:40:00', 'approved', 'absent'),
(1003, 22, '2026-11-15 13:25:00', 'pending',  NULL),
(1005, 23, '2026-11-20 08:00:00', 'approved', 'attended'),
(1008, 23, '2026-11-20 08:10:00', 'approved', 'attended'),
(1006, 23, '2026-11-21 15:45:00', 'approved', 'absent'),
(1003, 24, '2026-11-25 17:00:00', 'approved', 'attended'),
(1008, 24, '2026-11-25 17:20:00', 'approved', 'attended'),
(1009, 24, '2026-11-26 09:00:00', 'approved', 'attended'),
(1010, 24, '2026-11-27 20:30:00', 'cancelled', NULL),
(1001, 26, '2026-12-01 09:00:00', 'approved', NULL),
(1002, 26, '2026-12-01 09:05:00', 'approved', NULL),
(1010, 26, '2026-12-02 14:00:00', 'pending',  NULL);
