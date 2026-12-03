show databases;
use c_b_s;
create table customers(
customer_id int primary key auto_increment,
Name varchar(50),
phone int,
email varchar(50),
address varchar(50)
);
alter table customers 
modify phone bigint;
select * from customers;
insert into customers (Name, phone, email, address) values
('Mohit Varma','9178965420','mohit@gmail.com','Pune'),
('Nancy Green','8983407456','nancy@gmail.com','Mumbai'),
('Rajiesh Guru','8741256398','rajesh@gmail.com','Delhi'),
('Pankaj Mehta','9123443213','pankaj@gmail.com','Pune'),
('Rohit Singh','9876578960','rohit@gmail.com','Nagpur'),
('Sneha Acharye','8965443215','sneha@gmail.com','Pune'),
('Vivek Gopichand','9456543216','vivek@gmail.com','Delhi'),
('Avesh Asrani','9676543217','avesh@gmail.com','Mumbai'),
('Sourabh Pal','9871234218','Pal@gmail.com','Hyderabad'),
('Pookie Baba','7876543219','pookie@gmail.com','Ahmedabad');
create table Drivers(
driver_id int primary key auto_increment,
name varchar(50),
phone bigint,
license_number varchar(50),
join_date date,
year_of_experiance float
);
alter table Drivers
add column ratings float;

alter table Drivers
drop column join_date;

select * from Drivers;

insert into Drivers (name, phone, license_number, year_of_experiance,ratings) values
('Altaf Shaikh','9000000001','LIC001',1.5,4.5),
('Mahesh Chavan','9000000002','LIC002',6.6,4.9),
('Dipak Pawar','9000000003','LIC003',7.4,4.2),
('Dinesh Karthik','9000000004','LIC004',3,3.2),
('Veran Jha','9000000005','LIC005',5,3.9),
('Ajay Atul','9000000006','LIC006',5,4),
('Sanjay Singh','9000000007','LIC007',0.5,4.5),
('Kaleen Bhaiyya','9000000008','LIC008',6.3,5),
('Maqbool Pathan','9000000009','LIC009',9.1,5),
('Arshad Warsi','9000000010','LIC010',5.6,4.4);

show tables;
create table Cabs(
cab_id int primary key auto_increment,
driver_id int,
cab_no varchar(50),
model varchar(20),
status varchar(20),
foreign key(driver_id) references Drivers(driver_id)
);

alter table Cabs
add column cab_type varchar(50);
insert into Cabs(driver_id, cab_no, model, status,cab_type) values
(1,'MH12AB1234','Swift','Mini','Available'),
(2,'DH01WS1235','Dzire','Sedan','Booked'),
(3,'MH14BC1236','Ertiga','SUV','Available'),
(4,'KL10AB1237','Innova','SUV','Booked'),
(5,'WB05MN1238','WagonR','Mini','Available'),
(6,'BH01YZ1239','Aura','Sedan','Available'),
(7,'MH12QR1240','XUV500','SUV','Booked'),
(8,'DH01TU1241','Alto','Mini','Available'),
(9,'MH12AB1242','Verna','Sedan','Booked'),
(10,'MH12AB1243','Fortuner','SUV','Available');

select * from Cabs;
create table Bookings(
booking_id int primary key auto_increment,
customer_id int,
cab_id int,
pickup_location varchar(50),
drop_location varchar (50),
status varchar(50),
fare bigint,
foreign key(customer_id) references customers(customer_id),
foreign key(cab_id) references Cabs(cab_id)
);

insert into Bookings(customer_id, cab_id, pickup_location, drop_location, status, fare, booking_date, trip_start_time,trip_end_time) values
(1,1,'Pune','Kolkatta','Completed',4500,'2026-07-28','2026-07-29 08:30:00','2026-07-31 09:10:00'),
(2,2,'Mumbai','Delhi','Completed',2899,'2026-07-25','2026-07-30 12:30:00','2026-07-31 10:15:00'),
(3,3,'Delhi','Meerut','Pending',2000,'2026-07-24','2026-07-31 08:30:00','2026-07-31 12:50:00'),
(4,4,'Nashik','Nagpur','Completed',1456,'2026-07-23','2026-07-31 06:30:00','2026-07-31 11:25:00'),
(5,5,'Indore','Bellary','Cancelled',7600,'2026-07-26','2026-07-29 08:30:00','2026-07-31 09:10:00'),
(6,6,'Nizampur','Guhati','Completed',2200,'2026-07-28','2026-07-30 12:30:00','2026-07-31 04:55:00'),
(7,7,'Usamanabad','Chennai','Pending',5710,'2026-07-27','2026-07-30 08:30:00','2026-07-31 12:10:00'),
(8,8,'Mumbai','Goa','Completed',1550,'2026-07-30','2026-07-30 04:30:00','2026-07-30 12:55:00'),
(9,9,'Hyderabad','Guntakal','Completed',6500,'2026-07-29','2026-07-31 08:30:00','2026-07-31 12:10:00'),
(10,10,'Ahmedabad','Panjim','Pending',4400,'2026-07-29','2026-07-30 11:45:00','2026-07-31 04:55:00');

select * from Bookings;

alter table Bookings
add column fare float;

create table TripDetails(
trip_id int PRIMARY KEY AUTO_INCREMENT,
booking_id int,
distance_km decimal(5,2),
fare decimal(8,2),
payment_status varchar(20),
foreign key(booking_id) references Bookings(booking_id)
);

insert into TripDetails (booking_id,distance_km, fare, payment_status) values
(1,450,4500,'Paid'),
(2,359,2899,'Paid'),
(3,65,1100,'Unpaid'),
(4,75,1400,'Paid'),
(5,560,7700,'Refunded'),
(6,120,2200,'Paid'),
(7,375,5710,'Unpaid'),
(8,70,1550,'Paid'),
(9,85,1700,'Paid'),
(10,275,4400,'Unpaid');

select * from TripDetails;

create table Feedbacks(
feedback_id int primary key auto_increment,
trip_id int,
customer_id int,
customer_rating float,
comments varchar(50),
foreign key (trip_id) references TripDetails(trip_id),
foreign key (customer_id) references customers(customer_id)
);

insert into Feedbacks(trip_id, customer_id, customer_rating, comments) values
(1,1,5,'Excellent service'),
(2,2,5,'Good ride'),
(3,3,3,'Average'),
(4,4,4,'Very comfortable'),
(5,5,1,'Driver was not answered'),
(6,6,4,'Nice trip'),
(7,7,3,'Okay service'),
(8,8,5,'Great experience'),
(9,9,5,'Smooth ride'),
(10,10,4,'Satisfactory');

select * from Feedbacks;

create table Payments(
payment_id int primary key auto_increment,
trip_id int,
amount decimal(10,2),
payment_method varchar(50),
payment_status varchar(50),
payment_date datetime default current_timestamp,
foreign key (trip_id) references TripDetails(trip_id)
);

insert into Payments(trip_id, amount, payment_method, payment_status, payment_date) values
(1,4500,'UPI','Paid',NOW()),
(2,2899,'Card','Paid',NOW()),
(3,1100,'Cash','Paid',NOW()),
(4,1400,'UPI','Pending',NOW()),
(5,7700,'Card','Paid',NOW()),
(6,2200,'UPI','Paid',NOW()),
(7,5710,'Cash','Pending',NOW()),
(8,1550,'Card','Paid',NOW()),
(9,1700,'UPI','Paid',NOW()),
(10,4400,'Cash','Pending',NOW());

UPDATE Bookings
SET trip_end_time = CASE booking_id
    WHEN 1 THEN '2026-08-02 09:10:00'
    WHEN 2 THEN '2026-08-1 10:15:00'
    WHEN 3 THEN '2026-07-31 12:50:00'
    WHEN 4 THEN '2026-08-01 11:25:00'
    WHEN 5 THEN '2026-08-02 09:10:00'
    WHEN 6 THEN '2026-07-31 04:55:00'
    WHEN 7 THEN '2026-07-30 12:10:00'
    WHEN 8 THEN '2026-08-01 12:55:00'
    WHEN 9 THEN '2026-08-02 12:10:00'
    WHEN 10 THEN '2026-07-31 04:55:00'
END;

select * from Bookings;

# 1.Customer & Booking Analysis
 #Problem 1:dentify customers with the most completed bookings
 select c.customer_id, c.Name, count(*) as total_completed
 from Customers c
 join Bookings b
  on c.customer_id= b.customer_id
 where b.status='Completed'
 group by c.customer_id, c.Name
 order by total_completed desc;
/* Insight: 1.Customers who have completed the highest number of bookings demonstrate strong loyalty and satisfaction with the service. 
			2.Their consistent usage suggests trust in reliability, convenience, and overall experience.*/

select * from Bookings;

#Problem 2:Find customers who cancel more than 30% of their bookings
select c.customer_id, c.name,
	sum(case when status='Cancelled' then 1 else 0 end)*100/count(*) as cancel
    from Customers c
    join Bookings b
    on c.customer_id=b.customer_id
    group by c.customer_id, c.name
    having cancel > 30;
   /*Analytical Insight: 1.Customers with frequent cancellations may face issues such as long waiting times, driver unavailability, or sudden changes in travel plans. 
   Recommendation: 1.The company should analyze feedback from these customers, improve real-time communication (e.g., driver ETA updates), and offer flexible rescheduling */

#Problem 3:Determine the busiest day of the week 
select dayname(booking_date) as day,
count(*) as total_bookings
from Bookings
group by day
order by total_bookings desc;
/*Optimization Strategy: 1.The company should increase driver shifts or dynamic allocation on peak days.
2.use predictive analytics to forecast demand, and implement surge pricing or incentives to ensure adequate supply and minimize delays.*/

# 2. Driver Performance & Efficeincy
  # Problem1: Drivers with Avg Rating < 3 (Last 3 Months)
  select d.name, avg(f.customer_rating) as avg_rating
  from Drivers d
  join Cabs c on d.driver_id=c.driver_id
  join Bookings b on c.cab_id=b.cab_id
  join TripDetails t on b.booking_id=t.booking_id
  join Feedbacks f on t.trip_id = f.trip_id
  where f.feedback_date >=date_sub(curdate(), interval 3 month)
  group by d.driver_id
  having avg_rating < 3; 
  /*Strategy: 1.The company should implement targeted training programs, regular feedback reviews.
			  2.incentive-based performance tracking to help these drivers improve service quality and regain customer trust.*/

 # Problem2: Top 5 Drivers with longest trips
  select d.name, sum(t.distance_km) as total_distance
  from Drivers d
  join Cabs c on d.driver_id=c.driver_id
  join Bookings b on c.cab_id=b.cab_id
  join TripDetails t on b.booking_id=t.booking_id
  group by d.driver_id
  order by total_distance desc limit 5;
  /*Insight:1.The company can leverage these drivers for long-distance or premium bookings, 
            2.while ensuring balanced workload distribution to prevent fatigue and maintain service quality.*/
   
  # Problem3: Drivers with high cancellation %
	select d.name,
    COUNT(case when b.status='Cancelled' then 1 end)*100.0/COUNT(*) as cancel_rate
	from Drivers d
	join Cabs c ON d.driver_id = c.driver_id
	join Bookings b ON c.cab_id = b.cab_id
	group by d.driver_id
	having cancel_rate > 30;
    /*Insight: 1.poor communication, or dissatisfaction with assigned routes. This pattern can negatively affect customer trust and service consistency.
    Actionable Recommendation: The company should monitor cancellation trends, provide targeted training or incentives for consistent drivers,
    implement stricter performance reviews to ensure reliability and reduce future cancellations.*/
    
# 3. Revenue & Basic Matrics
 # Problem1: Total revenue (last 6 months)
  select sum(p.amount) as total_revenue
  from Payments p
  where p.payment_status = 'Paid'
  and p.payment_date >= date_sub(curdate(), interval 6 month);
  /*Analytical Insight: 1. To sustain or boost revenue, the company should analyze peak months.
  2.identify factors driving higher bookings (such as promotions or holidays), and replicate those strategies 
  3.while addressing low-performing periods through targeted marketing or dynamic pricing.*/
  
  # Problem2: Top 3 frequent routes
	select pickup_location, drop_location, count(*) as total_trips
	from Bookings
	group by pickup_location, drop_location
	order by total_trips desc limit 3;
    /*Analytical Insight:1. Allocating more cabs to these routes can improve availability, reduce waiting times, and maximize revenue efficiency.*/
    
  # Problem3: Driver rating vs Earnings
	select d.name, avg(f.customer_rating) as avg_rating,
	sum(t.fare) as total_earnings,
	count(t.trip_id) as trips
	from Drivers d
	join Cabs c on d.driver_id = c.driver_id
	join Bookings b on c.cab_id = b.cab_id
	join TripDetails t on b.booking_id = t.booking_id
	join Feedbacks f on t.trip_id = f.trip_id
	group by d.driver_id;
    /*Analutical Insight: 1.The company should incentivize high-rated drivers through bonuses or priority trip assignments.
						  2.provide training for lower-rated drivers to improve service quality, thereby enhancing overall earnings and customer experience.*/

# 4. Operational Efficiency & Optimization    
  # Problem 1: Average waiting time
   select pickup_location,
   avg(timestampdiff(day, b.booking_date, b.trip_start_time)) avg_wait
   from Bookings b
   join TripDetails t on b.booking_id=t.booking_id
   group by pickup_location;
   /*Analytical Insight: 1. To reduce waiting time, the company should increase driver availability or optimize dispatch algorithms in those two cities.
						 2.ensuring balanced allocation and faster response times across all locations.*/
   
   # Problem 2: Trip cancellation from customer feedback
	select comments, count(*) as total_cancellations
	from Feedbacks f
	join TripDetails t on f.trip_id = t.trip_id
    join Bookings b on t.booking_id=b.booking_id
	where b.status = 'Cancelled'
	group by comments
	order by total_cancellations desc;
    /*Analytical insight:1. The cancellation rate is just 10%, indicating strong operational reliability and customer satisfaction.
	2.To maintain this low rate, the company should continue monitoring feedback for early signs of dissatisfaction and ensure consistent driver punctuality and communication to prevent future cancellations.*/
    
    # Problem3: Short trips contribution to revenue 
    select sum(case when distance_km < 80 then fare else 0 end) short_revenue,
	sum(fare) total_revenue
	from TripDetails;
    /* 1.Optimize Pricing Structure: Introduce a minimum fare or dynamic pricing for short rides to ensure each trip covers operational costs and contributes to revenue.
       2.Encourage Ride Pooling: Promote shared short‑distance rides to increase utilization and reduce idle time for drivers.
       3.Operational Efficiency: Reduce waiting time and improve route matching so drivers can complete more short trips per hour, increasing total daily earnings.*/

# 4. Comparative & Predictive Analysis
	# Problem1: Compate revenue generated from "Sedan" and "SUV"
    select c.status, sum(t.fare) as revenue
	from Cabs c
	join Bookings b on c.cab_id=b.cab_id
	join TripDetails t on b.booking_id=t.booking_id
	group by c.status;
    /*Analytical Insight: 1.Revenue Performance: If data shows that SUVs consistently generate higher average fares or total revenue per trip. 
	it indicates stronger profitability and customer preference for premium rides.
    2.Investment Decision: The company should prioritize investment in the vehicle type that yields higher revenue per kilometer and maintains better utilization rates, 
    while monitoring operational costs to ensure sustainable margins.*/

   # Problem2: Customer stop using service based on their last booking
    select c.name, max(b.booking_date) as last_booking,
    datediff(curdate(), max(b.booking_date)) as days_since_last_trip
	from Customers c
	Join Bookings b on c.customer_id=b.customer_id
	group by c.name
	having days_since_last_trip > 30
    order by days_since_last_trip desc;
    /* Analystical Insight: 1. To improve retention, the company should focus on personalized offers, loyalty rewards, and proactive communication—such as sending reminders or discounts to inactive users. 
							2. Additionally, analyzing feedback and addressing service issues can help rebuild trust and encourage repeat usage. */
    
    # Problem3: Analyze weekends booking different from weekdays
     select case when dayofweek(booking_date) in (1,7) then 'Weekend' else 'Weekday' end as booking_type,
	 count(*) as total_bookings,
     avg(b.fare) as avg_fare
	 from Bookings b
     group by booking_type
     order by booking_type;
    /* Analytical Insight: 1. If weekday bookings are significantly higher, it suggests stronger demand during weekdays — ideal for dynamic pricing.
						   2. If weekends bookings are steady or lower, maintaining standard pricing may ensure customer retention. */ 
     