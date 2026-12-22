DELIMITER //
CREATE TRIGGER before_activity_registration_insert
BEFORE INSERT ON activity_registration
FOR EACH ROW
BEGIN
    DECLARE approved_count INT;
    DECLARE activity_max INT;

    -- get the max participants limit for this activity
    SELECT max_participants INTO activity_max
    FROM activity
    WHERE activity_id = NEW.activity_id;

    -- count existing approved registrations
    SELECT COUNT(*) INTO approved_count
    FROM activity_registration
    WHERE activity_id = NEW.activity_id
      AND registration_status = 'approved';

    -- only block if the new row itself is approved
    IF NEW.registration_status = 'approved' AND approved_count >= activity_max THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Cannot register: activity has reached maximum participants.';
    END IF;
END //
DELIMITER ;
