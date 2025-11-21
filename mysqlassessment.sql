create database mysqlassessment;

use mysqlassessment;

create table emp(empid int, empname varchar(20), deptid int, sal int );

create table dept(deptid int, deptname varchar(20));

insert into emp values(1,'john', 101, 1000);
insert into emp values(2,'Mano', 102, 2000);
insert into emp values(3,'Prakash', 101, 3000);
insert into emp values(4,'Venu', 102, 4500);
insert into emp values(5,'Abirami', 101, 5000);

insert into dept values(101,'HR');
insert into dept values(102,'Testing');
insert into dept values(103,'Development');
insert into dept values(104,'Accounts');

SELECT 
    empname
FROM
    emp
WHERE
    deptid IN (SELECT 
            deptid
        FROM
            dept
        WHERE
            deptname = 'Testing');
            
SELECT 
    COUNT(*)
FROM
    emp
WHERE
    deptid IN (SELECT 
            deptid
        FROM
            dept
        WHERE
            deptname = 'Accounts');
            
            
SELECT 
    deptname
FROM
    dept
WHERE
    deptid = (SELECT 
            deptid
        FROM
            emp
        WHERE
            empname = 'john');
            
SELECT 
    deptname
FROM
    dept
WHERE
    deptid = (SELECT 
            deptid
        FROM
            emp
        WHERE
            sal = (SELECT 
                    MAX(sal)
                FROM
                    emp));
                    
SELECT 
    deptname
FROM
    dept
WHERE
    deptid = (SELECT 
            deptid
        FROM
            emp
        WHERE
            sal = (SELECT 
                    MIN(sal)
                FROM
                    emp));
                    
SELECT 
    deptname
FROM
    dept
WHERE
    deptid = (SELECT 
            deptid
        FROM
            emp
        GROUP BY deptid
        ORDER BY COUNT(*) DESC
        LIMIT 1);
        
SELECT 
    deptname
FROM
    dept
WHERE
    deptid NOT IN (SELECT 
            deptid
        FROM
            emp);
            
SELECT 
    empname
FROM
    emp
WHERE
    deptid NOT IN (SELECT 
            deptid
        FROM
            dept
        WHERE
            deptname = 'HR');
            
SELECT 
    empname
FROM
    emp
WHERE
    sal = (SELECT 
            sal
        FROM
            emp
        ORDER BY sal DESC
        LIMIT 1 OFFSET 1);
        
SELECT 
    empname
FROM
    emp
WHERE
    sal > (SELECT 
            sal
        FROM
            emp
        WHERE
            empname = 'Mano');
            
SELECT 
    empname
FROM
    emp
WHERE
    sal = (SELECT 
            MAX(sal)
        FROM
            emp
        WHERE
            deptid = (SELECT 
                    deptid
                FROM
                    dept
                WHERE
                    deptname = 'Testing'));

SELECT 
    empid, empname, deptname
FROM
    emp e,
    dept p
WHERE
    e.deptid = p.deptid;

SELECT 
    deptid, deptname
FROM
    dept
WHERE
    deptid NOT IN (SELECT 
            deptid
        FROM
            emp);
            




create table book(bookid int, bookname varchar(20), author varchar(20), price int, publisher varchar(20));

insert into book values(1,'C','Balu',100, 'BPB');
insert into book values(2,'C++','Gowri',200, 'McGraw');
insert into book values(3,'Java', 'Mano',300,'BPB');
insert into book values(4,'Perl','James',400, 'BPB');
insert into book values(5,'Ruby','Antony',500, 'McGraw');


SELECT 
    *
FROM
    book;
    
SELECT 
    bookname
FROM
    book;
    
SELECT 
    COUNT(*)
FROM
    book;
    
SELECT 
    author
FROM
    book
WHERE
    bookname = 'C++';
    
SELECT 
    bookname
FROM
    book
WHERE
    price > 200;
    
SELECT 
    bookname
FROM
    book
WHERE
    price BETWEEN 200 AND 400;
    
SELECT 
    bookname
FROM
    book
WHERE
    author = 'Antony';

SELECT 
    bookname
FROM
    book
WHERE
    price = (SELECT 
            MAX(price)
        FROM
            book);
            
SELECT 
    bookname
FROM
    book
WHERE
    price = (SELECT 
            MIN(price)
        FROM
            book);
            
SELECT 
    publisher, COUNT(*)
FROM
    book
GROUP BY publisher;

SELECT 
    AVG(price)
FROM
    book
WHERE
    publisher = 'McGRaw';
    
SELECT 
    *
FROM
    book
LIMIT 2;

SELECT 
    *
FROM
    book
ORDER BY bookid DESC
LIMIT 2;






    


            

