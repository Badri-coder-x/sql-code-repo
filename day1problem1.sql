-- create database sqldemo;
use sqldemo;

show tables;

-- create table emp(empid int, empname varchar(20), sal int, city varchar(20));
-- insert into emp values(1,"Badri", 400000, "Nagercoil");
-- insert into emp values(2,"Aghilesh", 400000, "Palakkad");
-- insert into emp values(3,"Sudarson", 400000, "Coimbatore");
-- insert into emp values(4,"Nanda", 400000, "Coimbatore");
-- select * from emp;

-- select city from emp;

-- select empname,city from  emp;
-- select * from emp where sal> 400000;
-- select empname,sal from emp where city="Coimbatore" ;

-- update emp set sal = sal+100000 where city = "Coimbatore";

-- select * from emp;

create table book(bookid int, bookname varchar(20), author varchar(20), price int);
insert into book values(1,"c","balaguruswamy",150);
insert into book values(2,"c++","balaguruswamy",175);
insert into book  values(3,"java","balaguruswamy",300);
insert into book values(4,"oracle","rish",850);
insert into book values(5,"mysql","manohar",400); 

select count(author) from book group by author having ;

select count(bookid) from book where author = 'balaguruswamy';



-- select * from books;
-- select author from books where bookname="mysql";
-- select price from books where bookname="oracle";
-- select bookname from books where author="balaguruswamy";
-- select author from books where bookname="mysql";
-- select count(bookname) from books;
-- select bookid from books where bookname = "java";
-- select bookname from books where price>200;
-- select count(bookname) from books where author = "balaguruswamy";

-- SHOW databases;
-- select sum(price) as sum from books;
-- select avg(price) as price from books;
-- select count(price) as count from books;
-- select min(price) as min from books;
-- select max(price) as max from books;

-- rename table emp to newemp;
-- select * from newemp;
-- alter table newemp add deptname varchar(10);
-- select * from newemp ;
-- alter table newemp drop deptname;
-- select * from newemp;
-- show tables;


-- desc newemp; 
-- show databases;
-- drop table newemp;

-- create database badrinath;
-- use badrinath;
-- create table students(rollno int, studentname varchar(20), age int);
-- desc students;

-- alter table students add dept varchar(20) ;
-- desc students;
-- alter table students rename column rollno to id;
-- insert into students values(1,'user1', 22, 'testing');
-- insert into students values(2,'user2', 23, 'dev');
-- insert into students values(3,'user3', 21, 'hr');
-- alter table students add mobilenumber varchar(15);
-- update students set mobilenumber = '9879327421' where id = 1; 
-- update students set mobilenumber = '9874323421' where id = 2; 
-- update students set mobilenumber = '7679327341' where id = 3; 
-- alter table students drop column age;
-- update students set dept = 'development' where dept = 'dev'; 
-- update students set dept = 'human resources' where dept = 'hr'; 

-- create table emp(empid int primary key, empname varchar(20), sal int);
-- insert into emp values(1,'user1', 1000);
-- insert into emp values(1,'user1', 1000); #error will be shown

-- drop table emp;

-- create table emp(empid int, empname varchar(20), age int check(age>0));
-- insert into emp values(1,'user1', 23);
-- insert into emp values(1,'user1', -34); #this will throw error

-- insert into emp values(2,'user2', 34);

-- drop table emp;

-- create table emp(empid int, empname varchar(20), country varchar(20) default 'India');
-- insert into  emp(empid, empname) values(1,'user1');
-- insert into  emp(empid, empname) values(2,'user2');
-- insert into  emp(empid, empname) values(1,'user3');
-- insert into  emp values(1,'user1','usa');
-- select * from emp;
-- drop table emp;

-- create table emp(empid int, empname varchar(20), mobile varchar(10) unique);
-- insert into emp values(1,'user1','9445784451');
-- insert into emp values(2,'user2','9445584451');
-- insert into emp values(3,'user3','9445784451'); #show error
-- drop table emp;

-- create table emp(empid int, empname varchar(20), bloodgroup varchar(20) not null);
-- insert into emp values(1,'user1', 'a+ve');
-- insert into emp(empid, empname) values(2, 'user2'); #throw error

-- drop table emp;
-- create table dept(deptid int primary key, deptname varchar(20));
-- create table emp(empid int, empname varchar(20), deptid int, foreign key (deptid) references dept(deptid));

-- insert into dept values(1,'hr');
-- insert into emp values(100,'user1', 2); #throw error

-- drop table emp;

-- create table emp(empid int,empname varchar(20), sal int, deptname varchar(20) );
-- insert into emp values(1,'user1', 1000, 'hr');
-- insert  into emp values(2,'user2', 2000, 'testing');
-- insert  into emp values(3,'user3', 3000, 'testing');
-- insert  into emp values(4,'user4', 4000, 'testing');
-- insert  into emp values(1,'user5', 5000, 'development');

-- select deptname , max(sal) from emp group by deptname;

-- select deptname, max(sal) from emp group by deptname having max(sal>4000);

-- select empid, empname, deptname from emp where deptname in ('testing', 'development');
-- select empid, empname, deptname from emp where deptname not in ('testing', 'development');
-- select empid as "employee id", empname as "employee name" from emp;
-- select * from emp where deptname = 'testing' and sal>3000;
-- select * from emp where deptname = 'testing' or deptname = 'hr';
-- select * from emp where deptname = 'testing' or deptname = 'hr';
-- select * from emp where sal between 2500 and 4500;
-- insert into emp values(8,'user8',3000, null);
-- select * from emp where deptname=null;

-- show tables;
-- drop table books;
-- create table books(bookid int, bookname varchar(20),category varchar(20), author varchar(20), price int);
-- insert into books values(1,'book1', 'fiction', 'raju', 200);
-- insert into books values(2,'book2', 'non-fiction', 'guru', 400);
-- insert into books values(3,'book3', 'non-fiction', 'swamy', 500);
-- insert into books values(4,'book4', 'fiction', 'mahi', 150);
-- insert into books values(5,'book5', 'non-fiction', 'pratap',300);

-- select * from books;

-- select count(bookname) from books group by category;

-- select count(bookname) as 'no of books' from books;

-- select * from books where price between 300 and 500;

-- select bookname from books where author='mahi';

-- select price from books where author='guru';

-- select bookname from books where author='swamy' or author = 'raju';

-- select bookname from books where author!='pratap';

-- select min(price) from books group by category;

-- select bookname from books where category = 'fiction' and price>200;

-- select bookname, author from books where author like '%u';

-- show tables;
-- drop table emp;

-- create table dept(deptid int primary key, deptname varchar(20));
-- create table emp(empid int, empname varchar(20), sal int, deptid int, foreign key (deptid) references dept(deptid));
-- insert into dept values(1,'hr');
-- insert into dept values(2,'testing');
-- insert into dept values(3,'development');
-- insert into dept values(4,'accounts');
-- insert into dept values(5,'admin');

-- insert into emp values(101,'john', 10000,1);
-- insert into emp values(102,'prakash', 25000,2);
-- insert into emp values(103,'gowri', 12000,2);
-- insert into emp values(104,'krishnan', 15000,1);
-- insert into emp values(105,'kumar', 28000,3);

-- select deptname from dept where deptid=(select deptid from emp where empname = "prakash");

-- select count(empname) from emp where deptid=(select deptid from dept where deptname = 'hr');

-- select empname from emp where deptid = (select deptid from dept where deptname = 'testing') and (select max(sal) from emp where deptid =  (select deptid from dept where deptname = 'testing'));

-- select deptname from dept where deptid not in (select deptid from emp);

-- select empname from emp d where sal < (select avg(sal) from emp e where d.deptid = e.deptid);

-- select empname from emp d where sal = (select max(sal) from emp e where d.deptid = e.deptid);


-- select deptname from dept where deptid in (select deptid from emp where empname in ('kumar', 'krishnan'));

-- select empname from emp where sal > 12000 and deptid = (select deptid from dept where deptname = 'hr');

-- show tables;




-- drop table Courseenrolled;
-- drop table Courses;
-- drop table Students;

-- create table Students(rollno int, studentname varchar(20));

-- create table Courses(courseno varchar(20), coursename varchar(20), fee int);

-- create table Courseenrolled(rollno int, courseno varchar(20));

-- insert into Students values(1,'john');
-- insert into Students values(2,'prakash');
-- insert into Students values(3,'mano');
-- insert into Students values(4,'raghav');
-- insert into Students values(5,'kumar');

-- insert into Courses values('c001','dos',1500);
-- insert into Courses values('c002','mswindows',2000);
-- insert into Courses values('c003','c++',3000);
-- insert into Courses values('c004','c',2000);
-- insert into Courses values('c005','java',3000);
-- insert into Courses values('c006','oracle',4000);

-- insert into Courseenrolled values(1,'c001');
-- insert into Courseenrolled values(1,'c004');
-- insert into Courseenrolled values(2,'c003');
-- insert into Courseenrolled values(2,'c006');

-- select coursename from Courses where courseno in (select courseno from Courseenrolled where rollno in (select rollno from Students where studentname = "john") ) ;

-- select coursename from Courses where fee>3500;

-- select coursename from Courses where courseno not in (select courseno from Courseenrolled);

-- select fee from Courses where courseno = 'c004';

-- select count(coursename) from Courses where courseno = (select courseno from Courseenrolled where rollno = (select rollno from Students where studentname = "prakash") );

-- select coursename from Courses where courseno in (select courseno from Courseenrolled);

-- select studentname from Students where rollno in (select rollno from Courseenrolled group by rollno having count(rollno)>1);

-- select studentname from Students where rollno in (select rollno from Courseenrolled where courseno in (select courseno from Courses where coursename = "oracle"));

-- show tables;
-- create table members(memberid int, membername varchar(20), category varchar(20));
-- create table transactions(orderid int, memberid int);

-- insert into members values(1,'user1','admin');
-- insert into members values(2,'user2','guest');
-- insert into members values(3,'user3','admin');
-- insert into members values(4,'user4','admin');

-- insert into transactions values(101,1);
-- insert into transactions values(102,1);
-- insert into transactions values(103,2);
-- insert into transactions values(104,3);
-- insert into transactions values(105,1);


-- select * from transactions;

-- select membername from members where memberid in (select memberid from transactions) and category='guest';

-- select membername from members where memberid = (select memberid from transactions where orderid = 104);

-- select count(memberid) from members where category = 'admin' and memberid not in (select memberid from transactions);

-- select count(orderid) from transactions where memberid in (select memberid from members where membername = "user1");

-- show tables;
-- use badrinath;

-- drop table tra;

-- create table books(bookid int, bookname varchar(20), price int);
-- create table tra(t_id int,bookid int);
-- insert into books values(1,'c', 100);
-- insert into books values(2,'c++', 200);
-- insert into books values(3,'java', 300);

-- insert into tra values(101,1);
-- insert into tra values(102,2);
-- insert into tra values(103,1);

-- select books.bookid, books.bookname from books inner join tra on books.bookid = tra.bookid;

-- select books.price from books right join tra on books.bookid = tra.bookid;

-- select books.price from books right join tra on books.bookid = tra.bookid;

-- select books.bookname from books cross join tra on books.bookid = tra.bookid;

-- show tables;
-- drop table dept;

-- create table emp(empid int , empname varchar(20), managerid int);
-- insert into emp values(1,'user1',4);
-- insert into emp values(2,'user2',3);
-- insert into emp values(3, 'user3', 2);
-- insert into emp values(4, 'user4', 1);

-- select e1.empname, e2.empname as Manager from emp e1, emp e2 where e1.managerid = e2.empid;

-- drop table emp;
-- create table emp(empid int, empname varchar(20), sal int, deptid int);
-- create table dept(deptid int, deptname varchar(20));

-- insert into emp values(1,'user1', 1000, 101);
-- insert into emp values(2,'user2', 2000, 101);
-- insert into emp values(3,'user3', 3000, 102);
-- insert into emp values(4,'user4', 4000, 102);

-- insert into dept values(101,'hr');
-- insert into dept values(102,'testing');
-- insert into dept values(103,'dev');

-- select empname from emp where sal> all(select avg(sal) from emp group by deptid);

-- select deptid, avg(sal) from emp group by deptid;

-- select empid, empname, deptid from emp where deptid = any(select deptid from dept where deptname = 'testing' or deptname = 'hr');

-- select empname from emp e1 where sal> (select avg(sal) from emp e2 where e1.deptid =  e2.deptid);

-- create table testindex(id int primary key, fname varchar(20));

-- insert into testindex values(1,'user1');
-- insert into testindex values(3,'user3');
-- insert into testindex values(2,'user2');
-- select * from testindex;
-- show index from testindex;

-- create index myindex on testindex(fname);

-- delimiter //
-- create procedure p1 ()
-- begin
-- 	select 'hi user';
-- end//
-- delimiter ;

-- call p1;

-- delimiter //
-- create procedure p2(a int, b int)
-- begin
-- 	select 'sum is ' +(a+b);
-- end //
-- delimiter ;
-- call p2(5,5);

-- delimiter //
-- create procedure p3(a int, b int, out c int)
-- begin
-- 	set c = a+b;
-- end //
-- delimiter ;
-- call p3(5,5,@output);
-- select @output

-- delimiter //
-- create procedure p4(in id int)
-- begin
-- 	select count(*) from emp where empid = id;
-- end //
-- delimiter ;

-- call p4(1);

-- delimiter //
-- create trigger t1 after insert on emp for each row
-- begin
-- 	select * from emp ;
-- end //
-- delimiter ;

-- select * from emp;

-- delimiter //
-- create trigger t1 after insert on emp for each row
-- begin
-- 	set @count  = 'record added';
-- end //
-- delimiter ;

-- insert into emp values(6,'user6',1000,102);
-- select @count;
-- drop trigger t1;

-- delimiter //
-- create trigger t2 after delete on emp for each row
-- begin
-- 	set @valuedel  = 'record deleted';
-- end //
-- delimiter ;

-- delete from emp where empid = 6;
-- select @valuedel;

-- drop procedure entSt;
-- delimiter //
-- create procedure entSt(in str varchar(20))
-- begin
-- 	select empname,empid from emp where empname = str;
-- end//
-- delimiter ;

-- call entSt('user1');

-- delimiter //
-- create trigger tr1 after insert on emp for each row
-- begin
-- 	set @count= (select count(empname) from emp);
-- end //
-- delimiter ;

-- delimiter //
-- create trigger tr2 after update on emp for each row
-- begin
-- 	set @count= (select count(empname) from emp);
-- end //
-- delimiter ;

-- delimiter //
-- create trigger tr3 after delete on emp for each row
-- begin
-- 	set @count= (select count(empname) from emp);
-- end //
-- delimiter ;

-- insert into emp values(6,'user6',1000,102);
-- select @count;

-- update emp set empname= 'user666' where empid = 6;
-- select @count;

-- delete from emp where empid =6;
-- select @count;

-- create view v2 as select deptid, avg(sal) from emp group by deptid;
-- select * from v2;

-- drop table books;

-- create table book(bookid int, bookname varchar(20), author varchar(20), price int, publisher varchar(20));

-- insert into book values(1,'C','Balu',100, 'BPB');
-- insert into book values(2,'C++','Gowri',200, 'McGRaw');
-- insert into book values(3,'Java', 'Mano',300,'BPB');
-- insert into book values(4,'Perl','James',400, 'BPB');
-- insert into book values(5,'Ruby','Antony',500, 'McGRaw');

-- select * from book;

-- select bookname from book;

-- select count(*) as 'no of books' from book;

-- select author from book where bookname= 'C++';

-- select bookname from book where price>200;

-- select bookname from book where price between 200 and 400;

-- select bookname from book where author = 'Antony';

-- select bookname from book where price = (select max(price) from book);

-- select bookname from book where price = (select min(price) from book);

-- select publisher,count(*) from book group by publisher;

-- select avg(price) from book where publisher = 'McGRaw';

-- select * from (select * from book order by bookid desc limit 2) as order1 order by bookid asc ;

-- select * from book order by bookid asc limit 2;

-- show tables;
-- drop table dept;

-- create table emp(empid int, empname varchar(20), deptid int, sal int );

-- create table dept(deptid int, deptname varchar(20));

-- insert into emp values(1,'john', 101, 1000);
-- insert into emp values(2,'Mano', 102, 2000);
-- insert into emp values(3,'Prakash', 101, 3000);
-- insert into emp values(4,'Venu', 102, 4500);
-- insert into emp values(5,'Abirami', 101, 5000);

-- insert into dept values(101,'HR');
-- insert into dept values(102,'Testing');
-- insert into dept values(103,'Development');
-- insert into dept values(104,'Accounts');

-- select empname from emp where deptid in (select deptid from dept where deptname = 'Testing');

-- select count(empname) from emp where deptid in (select deptid from dept where deptname = 'Accounts');

-- select deptname from dept where deptid = (select deptid from emp where empname = 'john');

-- select deptname from dept where deptid = (select deptid from emp where sal = (select max(sal) from emp));

-- select deptname from dept where deptid = (select deptid from emp where sal = (select min(sal) from emp));

-- select deptname from dept where deptid not in (select deptid from emp  );

-- select empname from emp where deptid not in (select deptid from dept where deptname = 'HR');

-- select empname from emp where sal = (select sal from  (select sal from emp order by sal desc limit 2) as order1 order by sal limit 1);

-- select empname from emp where sal > (select sal from emp where empname = 'Mano');

-- select empname from emp where sal = (select max(sal) from emp where deptid = (select deptid from dept where deptname = 'Testing'));

-- select empid, empname, deptname from emp e, dept p where e.deptid = p.deptid;

-- select deptid, deptname from dept where deptid not in (select deptid from emp  );

create database mysqlproject;

use mysqlproject;

CREATE TABLE Products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10 , 2 )
);
CREATE TABLE Sales (
    sale_id INT PRIMARY KEY,
    product_id INT,
    quantity_sold INT,
    sale_date DATE,
    total_price DECIMAL(10 , 2 ),
    FOREIGN KEY (product_id)
        REFERENCES Products (product_id)
);

insert into Products values(101,'Laptop', 'Electronics', 500.00);
insert into Products values(102,'Smartphone', 'Electronics', 300.00);
insert into Products values(103,'Headphones', 'Electronics', 30.00);
insert into Products values(104,'Keyboard', 'Electronics', 20.00);
insert into Products values(105,'Mouse', 'Electronics', 15.00);

insert into Sales values(1,101,5, '2024-01-01', 2500.00);
insert into Sales values(2,102,3, '2024-01-02', 900.00);
insert into Sales values(3,103,2, '2024-01-02', 60.00);
insert into Sales values(4,104,4, '2024-01-03', 80.00);
insert into Sales values(5,105,6, '2024-01-03', 90.00);

select * from Products;
select * from Sales;

-- retrieve product name and the total sales revenue for each product

SELECT 
    Products.product_name, Sales.total_price
FROM
    Products
        LEFT JOIN
    Sales ON Products.product_id = Sales.product_id;

-- retrieve product name and the total sales revenue for each product
SELECT 
    Products.product_name, Sales.total_price
FROM
    Products
        LEFT JOIN
    Sales ON Products.product_id = Sales.product_id;

-- rank product based on total sales revenue

SELECT 
    Products.product_name, Sales.total_price
FROM
    (Products
    LEFT JOIN Sales ON Products.product_id = Sales.product_id)
ORDER BY Sales.total_price DESC;

-- calculate the running total revenue for each product category

SELECT 
    category,
    (SELECT 
            SUM(total_price)
        FROM
            Sales AS Total) AS total
FROM
    Products
GROUP BY category;






