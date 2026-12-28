-- Analysis Delivery and Review


-- Percent of late orders 

  select 
        count(*) as total_orders,
        sum(is_late) as late_orders,
        Round( 100.0 * sum(is_late) / count(*) , 2) as late_percent
        from clean_orders;


-- AVg delivery days

  select cast(avg(1.0 * delivery_days) as decimal (5,2) ) as avg_delivery_days
  from clean_orders;

-- Late percent by month 

  select 
         purchase_month ,
         sum(is_late) as late_orders,
         count(*) as total_orders,
         cast(100.0 * sum(is_late) / count(*) as decimal (5,2) ) as late_percent
 from clean_orders
 group by purchase_month 
 having count(*) >= 100
 order by late_percent desc;


-- early percent by month 

    select 
           purchase_month ,
           sum(early_orders) as early_orders,
           count(*) as total_orders,
           cast( 100.0 * sum(early_orders) / count(*) as decimal (5,2)) as early_percent
           from clean_orders 
           group by purchase_month
           having count(*) >= 100 
           order by early_percent desc;


--------------------------------------------------

-- Review 

-- order's review percent

   select count(*) as total_orders,
          count(r.order_id) as orders_with_reviews ,
          cast(100.0 * count(r.order_id) / count(*) as decimal (5,2) ) as review_percent
          from clean_orders o
          left join clean_reviews r 
          on o.order_id = r.order_id ;


-- percent of 5 star reviews
 
   select count(*) as total_reviews ,
          sum( case when review_score = 5 Then 1 else 0 end) as five_star_reviews ,
          cast( 100.0 * sum( case when review_score = 5 Then 1 else 0 end) / count(*) as decimal (5,2) ) as five_star_percent
          from clean_reviews;


-- percent of 1 star reviws 
    
     
   select count(*) as total_reviews ,
          sum( case when review_score = 1 Then 1 else 0 end) as one_star_reviews ,
          cast( 100.0 * sum( case when review_score = 1 Then 1 else 0 end) / count(*) as decimal (5,2) ) as one_star_percent
          from clean_reviews;


-- Review score by late or not late 

       select o.is_late,
              count(*) as total_orders,
              count(r.review_score) as orders_with_reviews,
              cast(avg( 1.0 * r.review_score) as decimal (4,2)) as avg_review_score 
         from clean_orders o
          left join clean_reviews r 
              on o.order_id = r.order_id 
          group by o.is_late;


-- export clean orders to excel 

   select * 
   from clean_orders











