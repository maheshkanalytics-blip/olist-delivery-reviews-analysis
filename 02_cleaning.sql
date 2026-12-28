-- Cleaning step 1 Delivered Order Table

-- Cleaning  delivered orders 
  
   select *
   Into clean_orders 
   from olist_orders_dataset
   where order_status = 'delivered' and  order_delivered_customer_date is not null  

-- Adding delivered days column 
 
  Alter Table clean_orders add delivery_days int;
  go
  update clean_orders
  set delivery_days = datediff(day, order_purchase_timestamp, order_delivered_customer_date)

-- Checking delivery days 

  select Top 10 order_id , delivery_days
  from clean_orders

-- Checking min and max delivery days

  select Min(delivery_days) as min_days , Max(delivery_days) as max_days
  from clean_orders

-- Checking order above 60 days

   select count(*) as total_orders
   from clean_orders
   where delivery_days > 60

-- Adding late Flag 


Alter Table clean_orders add is_late int;
go 
update clean_orders
set is_late = Case
  when  order_delivered_customer_date > order_estimated_delivery_date Then 1 
  Else 0
  End;


-- Counting late orders 

  select Count(*) as total_late_orders
  from clean_orders
  where is_late = 1

-- Checking early flag

   Alter Table clean_orders add early_orders int;
   go
   update clean_orders
   set early_orders = Case
       when order_delivered_customer_date < order_estimated_delivery_date Then 1
       Else 0
       End;

 -- Counting early orders

    select count(*) as total_early_orders
    from clean_orders
    where early_orders = 1;

-- Adding Purchase month column 

  Alter Table clean_orders add purchase_month varchar(7);
  go 
  update clean_orders
  set purchase_month = format( order_purchase_timestamp , 'yyyy-MM') ;

-- Checking purchase_month 
  select Top 10  purchase_month 
  from clean_orders


------------------------------------------------------------

-- Reviews Table Cleaning 

-- Cleaning reviews

 select review_id , order_id , review_score , review_creation_date , review_answer_timestamp
 into clean_reviews
 from (
           select * , 
                  Rank () over(
                  partition by order_id 
                  order by review_creation_date desc , review_answer_timestamp desc
                  ) as rn            
                  from olist_order_reviews_dataset
                  ) as t
                  where rn = 1; 
   
-- Checking one review per order

   select count(*) as total_rows , count(distinct order_id) as unique_orders
   from clean_reviews;

   

  

















































