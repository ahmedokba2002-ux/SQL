---#creating login & ussers---- (DCL)
 create login clerk_jimmy with password = '@clerk_jimmy12345' ;
 create login auditor_sara with password = '@auditor_sara12345' ;

 create user clerk_jimmy for login clerk_jimmy;
 create user auditor_sara for login auditor_sara ;














---# Granting Limited Inventory Rights ---

grant select on TechMart_products to  clerk_jimmy;
grant update (stock_quantity) on TechMart_products to  clerk_jimmy;


grant select on TechMart_products to auditor_sara;
grant select on TechMart_orders to auditor_sara;

revoke update (stock_quantity) on TechMart_products from  clerk_jimmy;














----##insert transaction---
begin transaction 
update TechMart_products
set stock_quantity = stock_quantity - 1
where PRODUCT_id = 3 ;

Insert into TechMart_orders 
(Order_ID, Customer_ID , Amount, status)
values 
( 5005 , 101 ,89.50 , 'Completed');

commit transaction ;












---##rollback transaction
BEGIN TRANSACTION;

DELETE FROM TechMart_orders ;

ROLLBACK TRANSACTION;













----# Using a Safety Net (SAVEPOINT)----

begin transaction 
update TechMart_products
set stock_quantity = 30 
where product_id = 1 ;

save transaction stock_updated ;

update TechMart_products
set category = 'Super Premium Laptops'
where product_id = 1 ;

rollback transaction stock_updated;

commit transaction;













-----#Task 7: The Security Isolation Question

---No. Another database administrator generally
---cannot see that clerk_jimmy has the SELECT permission yet 
---because the GRANT is still inside an active transaction
---and has not been committed. 
---The permission becomes visible to other sessions after COMMIT.






