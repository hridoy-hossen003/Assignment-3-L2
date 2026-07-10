-- =========================================================================
-- SYSTEM: Football Ticket Booking System Database Setup Template
-- DESCRIPTION: Pseudo-DDL Template for Table Creation & Data Insertion
-- INSTRUCTIONS: Replace 'TYPE' and the constraint placeholders with your own
--               actual data types, relational keys, and check criteria.
-- =========================================================================

-- DROP TABLES IF THEY ALREADY EXIST TO PREVENT CONFLICTS
DROP TABLE IF EXISTS Bookings;
DROP TABLE IF EXISTS Matches;
DROP TABLE IF EXISTS Users;

-- =========================================================================
-- 1. CREATE USERS TABLE
-- =========================================================================
CREATE TABLE Users (
  user_id serial PRIMARY KEY,
  full_name varchar(50),
  email varchar(50) UNIQUE,
  role varchar(30) CHECK (role IN ('Football Fan', 'Ticket Manager')),
  phone_number varchar(20)
); 
    -- Write your constraint to make 'user_id' the Primary Key
    -- Write your constraint to ensure 'email' values are never duplicated
    -- Write your check constraint to restrict 'role' to specific allowed strings


-- =========================================================================
-- 2. CREATE MATCHES TABLE
-- =========================================================================
CREATE TABLE Matches (
  match_id serial PRIMARY KEY,
  fixture varchar(100),
  tournament_category varchar(30) CHECK (
    tournament_category IN ('Champions League', 'Premier League', 'Serie A')
  ),
  base_ticket_price decimal(10, 2) CHECK (base_ticket_price >= 0),
  match_status varchar(30) CHECK (
    match_status IN (
      'Available',
      'Selling Fast',
      'Sold Out',
      'Postponed'
    )
  )
);

    -- Write your constraint to make 'match_id' the Primary Key
    -- Write your check constraint to prevent negative ticket prices
    -- Write your check constraint to restrict 'match_status' values


-- =========================================================================
-- 3. CREATE BOOKINGS TABLE
-- =========================================================================

CREATE TABLE Bookings (
  booking_id serial PRIMARY KEY,
  user_id int REFERENCES users (user_id) ON DELETE CASCADE,
  match_id int REFERENCES matches (match_id) ON DELETE CASCADE,
  seat_number varchar(10),
  payment_status varchar(20) CHECK (
    payment_status IN ('Pending', 'Confirmed', 'Cancelled', 'Refunded')
  ),
  total_cost decimal(10, 2) CHECK (total_cost >= 0)
);

    -- Write your constraint to make 'booking_id' the Primary Key
    -- Write your Foreign Key constraint linking 'user_id' to the Users table
    -- Write your Foreign Key constraint linking 'match_id' to the Matches table
    -- Write your check constraint to ensure 'total_cost' is non-negative
    -- Write your check constraint to restrict 'payment_status' values


-- =========================================================================
-- DATA SEEDING: INSERT SAMPLE DATA INTO USERS
-- =========================================================================
INSERT INTO Users (full_name, email, role, phone_number) VALUES
('Tanvir Rahman', 'tanvir@mail.com', 'Football Fan', '+8801711111111'),
('Asif Haque', 'asif@mail.com', 'Football Fan', '+8801722222222'),
('Sajjad Rahman', 'sajjad@mail.com', 'Ticket Manager', '+8801733333333'),
('Jannat Ara', 'jannat@mail.com', 'Football Fan', NULL),
('Rahim Uddin', 'rahim@mail.com', 'Football Fan', '+8801744444444'),
('Karim Hossain', 'karim@mail.com', 'Football Fan', '+8801755555555'),
('Nusrat Jahan', 'nusrat@mail.com', 'Ticket Manager', '+8801766666666'),
('Farhan Ahmed', 'farhan@mail.com', 'Football Fan', '+8801777777777'),
('Sumaiya Akter', 'sumaiya@mail.com', 'Football Fan', '+8801788888888'),
('Rakib Hassan', 'rakib@mail.com', 'Football Fan', '+8801799999999'),
('Mehedi Islam', 'mehedi@mail.com', 'Ticket Manager', '+8801811111111'),
('Tania Begum', 'tania@mail.com', 'Football Fan', '+8801822222222'),
('Sabbir Rahman', 'sabbir@mail.com', 'Football Fan', '+8801833333333'),
('Nasrin Akter', 'nasrin@mail.com', 'Football Fan', NULL),
('Imran Khan', 'imran@mail.com', 'Football Fan', '+8801855555555'),
('Sharmin Sultana', 'sharmin@mail.com', 'Ticket Manager', '+8801866666666'),
('Arif Hossain', 'arif@mail.com', 'Football Fan', '+8801877777777'),
('Mitu Akter', 'mitu@mail.com', 'Football Fan', '+8801888888888'),
('Zahid Islam', 'zahid@mail.com', 'Football Fan', '+8801899999999'),
('Poly Begum', 'poly@mail.com', 'Football Fan', '+8801911111111');

-- =========================================================================
-- DATA SEEDING: INSERT SAMPLE DATA INTO MATCHES
-- =========================================================================
INSERT INTO Matches (match_id, fixture, tournament_category, base_ticket_price, match_status) VALUES
(101, 'Real Madrid vs Barcelona', 'Champions League', 150.00, 'Available'),
(102, 'Man City vs Liverpool', 'Premier League', 120.00, 'Selling Fast'),
(103, 'Bayern Munich vs PSG', 'Champions League', 130.00, 'Available'),
(104, 'AC Milan vs Inter Milan', 'Serie A', 90.00, 'Sold Out'),
(105, 'Juventus vs Roma', 'Serie A', 80.00, 'Available'),
(106, 'Arsenal vs Chelsea', 'Premier League', 110.00, 'Available'),
(107, 'Atletico Madrid vs Sevilla', 'Champions League', 140.00, 'Selling Fast'),
(108, 'Napoli vs Lazio', 'Serie A', 85.00, 'Available'),
(109, 'Borussia Dortmund vs RB Leipzig', 'Champions League', 125.00, 'Postponed'),
(110, 'Tottenham vs Manchester United', 'Premier League', 115.00, 'Sold Out'),
(111, 'Inter Milan vs Juventus', 'Serie A', 95.00, 'Available'),
(112, 'Liverpool vs Arsenal', 'Premier League', 130.00, 'Selling Fast'),
(113, 'Barcelona vs Atletico Madrid', 'Champions League', 145.00, 'Available'),
(114, 'Roma vs Napoli', 'Serie A', 88.00, 'Available'),
(115, 'Chelsea vs Manchester City', 'Premier League', 135.00, 'Selling Fast');

-- =========================================================================
-- DATA SEEDING: INSERT SAMPLE DATA INTO BOOKINGS
-- =========================================================================
INSERT INTO Bookings (booking_id, user_id, match_id, seat_number, payment_status, total_cost) VALUES
(501, 1, 101, 'A-12', 'Confirmed', 150.00),
(502, 1, 102, 'B-04', 'Confirmed', 120.00),
(503, 2, 101, 'A-13', 'Confirmed', 150.00),
(504, 2, 101, NULL, NULL, 150.00),
(505, 3, 102, 'C-20', 'Pending', 120.00),
(506, 4, 103, 'D-05', 'Confirmed', 130.00),
(507, 5, 104, 'E-08', 'Cancelled', 90.00),
(508, 6, 105, 'F-11', 'Confirmed', 80.00),
(509, 7, 106, 'G-03', 'Pending', 110.00),
(510, 8, 107, 'H-07', 'Confirmed', 140.00),
(511, 9, 108, 'A-01', 'Refunded', 85.00),
(512, 10, 109, 'B-09', 'Confirmed', 125.00),
(513, 11, 110, 'C-14', 'Cancelled', 115.00),
(514, 12, 111, 'D-02', 'Confirmed', 95.00),
(515, 13, 112, 'E-06', 'Pending', 130.00),
(516, 14, 113, 'F-10', 'Confirmed', 145.00),
(517, 15, 114, 'G-04', 'Confirmed', 88.00),
(518, 16, 115, 'H-12', 'Pending', 135.00),
(519, 17, 101, 'A-15', 'Confirmed', 150.00),
(520, 18, 102, 'B-16', 'Cancelled', 120.00),
(521, 19, 103, 'C-17', 'Confirmed', 130.00),
(522, 20, 104, 'D-18', 'Refunded', 90.00),
(523, 1, 105, 'E-19', 'Confirmed', 80.00),
(524, 2, 106, 'F-20', 'Pending', 110.00),
(525, 3, 107, NULL, NULL, 140.00),
(526, 4, 108, 'G-21', 'Confirmed', 85.00),
(527, 5, 109, 'H-22', 'Cancelled', 125.00),
(528, 6, 110, 'A-23', 'Confirmed', 115.00),
(529, 7, 111, 'B-24', 'Pending', 95.00),
(530, 8, 112, 'C-25', 'Confirmed', 130.00);


-- =========================================================================
-- Query 1: Retrieve all upcoming football matches belonging to the 'Champions League' where the match status is 'Available'.
-- =========================================================================
SELECT
  match_id,
  fixture,
  base_ticket_price
FROM
  matches
WHERE
  (tournament_category = 'Champions League')
  AND (match_status = 'Available') ; 

-- =========================================================================
-- Query 2: Search for all users whose full names start with 'Tanvir' or contain the phrase 'Haque' (case-insensitive).
-- =========================================================================

SELECT
  user_id,
  full_name,
  email
FROM
  users
WHERE
  full_name ILIKE 'Tanvir%'
  OR full_name ILIKE '%haque%' ;



-- =========================================================================
-- Query 3: Retrieve all booking records where the payment status is missing (NULL), replacing the empty result with 'Action Required'.
-- =========================================================================

SELECT
  booking_id,
  user_id,
  match_id,
  coalesce(payment_status, 'Action Required') AS systematic_status
FROM
  bookings
WHERE
  payment_status IS NULl 


-- =========================================================================
-- Query 4: Retrieve match booking details along with the User's full name and the scheduled Match fixture teams.
-- =========================================================================
SELECT
  bookings.booking_id,
  users.full_name,
  matches.fixture,
  bookings.total_cost
FROM
  bookings
  JOIN users ON bookings.user_id = users.user_id
  JOIN matches ON bookings.match_id = matches.match_id ;


  
-- =========================================================================
-- Query 5: Display a comprehensive list of all users and their booking IDs, ensuring that fans who have never bought a ticket are still listed.
-- =========================================================================
SELECT
  users.user_id,
  users.full_name,
  bookings.booking_id
FROM
  users
  LEFT JOIN bookings ON bookings.user_id = users.user_id ;

-- =========================================================================
-- Query 6: Find all ticket bookings where the total cost is strictly higher than the average cost of all ticket bookings.
-- =========================================================================
  SELECT
  booking_id,
  match_id,
  total_cost
FROM
  bookings
WHERE
  total_cost > (select avg(total_cost) from bookings) ;

-- =========================================================================
-- Query 7: Retrieve the top 2 most expensive matches sorted by base ticket price, skipping the absolute highest premium match.
-- =========================================================================

SELECT
  match_id ,fixture , base_ticket_price
FROM
  matches
WHERE
  base_ticket_price < (
    SELECT
      max(base_ticket_price)
    FROM
      matches
  )
ORDER BY
  base_ticket_price DESC
LIMIT
  2 ;
