--  show all databases

show databases;

-- create new datbase
create database it_shaala;

-- drop : removing the structure and data together
-- delete : removing the data and not stucture 

drop database it_shalla;

use it_shaala;

show tables;

-- data type : 
-- integer {tinyint, smallint, int, bigint}
-- exact decimal [decimal(p,s)]
-- approximate decimal [float double]
-- string [char,varchar,text]
-- boolean [boolean(1)  [true=1, false=0]
-- date/time --> date , time , datetime, timestamp,year 
-- other --> ENUM(;'a','b',json,blob)

create table students (
id int,
name varchar(20),
address text,
email varchar(30),
phone int
);

desc students;


-- insert data in the table
-- id , name, email, address, phone

insert into 
students (id, name, address, email, phone)
values(1, 'vikas', 'pune', 'vikaszarpala@gmail.com', 123);

insert into 
students (id, name, address, email, phone)
values(2, 'ankit', 'pune', 'ankit@gmail.com', 456);

insert into 
students (id, name, address, email, phone)
values(3, 'prem', 'pune', 'prem@gmail.com', null);


-- retrive the data from the table

-- get all columns and all rows from a table
select * from students ;

-- et specifcic columns and all rows from a table

select name , address from students;

-- get specific colunms and specific number of rows a table

select name , address from students limit 2;

-- limit is used to restrict the number of rows
-- offset is a starting point to fetch the rows

select * from hr.employees limit 2 offset 3;

-- update rows in table
-- good practice : always use where cluase in update
-- good practice :  update should be based id.
update students set phone = 9090 where phone is null

-- copy an existing table
-- 01. with structure and with keys/indexes and no data

-- 02. strucyure + data [no key / index]
__________________________________________________________________________________________________________________
-- different types of queries 

-- 01. DDL [Data Definition Language] :  
-- will define/modify the structure  
-- create database, drop database, create table, drop table, alter table 

-- 02. DML [Data Manipulation Language] 
-- data inside the table manipulation 
-- insert into, delete, update 

-- 03. DQL [Data Query Language] 
-- it is used to query 
-- show databases, show tables, desc, select 

-- 04. DCL [Data Control Language] 
-- control the user, roles, permissions 
-- grant, revoke 

-- 05. TCL [Transaction Control Language] 
-- these are used to manage the transaction 
-- commit [completes the transaction], rollback[cancel the transaction] 


