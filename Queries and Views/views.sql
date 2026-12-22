USE databasefinals;

-- . Active members + their club role
CREATE OR REPLACE VIEW v_club_active_members AS
SELECT cm.club_id,
       c.club_name,
       s.student_id,
       s.full_name,
       s.major,
       s.contact_email,
       cm.member_role,
       cm.join_date,
       cm.membership_status
FROM club_membership cm
JOIN student s ON s.student_id = cm.student_id
JOIN club c    ON c.club_id    = cm.club_id
WHERE cm.membership_status = 'active';

-- . Activity name, club, approved count, capacity
CREATE OR REPLACE VIEW v_activity_registration_summary AS
SELECT a.activity_id,
       a.activity_name,
       a.activity_date,
       a.location,
       c.club_id,
       c.club_name,
       a.max_participants AS capacity,
       COUNT(ar.reg_id) AS approved_count,
       (a.max_participants - COUNT(ar.reg_id)) AS remaining_slots
FROM activity a
JOIN club c ON c.club_id = a.club_id
LEFT JOIN activity_registration ar
       ON ar.activity_id = a.activity_id
      AND ar.registration_status = 'approved'
GROUP BY a.activity_id, a.activity_name, a.activity_date, a.location,
         c.club_id, c.club_name, a.max_participants;

-- . Student + all clubs they belong to
CREATE OR REPLACE VIEW v_student_club_list AS
SELECT s.student_id,
       s.full_name,
       s.major,
       s.contact_email,
       c.club_id,
       c.club_name,
       cm.member_role,
       cm.join_date,
       cm.membership_status
FROM student s
JOIN club_membership cm ON cm.student_id = s.student_id
JOIN club c            ON c.club_id     = cm.club_id;