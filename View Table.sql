create database BookReport;
use BooksReport;
create table Authors(
AuthorId int identity primary key,
AuthorName varchar(50)
);
insert into Authors values('Poulo Coelho'),('Robert Martin');
create table Book(
BookId int identity(1,1) primary key,
Title varchar(50),
AuthorId int foreign key(AuthorId)references Authors (AuthorId)
);
insert into Book Values(101,'The Alchemist',1),(102,'Bride',1),(103,'Clean Code',2),(104,'Clean Architecture',2);
select * from Authors;
Select * from Book;
create view vw_BooksAuthorDetails
as
select b.BookId,b.Title,a.AuthorName
from Book b join Authors a on b.AuthorId=a.AuthorId;
select * from vw_BooksAuthorDetails;