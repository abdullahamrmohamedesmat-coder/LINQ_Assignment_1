INSERT into Library.Members
Values('Abdullah Amr','2006-5-21','Abdullah@gmail.com','01013443424','2026-7-3')

Insert into Library.Books
values('233-342-342',2023,'Database',1,null),
('956-343-558',2002,'C#',2,null)

insert into Library.Books
values('956-343-558',2002,'C#',2,null)

Insert into Library.Authors
values('Yahia','Egyptian','2005-3-4'),
('Hamza','Egyptian','2005-3-4'),
('aly','Egyptian','2005-3-4'),
('Ahmed','Egyptian','2005-3-4'),
('Yahia','Egyptian','2005-3-4'),
('totee','italian','2005-2-3')

Insert into Library.Book_Author
values('233-342-342',1)

insert into Library.Members(Phone,FullName)
values('012494332','Abood Amr')

insert into Library.Members(Phone,Email)
values('012445453','test@gmail.com')


Delete 
from Library.Books
Where ISBN ='123-342-232'

Alter Table Library.Book_Author
Drop FK__Book_Auth__Autho__6D0D32F4

Alter Table Library.Book_Author
Add Constraint FK_Author_Book
foreign Key (AuthorId) references Library.Authors(id)
on Delete set Null
on update set Null

Delete 
From Library.Authors
Where id=4

uPDATE Library.Authors
SET Nationality ='ITALIAN'
Where id = 3

Alter Table Library.Book_Author
Drop [FK_Author_Book]

Alter Table Library.Book_Author
Add Constraint FK_Book_Author
foreign key (AuthorId) references Library.Authors(id)
on Delete NO Action
on Update no aCTION

Select *
from Patients

select Name,Address
from Nurses

Select *
from Patients
where WardId =1

Select *
from Patients
Where DOB > '2000-1-1'

--Multiple Conditions

Select * 
from Patients
Where DOB between '2000-1-1' and '2005-1-1' 

Select *
from Nurses 
Where ServesInWardId not in(1,2)

Select *
from Nurses 
where SupervisedWardId  is not null and ServesInWardId in(1,2)

select Distinct Name
from Nurses

Select Name 
from Patients
Order By Name 

Select *
from Patients
Order by DOB desc


Select *
from Nurses 
order by ServesInWardId , SupervisedWardId desc , Name

Select Name,LEN(Name)
from Patients

Select Name,SUBSTRING(Name,1,3)
from Patients

Select Name,GETDATE()
From Patients

select Name,DATEDIFF(HOUR,DOB,GETDATE())
FROM Patients

Select Name,CAST(Id AS varchar(50))
from Patients

Select Name,CONVERT(varchar(25),DOB,101)
from Patients

Select Name ,Sum(Salary)
from Consultants

select *
from Patients

select count(WardId)
from Patients

select AVG(Salary)
from Consultants

Select Min(Salary),max(Salary)
from Consultants

select COUNT_BIG(*)
from Consultants

Select Name,coalesce(SupervisedWardId,servesinWardId,0)
from Nurses

Select  *
from Consultants
order by Salary Desc

Select TOP(50) percent *
from Consultants
order by Salary Desc

Select TOP(3) with ties*
from Consultants
order by Salary DESC

insert into dbo.StockTransactions
values(1,'2022-3-4','4','electronics','branch 1',2)

Alter Table dbo.Rooms
Alter column DailyRate Decimal(10,2)


