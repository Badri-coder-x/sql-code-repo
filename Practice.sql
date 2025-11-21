# practice
drop database practice;
create database Practice;

use Practice;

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


select * from(select deptid from emp group by deptid)as t order by deptid;

select deptname from dept where deptid = (select deptid from (select deptid from  emp group by deptid) as order1 limit 1);
select deptname from dept where deptid = (Select deptid from emp group by deptid order by count(*) desc limit 1);

select empname from emp where sal = (select sal from  (select sal from emp order by sal desc limit 2) as order1 order by sal asc limit 1);

select empname from emp where sal = (select sal from emp order by sal desc limit 1 offset 1);
select sal from emp order by sal desc limit 2 offset 1;
select sal from emp order by sal desc limit 1 offset 1;
select deptname from dept where deptid = (select deptid from emp where sal = (select max(sal) from emp));

