USE databasefinals;

DELIMITER //

-- . All activities a student registered for
CREATE PROCEDURE sp_get_student_activities(IN p_student_id INT)
BEGIN
    SELECT ar.reg_id,
           ar.registration_status,
           ar.attendance_status,
           ar.register_time,
           a.activity_id,
           a.activity_name,
           a.activity_date,
           a.location,
           c.club_name
    FROM activity_registration ar
    JOIN activity a ON a.activity_id = ar.activity_id
    JOIN club c     ON c.club_id     = a.club_id
    WHERE ar.student_id = p_student_id
    ORDER BY a.activity_date;
END //

-- . Count active members in a club
CREATE PROCEDURE sp_count_club_members(IN p_club_id INT)
BEGIN
    SELECT COUNT(*) AS active_member_count
    FROM club_membership
    WHERE club_id = p_club_id
      AND membership_status = 'active';
END //

-- . Cancel a registration
CREATE PROCEDURE sp_cancel_registration(IN p_reg_id INT)
BEGIN
    UPDATE activity_registration
    SET registration_status = 'cancelled'
    WHERE reg_id = p_reg_id;

    -- optional feedback
    SELECT ROW_COUNT() AS rows_updated;
END //

DELIMITER ;