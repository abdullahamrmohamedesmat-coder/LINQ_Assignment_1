insert into dbo.Customers
values(1,'Ahmed','0120334843','Ahmed@gmail.com','street 9','2026-5-2')

insert into dbo.Supplier
values(1,'Mohamed','Egypt','Mohmed@gmail.com','cairo','012343223'),
(2,'fares','saudi arabic','fares@gmail.com','maka','933323236'),
(3,'sarah','Egypt','sarah@gmail.com','Giza','0124435674')

insert into dbo.Categories
values(1,'electronics','devices and gadgets',1),
(2,'Fashion','clothing and accessories',2)

insert into dbo.Products(Name,UnitPrice)
values('Asus Tuf F15',40000.00)

create Table  ArchivedStock(
TranId int Primary key,
ProductId int foreign key references dbo.Products(ProductId),
QuantityChange varchar ,
TranDate Date
)


insert into dbo.ArchivedStock(TranId,ProductId,QuantityChange,TranDate)
Select TransId,ProductId,QuantityChange,TranDate
from dbo.StockTransactions
where TranDate < '2023-1-1'

Update dbo.Products
set UnitPrice *=1.1
where UnitPrice <= 100

update dbo.Orders
set Status = case 
     when TotalAmount > 5000 Then 'Premium'
     Else 'Standard'
     End

use HotelReservationManagementSystem

insert into dbo.Guests 
values(1,'Abdullah','Egyptian','A3669395','2002-4-3')

insert into dbo.Guests 
values(2,'Gamal','Egyptian','A6943295','2002-4-3'),
(3,'Ahmed','italian','BA583489','2004-3-4'),
(4,'Fares','Egyptian','FSG37236','2003-5-3')

Update dbo.Rooms
set DailyRate *= 1.15

Update dbo.Reservations 
set ReservationStatus =case 
   When CheckOutDate < Getdate() Then 'Completed'
   when CheckinDate > Getdate() Then 'Upcoming'
   Else 'Active'
   End