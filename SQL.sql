select* from ola1;


--1. Retrieve all successful bookings:
create view scuccessful_booking as 
select * from ola1
where booking_status='Success';

select * from scuccessful_booking;

--2. Find the average ride distance for each vehicle type:

create view average_ride_distance AS
select vehicle_type, avg(ride_distance)
as avg_distance from ola1
group by vehicle_type;

select * from average_ride_distance;

--3. Get the total number of cancelled rides by customers:

select * from ola1;

select booking_status, count(booking_status)
from ola1
group by booking_status;

--or

select booking_status, count(*) from ola1
where booking_status='Canceled by Customer'
group by booking_status;

--or
select count(*) from ola1
where booking_status='Canceled by Customer';

--4. List the top 5 customers who booked the highest number of rides:
select * from ola1;

select customer_id, count(customer_id) as total_rides
from ola1
group by customer_id
order by total_rides desc
limit 5;


--5. Get the number of rides cancelled by drivers due to personal and car-related issues:

select canceled_rides_by_driver, count(*)
from ola1
where canceled_rides_by_driver='Personal & Car related issue'
group by canceled_rides_by_driver;



--6. Find the maximum and minimum driver ratings for Prime Sedan bookings:


select max(driver_ratings) as maximum_rating, min(driver_ratings)as minimum_rating from ola1
where vehicle_type='Prime Sedan';


--7. Retrieve all rides where payment was made using UPI:

select payment_method, count(*)
from ola1
group by payment_method;

select * from ola1
where payment_method='UPI';


--8. Find the average customer rating per vehicle type:

select vehicle_type, avg(customer_rating) as average_coustomer_rating
from ola1
group by vehicle_type;

--9. Calculate the total booking value of rides completed successfully:

select sum(booking_value) as total_booking_value
from ola1
where booking_status='Success';

--10. List all incomplete rides along with the reason:

select * from ola1;

select booking_id, incomplete_rides, incomplete_rides_reason from ola1
where incomplete_rides='Yes';


















































