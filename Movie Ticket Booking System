CREATE DATABASE MOVIE_DB;
USE MOVIE_DB;

CREATE TABLE movie_bookings (
    booking_id INT PRIMARY KEY,
    customer_name VARCHAR(50) NOT NULL,
    movie_name VARCHAR(50) NOT NULL,
    theatre_name VARCHAR(50),
    tickets INT CHECK (tickets > 0),
    ticket_price DECIMAL(10,2) CHECK (ticket_price > 0),
    booking_date DATE
);

INSERT INTO movie_bookings
(booking_id, customer_name, movie_name, theatre_name, tickets, ticket_price, booking_date)
VALUES
(1, 'Sanjay', 'Leo', 'PVR Cinemas', 10, 200, '2025-01-15'),
(2, 'sugu', 'Jailer', 'AGS Cinemas', 15, 180, '2025-02-10'),
(3, 'Priya', 'Leo', 'PVR Cinemas', 12, 200, '2025-03-20'),
(4, 'Divya', 'Vikram', 'INOX Cinemas', 8, 150, '2024-06-12'),
(5, 'Rahul', 'Jailer', 'AGS Cinemas', 10, 180, '2025-04-18'),
(6, 'Karthik', 'Leo', 'PVR Cinemas', 5, 200, '2024-08-25'),
(7, 'Mona', 'Vikram', 'INOX Cinemas', 15, 150, '2025-05-14'),
(8, 'vanitha', 'Jailer', 'AGS Cinemas', 8, 180, '2025-07-22');

SELECT UPPER(movie_name) AS movie_name FROM movie_bookings;
select movie_name,year(booking_date) as booking_year from movie_bookings;
select movie_name,sum(tickets*ticket_price) as total_revenue from movie_bookings group by movie_name;
select movie_name,sum(tickets) as total_tickets,theatre_name from movie_bookings group by theatre_name,movie_name;
select movie_name,sum(tickets) as total_tickets from movie_bookings group by movie_name;
select movie_name,sum(tickets) as total_tickets from movie_bookings group by movie_name having sum(tickets)> 20;
select theatre_name,sum(tickets*ticket_price) as total_revenue from movie_bookings group by theatre_name order by total_revenue desc;
select customer_name from movie_bookings where customer_name like '%a%';
