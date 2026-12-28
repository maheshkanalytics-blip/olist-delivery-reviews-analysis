-- Cheking the order is unique
  
  SELECT count(distinct(order_id))
  from olist_orders_dataset

  -- orders count by status 

SELECT order_status , count(*) as total_order
from  olist_orders_dataset
group by order_status

-- Earliest and latest Order Purchase date

select Min(order_purchase_timestamp) as early_order , Max(order_purchase_timestamp) as latest_order
from   olist_orders_dataset


-- Order per Month

select year(order_purchase_timestamp) as order_year , 
       Month(order_purchase_timestamp) as order_month,
       count(*) as total_orders
from olist_orders_dataset
group by year(order_purchase_timestamp) , Month(order_purchase_timestamp)
order by order_year, order_month

-- Blank customer delivery date by order status

Select order_status , count(*) as total_blanks
from olist_orders_dataset
where order_delivered_customer_date is null 
group by order_status

-- Blank approved date by order status

select order_status , count(*) as total_blanks
from olist_orders_dataset
where order_approved_at is null
group by order_status


-- Blank carrier date by order status 

SELECT  order_status , count(*) as total_blanks
from olist_orders_dataset
where order_delivered_carrier_date is null
group by order_status

-- delivered before purchase

 Select count(*) as impossible_orders
 from olist_orders_dataset
 where order_delivered_customer_date < order_purchase_timestamp


 -- carrier date before purchase 

 SELECT count(*)  as impossible_orders
 from olist_orders_dataset
 where order_delivered_carrier_date < order_purchase_timestamp


 -- delivered date before carrier date

 SELECT count(*) as imposssbile_orders
 from olist_orders_dataset
 where order_delivered_customer_date < order_delivered_carrier_date


 -- carrier date before approved date

 SELECT count(*) as impossible_orders
 from olist_orders_dataset
 where order_delivered_carrier_date < order_approved_at


 -- late deliveries customer date after estimated date 

 SELECT COUNT(*) AS late_deliveries
 from olist_orders_dataset
 where order_delivered_customer_date > order_estimated_delivery_date and order_status = 'delivered'
 

 ------------- CUSTOMER TABLE CHECKS 

 -- customer ids vs unique person
  
  SELECT count(distinct(customer_id))as total_ids , count(distinct(customer_unique_id))as unique_people
  from olist_customers_dataset

  -- cutomer zip prefix is fewer than 5 digits 

  select count(*) short_zip
  from olist_customers_dataset
  where customer_zip_code_prefix < 10000

  -- customer per state 
  
  select customer_state , count(*) as total_customers
  from olist_customers_dataset
  group by customer_state
  order by total_customers desc

  -- Checking customer city name
    
  select count(distinct(customer_city)) as total_city
  from olist_customers_dataset
  

  -- Checking city names with coustomer count 

   select customer_city , count(*) as total_customer
   from olist_customers_dataset
   group by customer_city 
   order by customer_city 

-- cheking spelling varints from sao paulo
   
   select customer_city , count(*) as total_customers
   from olist_customers_dataset
   where customer_city like 'sao pa%'
   group by customer_city 
   order by total_customers desc

  

  ------------- Checking the olist orer items table checks

  -- Total rows

   select count(*) 
   from olist_order_items_dataset

   -- check unique value for order id 

   select count(distinct(order_id)) as unique_id
   from olist_order_items_dataset

   -- order with no items 

select o.order_status , count(*) as total_orders
 from olist_orders_dataset as o
 left join olist_order_items_dataset as i
     on o.order_id = i.order_id
 where i.order_id is null
 group by o.order_status
 order by total_orders desc;

 -- cheking the duplicate pairs of order_id and order_item_id 

 select order_id , order_item_id , count(*) as total_values
 from olist_order_items_dataset
 group by order_id , order_item_id 
 having count(*) > 1

 -- Checking the price 

 select min(price) as min_price , max(price) as max_price  , avg(price) as avg_price
 from olist_order_items_dataset

 -- Checking freight value 

  select min(freight_value) as min_vlaue , max(freight_value) as max_value , avg(freight_value) as avg_value 
  from olist_order_items_dataset

  -- Count the zero shippping value in freight value 

  select count(*) as total_zero_value
  from olist_order_items_dataset  
  where freight_value = '0'

  -- Checking the earliest and latest shipping limit date 

  select min(shipping_limit_date) as earliest_value , max(shipping_limit_date) as latest_value
  from olist_order_items_dataset


  -- Items with no matching order 

   select count(*) as item_without_order 
   from olist_order_items_dataset as i
    left join  olist_orders_dataset as o
        on i.order_id = o.order_id
        where o.order_id is null

         
  -- Checking if every product_id in order items exists in product table

   select count(*) as item_without_product
   from  olist_order_items_dataset as i 
     left join olist_products_dataset as p
      on i.product_id = p.product_id 
      where p.product_id is null 

-- Cheking if every seller_id in order item exists in seller dataset

   select count(*) as item_without_seller
   from olist_order_items_dataset as i 
    left join olist_sellers_dataset as s 
     on s.seller_id = i.seller_id
     where s.seller_id is null 

-- Checking the max and min of order_items_id 

   select max(order_item_id) as max_item , min(order_item_id) as min_item
   from olist_order_items_dataset


-------------------------------------------------
-- Olist order payments dataset 

-- Checking the total rows

  select count(*) as total_rows 
  from olist_order_payments_dataset

-- Count distinct value of order id 

  select count(distinct(order_id)) as unique_orders
  from  olist_order_payments_dataset

-- Checking if every  order_id in order table  exits in payments dataset 

 select o.order_id , o.order_status 
 from olist_orders_dataset as o
  left join olist_order_payments_dataset as p
     on o.order_id = p.order_id 
   where p.order_id is null
   
-- Checking which order have more than one payments 

  select order_id , count(*) as total_payments
  from olist_order_payments_dataset
  group by order_id
  having count(*) > 1
  order by total_payments desc

-- Lookiing the all payments 
 
 select *
 from olist_order_payments_dataset
 where order_id = 'fa65dad1b0e818e3ccc5cb0e39231352'

-- Checking the unique payment_type

 select count(distinct(payment_type)) as unique_payments
 from olist_order_payments_dataset

-- Cheking the Unique Payment type name
 
 select distinct payment_type as unique_payment_name
 from olist_order_payments_dataset

-- Checking the not define payment type 

 select payment_type , count(*) as total_payments_type
 from olist_order_payments_dataset
 where payment_type = 'not_defined' 
 group by payment_type 

-- Checking the 3 not defined rows of payment type
  
  select *
  from olist_order_payments_dataset
  where payment_type = 'not_defined'
  

-- Checking the order status of these 3 not defined rows of payment type 

  select p.order_id , p.payment_type , p.payment_value , o.order_status
  from olist_order_payments_dataset as p
   left join olist_orders_dataset as o
      on o.order_id = p.order_id
   where p.payment_type = 'not_defined'

-- counting the min max and avg of payment installments
 
  select min(payment_installments) as min_installment , max(payment_installments) as max_installments ,
         avg(payment_installments) as avg_installment
  from olist_order_payments_dataset

-- Counting the zero installment rows by payment type 

   select payment_type , count(*) as total_payments
   from olist_order_payments_dataset
   where payment_installments = 0
   group by payment_type 


-- counting the min , max and avg of payment value 
 
 select min(payment_value) as min_value , max(payment_value) as max_value ,
        avg(payment_value) as avg_value 
 from olist_order_payments_dataset

-- counting zero value payments rows by payment type 

  select payment_type , count(*) as total_payments
  from olist_order_payments_dataset
  where  payment_value = 0
  group by payment_type 

-- looking 6 rows of voucher in payment type 
 
  select *
  from olist_order_payments_dataset
  where payment_type = 'voucher' and payment_value = 0

-- Checking order status of the 6 zeros value voucher rows

  select p.payment_type , p.payment_value , p.order_id , o.order_status
  from olist_order_payments_dataset as p
   left join olist_orders_dataset as o
      on p.order_id = o.order_id
  where p.payment_value = 0 and p.payment_type = 'voucher' 

-- Checking all payments rows for one order with zero value voucher

  select *
  from olist_order_payments_dataset
  where order_id = '45ed6e85398a87c253db47c2d9f48216'

-- counting min and max of payment_sequntial

  select min(payment_sequential) as min_value , max(payment_sequential) as max_value
  from olist_order_payments_dataset

-------------------------------------------------------------
-- Reviews dataset

-- countig the total rows
   
   select count(*) as total_rows 
   from olist_order_reviews_dataset

-- counting the unique review id 

   select count(distinct(review_id)) as total_unique_review_id
   from olist_order_reviews_dataset

-- Finding the review id that appear more than one

   select review_id , count(*) as total_id
   from olist_order_reviews_dataset
   group by review_id 
   having count(*) > 1
   order by total_id desc

-- looking at all rows at one repeated review_id 
   
   select *
   from olist_order_reviews_dataset
   where review_id = '69a1068c3128a14994e3e422e4539e04'
   

-- Checking if review_id and order_id pairs repeat 

  select review_id , order_id , count(*) as total_pairs
  from olist_order_reviews_dataset
  group by review_id , order_id
  having count(*) > 1

  -- Checking the unique order_id 
   
   select count(distinct(order_id)) as unique_order_id
   from olist_order_reviews_dataset

-- Finding order_id that repeats more than one

   select order_id , count(*) as total_id
   from olist_order_reviews_dataset
   group by order_id
   having count(*) > 1
   order by total_id desc

-- looking at all rows of repeated more than one in order_id

  select *
  from olist_order_reviews_dataset
  where order_id = '03c939fd7fd3b38f8485a0f95798f1f6'

-- Checking if every order_id in review exists in order dataset 
 
  select count(*) as reviews_without_order
  from olist_order_reviews_dataset as r 
     left join olist_orders_dataset as o
       on o.order_id = r.order_id
  where o.order_id is null

-- Counting min , max and avg

   select min(review_score) as min_score , max(review_score) as max_score , avg(review_score) as avg_score
   from olist_order_reviews_dataset

-- Counting how many review score that each review get 

   select  review_score , count(*) as total_reviews_count
   from olist_order_reviews_dataset
   group by review_score
   order by review_score 

-- counting the null review comment title 

   select count(*) as total_nulls_value
   from olist_order_reviews_dataset
   where review_comment_title is null 

-- counting the null review comment message 

   select count(*) as total_nulls_value
   from olist_order_reviews_dataset
   where review_comment_message is null

-- Cheking the earliest and latest review creation date 

  select min(review_creation_date) as Earliest_date , max(review_creation_date) as Latest_date
  from olist_order_reviews_dataset

-- Chcking the earliest and latest review answer timestamp 

   select min(review_answer_timestamp) as Earliest_timestamp , max(review_answer_timestamp) as Latest_timestamp
   from olist_order_reviews_dataset


-- Checking if creation date is out of review answer timestamp range   

   select count(*) as impossible_review_date
   from olist_order_reviews_dataset
   where review_answer_timestamp < review_creation_date

-------------------------------------------------------------------------

-- Olist Products Dataset 

-- Counting products total rows

  select count(*) as total_rows
  from  olist_products_dataset

-- Counting the unique product_id

  select count(distinct(product_id)) as total_unqiue_id
  from olist_products_dataset

-- Counting the unique product category name 

   select count(distinct(product_category_name)) as unique_category_name
   from olist_products_dataset

-- counting rows in the translation table 

   select count(*) as total_value
   from product_category_name_translation 

-- Looking for not translated categories

   select Distinct p.product_category_name 
   from olist_products_dataset as p
     left join product_category_name_translation as t
      on t.column1 = p.product_category_name
    where t.column1 is null

 -- Counting null in product category name
   
    select count(*) as total_nulls
    from olist_products_dataset
    where product_category_name is null

 -- Counting min , max and avg of product_name_length

    select min(product_name_lenght) as min_lenght , max(product_name_lenght) as max_length ,
           avg(product_name_lenght) as avg_lenght
    from olist_products_dataset

-- Cheking the blanks in product name lenght 

   select count(*) as total_nulls
   from olist_products_dataset
   where product_name_lenght is null

-- Cheking if the blank category and blank name length has the same rows

  select count(*) as total_blanks_matches
  from olist_products_dataset
  where product_category_name is null and product_name_lenght is null

-- Counting the min , max and avg of product description length 

   select min(product_description_lenght) as min_length , max(product_description_lenght) as max_length,
          avg(product_description_lenght) as avg_length
   from olist_products_dataset

-- counting the null in product_description_lenght
 
   select count(*) as total_nulls
   from olist_products_dataset
   where product_description_lenght is null

-- Counting min , max and avg for the product photos qty 

   select min(product_photos_qty) as min_qty , max(product_photos_qty) as max_qty ,
          avg(product_photos_qty) as avg_qty
   from olist_products_dataset

-- Checking the blanks in product photos qty

   select count(*) as total_nulls
   from olist_products_dataset
   where product_photos_qty is null

-- Checking if the same products are blank in all four columns

  select count(*) as total_blanks
  from olist_products_dataset
  where product_name_lenght is null and product_description_lenght is null 
        and product_photos_qty is null and product_category_name is null

-- Counting min , max and avg for product weight g 

  select min(product_weight_g) as min_weight , max(product_weight_g) as max_weight,
         avg(product_weight_g) as avg_weight
  from olist_products_dataset

-- Checking the zeros in product weight gram 

  select count(*) as total_zeros
  from olist_products_dataset
  where product_weight_g = 0

-- Checking the null in product weight gram

   select count(*) as total_nulls
   from olist_products_dataset
   where product_weight_g is null

-- Counting nulls in category name and in product wieght gram

  select count(*) as total_nulls
  from olist_products_dataset
  where product_category_name is null and product_weight_g is null

-- Checking min , max and avg of product length cm 

  select min(product_length_cm) as min_length , max(product_length_cm) as max_length,
         avg(product_length_cm) as avg_length 
  from olist_products_dataset

-- Checking the nulls in product length cm 

   select count(*) as total_nulls
   from olist_products_dataset
   where product_length_cm is null

-- Checking nulls in product weight g and in product lenght cm 

   select count(*) as total_nulls
   from olist_products_dataset
   where product_weight_g is null and product_length_cm is null

-- Counting min , max and avg in prodcuct height cm 

  select min(product_height_cm) as min_height ,max(product_height_cm) as max_heigth,
         avg(product_height_cm) as avg_height 
 from olist_products_dataset

-- Checking nulls in prodcut heigth cm 

  select count(*) as total_nulls
  from olist_products_dataset
  where product_height_cm is null

-- Checking nulls in product lenght cm and in product height cm 

  select count(*) as total_nulls
  from olist_products_dataset
  where product_height_cm is null and product_length_cm is null

-- Counting min , max and avg of product width cm 

  select min(product_width_cm) as min_width , max(product_width_cm) as max_width,
         avg(product_width_cm) as avg_width
  from olist_products_dataset

-- Checking null in product width cm 

  select count(*) as total_nulls
  from olist_products_dataset
  where product_width_cm is null

-- Checking null in product height cm and in product width cm 

   select count(*) as total_nulls
   from olist_products_dataset
   where product_width_cm is null and product_height_cm is null


------------------------------------------------------------

-- Olist Sellers Dataset

-- Counting total rows in seller dataset 

  select count(*) as total_rows
  from olist_sellers_dataset

-- Counting distinct value of seller id 

  select count(distinct(seller_id)) as unique_seller_id
  from olist_sellers_dataset

-- Checking nulls in seller id

  select count(*) as total_nulls
  from olist_sellers_dataset
  where seller_id is null

-- Counting distinct value in seller zip code prefix

   select count(distinct(seller_zip_code_prefix)) as unique_seller_code
   from olist_sellers_dataset

-- Checking the nulls in seller zip code prefix

  select count(*) as total_nulls
  from olist_sellers_dataset
  where seller_zip_code_prefix is null n

-- Checking leading zeros in seller zip code prefix

  select count(*) as total_leading_zeros
  from olist_sellers_dataset
  where seller_zip_code_prefix < 10000

-- Counting distinct seller city

  select count(distinct(seller_city)) as unique_city
  from olist_sellers_dataset

-- Listing distinct seller cities to find spelling variants

   select distinct seller_city
   from olist_sellers_dataset
   order by seller_city

-- Counting seller city who city has digits in it 

   select count(*) as total_digits
   from olist_sellers_dataset
   where seller_city like '%[0-9]%'

-- Checking spaces in seller city

   select count(*) as total_spaces
   from olist_sellers_dataset
   where seller_city <> trim(seller_city)

-- Counting distinct seller state

   select count(distinct(seller_state)) as unique_state
   from   olist_sellers_dataset

-- Listing distinct seller state to find spelling variants

   select distinct seller_state
   from olist_sellers_dataset
   order by seller_state

-- Counting nulls in seller_state

  select count(*) as total_nulls
  from olist_sellers_dataset
  where seller_state is null

-- Counting maximum seller in the state

   select seller_state , count(*) as max_seller
   from olist_sellers_dataset
   group by seller_state
   order by max_seller desc

------------------------------------------------------

-- Product Category Name Translation 

-- Counting total rows in product category name translation

  select count(*) as total_rows
  from product_category_name_translation

-- Counting distinct value in column 1

   select count(distinct(column1)) as unique_value
   from product_category_name_translation

-- Counting nulls in column 1 

   select count(*) as total_nulls
   from product_category_name_translation
   where column1 is null

-- Counting the distinct column2 

   select count(distinct(column2)) as unique_column
   from product_category_name_translation

-- Counting null in column2 

   select count(*) as total_nulls
   from product_category_name_translation
   where column2 is null

--------------------------------------------------------------

-- Olist Geolocation Dataset 

-- Counting total rows of geolocation dataset 

   select count(*) as total_rows
   from olist_geolocation_dataset

-- Counting the distinct value for geolocation zip code prefix
 
   select count(distinct(geolocation_zip_code_prefix)) as unique_code
   from olist_geolocation_dataset

-- Checking the leading zeros for gelocatioin zip code

  select count(*) as total_zeros
  from olist_geolocation_dataset
  where geolocation_zip_code_prefix < 10000

-- Checking nulls in zip code
  
   select count(*) as total_nulls
   from olist_geolocation_dataset
   where geolocation_zip_code_prefix is null

-- Counting min and max of gelocation latitude

   select min(geolocation_lat) as min_lat , max(geolocation_lat) as max_lat
   from olist_geolocation_dataset

-- Checking the latidue that is less than -34

   select count(*) as less_than
   from olist_geolocation_dataset
   where geolocation_lat < -34

-- Counting null in latitude

   select count(*) as total_nulls
   from olist_geolocation_dataset
   where geolocation_lat is null

-- Counting the min and max of geolocation longitude

   select min(geolocation_lng) as min_lng , max(geolocation_lng) as max_lng
   from olist_geolocation_dataset

--  Counting rows with the longitude outside brazil

    select count(*) as bad_longitude
    from olist_geolocation_dataset
    where geolocation_lng < -74 or geolocation_lng > -34

-- Counting nulls in geolocation longitude

   select count(*) as total_nulls
   from olist_geolocation_dataset
   where geolocation_lng is null

-- Counting distinct value for geolocation city

   select count(distinct(geolocation_city)) as unique_city
   from olist_geolocation_dataset

-- Checking the spelling variants of sao paulo in geolocation city

   select distinct geolocation_city
   from olist_geolocation_dataset
   where geolocation_city like '%paulo%'
   order by geolocation_city

-- Counting disticnt value for geolocation state 
  
   select count(distinct(geolocation_state)) as unique_state
   from olist_geolocation_dataset

-- listing distinct state 

   select distinct geolocation_state
   from olist_geolocation_dataset
   order by geolocation_state

-- Counting null in geolocation state
   
   select count(*) as total_nulls
   from olist_geolocation_dataset
   where geolocation_state is null



  






