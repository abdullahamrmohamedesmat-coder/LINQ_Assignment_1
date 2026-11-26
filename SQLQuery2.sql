use CityLibraryDBG03
--


Alter Table Fine
Add Constraint FK_BorrowTrans
Foreign key(BorrowTranId) references BorrowTransaction(TransactionId)

Alter Table Fine 
Add Constraint UQ_BorrowTrans
unique(BorrowTranId)

Alter Table Book_Copy
Add constraint DF_CurrentStatus
default('Avaliable') for currentSatuts

Alter Table Book_Copy
Add constraint ck_currentstatus
check(currentSatuts in ('Available','Damaged','reseved','Borrow') )

Alter Table Fine
Drop Constraint UQ_BorrowTrans 

Alter Table Fine
Add Test int 

Alter Table Fine 
Drop column Test


create Table Test(
id int primary key
)

Drop Table Test

create Database Test 

Drop Database Test

create Schema Library
create schema Management

create Table Library.Test(
id int primary key

)

Alter Schema Library transfer Authors;
Alter Schema Library transfer Book_Copy;
Alter Schema Library transfer Book_Author;
Alter Schema Library transfer Books;
Alter Schema Library transfer BorrowTransaction;
Alter Schema Library transfer Fine;
Alter Schema Library transfer members;
Alter Schema management transfer librarian;
Alter Schema management transfer branch;

Alter Schema dbo transfer Library.Test 
Alter Schema Library transfer Supplier;
Alter Schema Library transfer Test;











































