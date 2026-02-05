ALTER TABLE gold_membership_users
ADD Status VARCHAR(5);

UPDATE gold_membership_users
SET Status='Yes';

INSERT INTO gold_membership_users
SELECT userid,signup_date,'No'
FROM users
WHERE userid NOT IN (SELECT userid FROM gold_membership_users);


select* from gold_membership_users;