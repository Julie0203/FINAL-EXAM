-- Final Exam MIS 443 Q4 - 2024-2025 - Skeleton
-- Your ID: 2132300228
-- Your Name: HUYNH THUY BAO TRAM
/*
Question 1 (10 marks): Create a database named “yourfullname” (e.g: dangthaidoan”) use PGAdmin, then create a schema name “cd” that has three tables: members, bookings and facilities 
using SQL statements. Ensure each table includes appropriate primary and foreign keys, and data types. 
Submit the SQL script as part of your answer.


-- Q1.A Check tables
SELECT table_name, column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'ba' 
ORDER BY table_name, ordinal_position;

-- Q1. B. check table student
DROP TABLE IF EXISTS ba.students;
-- Your answer here
CREATE TABLE IF NOT EXISTS ba.students (
student_id SERIAL PRIMARY KEY,
full_name  VARCHAR(200) NOT NULL,
student_email VARCHAR(320),
created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

INSERT INTO ba.students (student_id, full_name, student_email, created_at) VALUES
(2132300228, 'huynhthuybaotram', 'tramhuynh@gmail.com', '2021-11-11 11:00:11');

SELECT* FROM ba.students;

-- End your answer
*/

/*
Question 2 (10 marks): Write an SQL query to find the top 3 facilities that have been booked the most number of total slots (not just number of bookings).
Display their facility ID and the total number of slots booked, sorted from highest to lowest.

-- Your answer here
SELECT 
b.facid,
SUM(b.slots) as total_slots
FROM ba.bookings b
GROUP BY b.facid
ORDER BY total_slots desc
LIMIT 3;

-- End your answer
*/
/*
Question 3 (20 marks): Write an SQL query to display all bookings that lasted more than 2 slots, along with the member ID, facility ID, and facility name, 
sorted by member ID and then by start time (ascending).

-- Your answer here
SELECT 
b.bookid,
b.memid,
b.facid,
f.name as facilityname,
b.starttime,
b.slots
FROM ba.bookings b
JOIN ba.facilities f on f.facid = b.facid
WHERE b.slots > 2
ORDER BY b.memid asc, b.starttime asc;

-- End your answer
*/
/*
Question 4 (20 marks):  Write an SQL query to display each member and the number of bookings they made for facility ID = 1. 
Include all members, even those who have never booked that facility.

-- Your answer here
SELECT 
m.memid,
CONCAT(m.surname, ' ', m.firstname) as membername,
COUNT(b.bookid) as facility1_bookings
FROM ba.members  m
LEFT JOIN ba.bookings b on b.memid = m.memid 
and b.facid = 1
GROUP BY m.memid, m.firstname, m.surname
ORDER BY facility1_bookings desc;

-- End your answer
*/

/*
Question 5 (20 marks):   Write an SQL query to show the total number of slots booked by guests (memid = 0) for each facility.
Include the facility name and display the result in descending order of total slots used.

-- Your answer here
SELECT 
b.facid,
f.name as facility_name,
SUM(b.slots) as totalguestslots
FROM ba.bookings b
INNER JOIN ba.facilities f on b.facid = f.facid
WHERE b.memid = 0
GROUP BY b.facid, f.name
ORDER BY totalguestslots desc;

---CTE STYPE
WITH guestslots_summary as (
SELECT 
b.facid,
f.name as facility_name,
SUM(b.slots) as totalguestslots
FROM ba.bookings b
INNER JOIN ba.facilities f on b.facid = f.facid
WHERE b.memid = 0
GROUP BY b.facid, f.name
)
SELECT * FROM guestslots_summary
ORDER BY totalguestslots desc;

-- End your answer

*/
/*
Question 6 (20 marks): Write an SQL query to rank members based on their total number of bookings. 
Members with the same number of bookings should have the same rank. Only include members who have made at least one booking

-- Your answer here
SELECT 
m.memid,
CONCAT (surname, ' ', firstname) as member_name,
count(b.slots) as max_slot,
RANK() OVER (ORDER BY count (b.slots) desc) AS rank_slots
FROM ba.bookings b
INNER JOIN ba.members m on b.memid = m.memid
GROUP BY m.memid, m.firstname, m.surname
ORDER BY rank_slots asc;
-- End your answer
*/
