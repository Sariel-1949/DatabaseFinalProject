USE databasefinals;

--  List all active members of a specific club, show their role
SELECT s.student_id, s.full_name, s.major, s.contact_email,
       cm.member_role, cm.join_date, cm.membership_status
FROM club_membership cm
JOIN student s ON s.student_id = cm.student_id
WHERE cm.club_id = 10                 
  AND cm.membership_status = 'active';

--  Show every activity, club name, number of approved registered students
SELECT a.activity_id, a.activity_name, a.activity_date, a.location,
       c.club_name,
       COUNT(ar.reg_id) AS approved_registered_students
FROM activity a
JOIN club c ON c.club_id = a.club_id
LEFT JOIN activity_registration ar
       ON ar.activity_id = a.activity_id
      AND ar.registration_status = 'approved'
GROUP BY a.activity_id, a.activity_name, a.activity_date, a.location, c.club_name
ORDER BY a.activity_id;

--  Find students who joined more than one club
SELECT s.student_id, s.full_name, s.major, s.contact_email,
       COUNT(DISTINCT cm.club_id) AS number_of_clubs
FROM student s
JOIN club_membership cm ON cm.student_id = s.student_id
GROUP BY s.student_id, s.full_name, s.major, s.contact_email
HAVING COUNT(DISTINCT cm.club_id) > 1;

--  List activities that are full (hit max_participants)
SELECT a.activity_id, a.activity_name, a.activity_date, a.location,
       a.max_participants,
       COUNT(ar.reg_id) AS approved_count
FROM activity a
LEFT JOIN activity_registration ar
       ON ar.activity_id = a.activity_id
      AND ar.registration_status = 'approved'
GROUP BY a.activity_id, a.activity_name, a.activity_date, a.location, a.max_participants
HAVING COUNT(ar.reg_id) >= a.max_participants;

--  Show attendance summary for each activity
SELECT a.activity_id, a.activity_name, a.activity_date,
       COUNT(ar.reg_id) AS total_registrations,
       SUM(CASE WHEN ar.attendance_status = 'present' THEN 1 ELSE 0 END) AS present_count,
       SUM(CASE WHEN ar.attendance_status = 'absent'  THEN 1 ELSE 0 END) AS absent_count,
       SUM(CASE WHEN ar.attendance_status IS NULL OR ar.attendance_status = 'pending'
                THEN 1 ELSE 0 END) AS pending_or_unknown
FROM activity a
LEFT JOIN activity_registration ar ON ar.activity_id = a.activity_id
GROUP BY a.activity_id, a.activity_name, a.activity_date
ORDER BY a.activity_id;

-- Find all clubs supervised by a specific advisor
SELECT c.club_id, c.club_name, c.founded_date, c.description,
       ca.advisor_id, ca.teacher_name, ca.department
FROM club c
JOIN club_advisor ca ON ca.advisor_id = c.advisor_id
WHERE ca.advisor_id = 1;             