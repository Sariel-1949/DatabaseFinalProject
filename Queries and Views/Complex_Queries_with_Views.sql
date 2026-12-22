-- active members of a specific club 
SELECT * FROM v_club_active_members WHERE club_id = 10;

-- every activity with club name and approved count
SELECT activity_id, activity_name, club_name, approved_count, capacity
FROM v_activity_registration_summary
ORDER BY activity_id;

-- students in more than one club
SELECT student_id, full_name, COUNT(DISTINCT club_id) AS number_of_clubs
FROM v_student_club_list
GROUP BY student_id, full_name
HAVING COUNT(DISTINCT club_id) > 1;

-- full activities
SELECT activity_id, activity_name, club_name, approved_count, capacity
FROM v_activity_registration_summary
WHERE approved_count >= capacity;