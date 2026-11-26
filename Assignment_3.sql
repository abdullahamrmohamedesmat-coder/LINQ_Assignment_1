create database OnlineRetailStore
use OnlineRetailStore
-- Supplier
create Table Supplier(
supplierId int primary key,
[Name] varchar(50) not null,
country varchar(50),
Email varchar(50),
Address varchar(50),
contactNumber varchar(12)
)

---customers 
create Table Customers(
customerId int primary key,
FullName  varchar(50) not null,
contactNumber varchar(12),
Email varchar(40),
shippingAddress varchar(50),
RegistrationDate Date 

)

--Payments
create Table Payments(
PaymentId int primary key,
PaymentDate Date ,
Amount Decimal,
Status varchar(50),
Method varchar(50)

)

-- Orders
create Table Orders(
OrderId int primary key,
Status varchar(50),
TotalAmount Decimal ,
OrderDate Date ,
CustomerId int references Customers(customerId)


)
-- shipments 
create Table Shipments(
ShipmentId int primary key,
ShipmentDate Date ,
status varchar(50),
DeliveryDate Date ,
carrierName varchar(50) not null,
TrackingNumber varchar(50),
OrderId int references orders(orderId)


)
-- Orders_Payments

create Table Orders_Payments(
OrderId int references Orders(orderid),
PaymentId int references Payments(PaymentId)
primary key(OrderId,PaymentId)



)

create Table OrderItems(
OrderItemId int primary key,
Quantity int ,
UnitPrice Decimal,
ProductId int references Products(ProductId)
)

create Table Reviews (
ReviewId int Primary Key,
Rating int ,
[Date] Date ,
Comment Varchar(50),
ProductID int references Products(ProductId),
CustomerId int references Customers(customerId)


)

create Table Products(
ProductId int Primary Key,
StockQuantity int ,
Name varchar(50),
AddedDate Date ,
Description varchar(50),
UnitPrice Decimal ,
CategoryId int references categories(categoryId)

) 

create Table Categories(
categoryId int Primary Key,
Name varchar(50),
Description varchar(50),


)
Alter Table Categories
Add MainCategory int Not Null

create Table StockTransactions(
TransId int Primary Key,
TranDate Date ,
QuantityChange varchar(50),
[Type] varchar(50),
Reference varchar(50),
ProductId int references Products(ProductId)

)

create Table Products_Suppliers(
supplierId int references supplier(supplierid),
ProductId int references Products(ProductId),
primary key (supplierId,ProductId)
)

create Database HotelReservationManagementSystem

use HotelReservationManagementSystem

-- Reservation
create Table Reservations(
ReservationId int Primary key ,
BookingDate Date ,
CheckinDate Date,
CheckOutDate Date ,
ReservationStatus varchar(50),
TotalPrice Decimal ,
NumberOfAdults int ,
NumberOfChildren int 
)

-- Payments
create Table Payments(
PaymentId int Primary key,
Method varchar(50),
[Date] Date,
Amount Decimal ,
ConifirmationNumber int 

)
-- Guests 
create Table Guests(
GuestId int Primary key,
FullName varchar(50) not null,
Nationality varchar(50),
PassportNumber varchar(50),
DateOfBith Date 


)

-- Guest_Contact_Details
create Table Guest_Contact_Details(
GuestId int references Guests(GuestId),
Detail varchar(50) 
)
-- Amenities 
create Table Amenities(
RoomNumber int references Rooms(RoomNumber),
Amenity int not null,
Primary key(Amenity,RoomNumber)

) 

create Table Hotels(
HotelId int primary key ,
Name varchar(50) not null,
Address varchar(50),
city varchar(50),
starRating varchar(50),
contactNumber varchar(12),


)

create Table Staff(
staffId Int primary key,
FullName varchar(50),
Position varchar(50),
Salary decimal ,
HotelId int references Hotels(HotelId)


)

Alter Table Hotels 
Add ManageId int 

Alter Table Hotels
Add constraint Fk_Hotel
foreign  Key(ManageId) references staff(staffId)

create Table Services(
ServiceId int Primary Key ,
ServiceName varchar(50),
change varchar(50),
RequestDate Date ,
staffId int references staff(staffId)


)

create Table ReservationServices(
serviceId int references services(serviceId),
ReservationId int references Reservations(ReservationId)
primary key(serviceId,ReservationId)
)

create Table Rooms(
RoomNumber int Primary Key ,
RoomType varchar(50),
Capacity varchar (50),
DailyRate varchar(50),
Availability varchar(50),
HotelId int references Hotels(HotelId) 

)

create Table Reservations_Rooms(
ReservationId int references Reservations(ReservationId),
RoomNumber int References Rooms(RoomNumber)
primary key(ReservationId,RoomNumber)
)

create Table Reservation_Guest(
ReservationId int references Reservations(ReservationId),
GuestId int references Guests
Primary Key(ReservationId,GuestId)
)

create Table Reservation_Payment(
ReservationId int references Reservations(ReservationId),
PaymentId int references Payments(PaymentId) 
Primary key(ReservationId,PaymentId)

)
