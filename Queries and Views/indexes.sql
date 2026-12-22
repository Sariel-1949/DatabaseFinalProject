USE databasefinals;

-- activity_registration: join/filter by activity, student, status
CREATE INDEX idx_reg_activity ON activity_registration(activity_id);
CREATE INDEX idx_reg_student  ON activity_registration(student_id);
CREATE INDEX idx_reg_status   ON activity_registration(registration_status);

-- composite helps the trigger's COUNT(*) and the "full activity" queries
CREATE INDEX idx_reg_activity_status ON activity_registration(activity_id, registration_status);

-- club_membership: join/filter by student, club, status
CREATE INDEX idx_membership_student ON club_membership(student_id);
CREATE INDEX idx_membership_club    ON club_membership(club_id);
CREATE INDEX idx_membership_status  ON club_membership(membership_status);

-- activity: join/filter by club, date
CREATE INDEX idx_activity_club ON activity(club_id);
CREATE INDEX idx_activity_date ON activity(activity_date);

-- club: join/filter by advisor
CREATE INDEX idx_club_advisor ON club(advisor_id);