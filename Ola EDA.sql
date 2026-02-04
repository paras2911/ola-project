# Retrive all success rides  from ola table .

select * from ola 
where Booking_Status = 'Success' ;

# Find the average ride distance for each vechicle.

select avg(Ride_Distance)  Average_Distance , Vehicle_Type Vehicle
from ola 
group by Vehicle_Type;

#Total number of cancelled Rides .

Select count(Booking_Status) as Cancelled_Rides from ola 
where  Not Booking_Status = 'Success';

#List of top 5 customers who booked rides most .

select Customer_ID , count(Customer_ID) as Total from ola 
where  Booking_Status = 'Success'
group by Customer_ID
order by Total desc
limit 5;

#Get the number of rides cancelled by the driver due to personal or car issue

Select  count(Canceled_Rides_by_Driver) as Total
from ola
where Canceled_Rides_by_Driver = 'Personal & Car related issue';

# Find the maximum and minimun  driver ratings from prime sedan bookings .

Select max(Driver_Ratings)  , min(Driver_Ratings) from ola 
where Vehicle_Type = 'Prime Sedan' and not Driver_Ratings = 'NA';

# retrive all rides where paymen is done by upi.

Select count(Payment_Method) from ola 
where Payment_Method = 'UPI';

#Find the average customer ratings as per vehicle type

select round(avg(Customer_Rating) , 2) as Average  , Vehicle_Type from ola 
group by Vehicle_Type;

# Calculate the total booking value of rides completed successfully:

select sum(Booking_Value) as Total_Amount  from ola
where Incomplete_Rides = 'No';

# List all incomplete rides along with the reason:

Select  Customer_ID ,Incomplete_Rides ,  Incomplete_Rides_Reason from ola 
where Incomplete_Rides = 'Yes' and not Incomplete_Rides_Reason = 'NA';



