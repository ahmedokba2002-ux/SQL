---# create database ----

create database smart_home 
on primary
(
name = samrt_home_db,
filename = 'C:\Users\Mr\Desktop\MSSQL17.SQLEXPRESS\MSSQL\DATA\samrt_home_db.mdf',
size = 50 mb,
maxsize = 500 mb,
filegrowth = 10 mb
)
log on 
(
name = samrt_home_log,
filename = 'C:\Users\Mr\Desktop\MSSQL17.SQLEXPRESS\MSSQL\DATA\samrt_home_db.ldf',
size = 50 mb,
maxsize = 500 mb,
filegrowth = 10 mb
);



---#create schema ---------------

use smart_home
go
create schema smart_home;


----#create table---
create table Smart_Home_Products 
(
item_id int primary key ,
item_name varchar(150) not null,
brand varchar (50) not null,
retail_price decimal(7,2) not null,
quantity int DEFAULT 0
);



----#add column-----

alter table Smart_Home_Products 
add  voice_controlled varchar(50) ;


-----#rename column----


EXEC sp_rename 'Smart_Home_Products.retail_price', 'unit_price', 'COLUMN';



----#inserting the data-----

insert into Smart_Home_Products  (item_id,item_name,brand,unit_price,quantity,voice_controlled)
values
( 103,'Robotic Vacuum S10','Roborock', 499.99,0,'NO')


----#update the price----

update Smart_Home_Products
set unit_price = unit_price + 15
where brand = 'Nest' ;


---#DELETE ITEMS----
DELETE FROM Smart_Home_Products
WHERE item_id = 103;


--#After executing TRUNCATE TABLE, all rows/data are removed
--but the table structure still exists----

---#DROP TABLE removes the table itself completely-----

