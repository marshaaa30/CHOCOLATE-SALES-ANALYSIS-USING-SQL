#Project Title: CHOCOLATE SALES ANALYSIS
use sql_project_marsha;																																															
show tables;
SET GLOBAL local_infile = 1;
SHOW GLOBAL VARIABLES LIKE 'local_infile';
SHOW SESSION VARIABLES LIKE 'local_infile';
create table products(product_id varchar(10) primary key ,product_name varchar(100),brand varchar(50),category Varchar(50),cocoa_percent INT,weight_g INT);
LOAD DATA LOCAL INFILE
'C:/Users/user/Downloads/archive (10)/products.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
CREATE TABLE calendar (
    date DATE PRIMARY KEY,
    year INT,
    month INT,
    day INT,
    week INT,
    day_of_week INT
);
LOAD DATA LOCAL INFILE
'C:/Users/user/Downloads/archive (10)/calendar.csv'
INTO TABLE calendar
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
create table Sales(order_id varchar(20),order_date DATE,product_id varchar(10),store_id varchar(10),customer_id varchar(20),quantity int,unit_price Decimal(10,2),discount decimal(5,2),revenue Decimal(12,2),cost Decimal(10,2),profit Decimal(12,2));
LOAD DATA LOCAL INFILE
'C:/Users/user/Downloads/archive (10)/sales.csv'
INTO TABLE sales
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;
desc sales;
desc products;
INSERT INTO products (product_id, product_name, brand, category,cocoa_percent,weight_g)
VALUES ('P0000', 'Unknown product', 'Unknown', 'Unknown', 0000, '0000'),
       ('P0201', 'Unknown product', 'Unknown', 'Unknown', '0000', '0000');
ALTER TABLE sales
  ADD CONSTRAINT fk_sales_dates     FOREIGN KEY (order_date)  REFERENCES calendar (date),
  ADD CONSTRAINT fk_sales_productss  FOREIGN KEY (product_id)  REFERENCES products (product_id),
  ADD CONSTRAINT fk_sales_stores   FOREIGN KEY (store_id)    REFERENCES stores (store_id),
  ADD CONSTRAINT fk_sales_customers FOREIGN KEY (customer_id) REFERENCES customers (customer_id);
  
select*from products;
select*from customers;
select*from stores;
select*from calendar;
select*from sales limit 1000;

  #1 WHAT IS THE TOTAL QUANTITY SOLD AND TOTAL REVENUE GENERTAED?
  Select 
       sum(quantity)as totalquantity,
       sum(revenue)as totalrevenue
       from sales;
   #Insight: The business sold 2,999,589 units (about 3 million) and generated 25,486,128.86 in total revenue (about 25.49 million)
 
  #2 WHAT IS THE AVERAGE REVENUE GENERATED PER SALE?
  select avg(revenue) as avg_revenue from sales;
  #insight:It's 25.49 per sale, about 3 units each. Bundles or "buy more, save more" offers could raise basket size.
  
  #3 WHICH PRODUCTNAME GENERATE THE HIGHEST REVENUE?
  select product_name,sum(s.revenue)as totalrevenue from sales s join products p on s.product_id=p.product_id group by p.product_name order by totalrevenue desc;
  #insights:These names lead mainly because more product IDs share them. Each individual ID earns a similar amount (about 119,000 to 132,000).
  
  #4 HOW MUCH REVENUE DOES EACH CHOCALATE GENERATE?
  select p.category,sum(s.revenue) as totalrevenue from sales s join products p on s.product_id=p.product_id group by p.category;
  #insights:Praline leads and Milk trails, which again follows the number of products (53 vs 26). Margins are about 40% in all five.
  
  #5 WHICH PRODUCT HAVE REVENUE GREATER THAN THE AVERAGE PRODUCT REVENUE?
  select p.product_name,sum(s.revenue)as total_revenue from sales s
  join products p on s.product_id=p.product_id group by p.product_id,p.product_name
  having Sum(s.revenue)>(select avg(product_revenue) from (select sum(revenue)as product_revenue from sales group by product_id)AS avg_sales);
  #insights:By name, 13 of 25 are above the average of 1,009,546. These are the five above, then White 50%, White 90%, White 80%, Truffle 90%, Praline 70%, Dark 70%, Truffle 50% and Milk 50%. By product ID, 91 of 200 are above the average of 126,193.
  
  #6 WHAT ARE THE TOP10 BEST SELLING PRODUCTS BASED ON  QUANTITY SOLD?
  select p.product_name,sum(s.quantity)as total_quantity from sales s join products p on s.product_id=p.product_id
  group by p.product_id,p.product_name order by total_quantity desc limit 100;
  
  #7 WHICH STORE GENERATE THE HIGHEST TOTAL PROFIT?
  with store_profit as(select store_id,sum(profit) as total_profit from sales group by store_id)
  select st.store_name,sp.total_profit from store_profit sp join stores st on sp.store_id =st.store_id
  order by sp.total_profit desc;
  #insights:The top five are S074 (104,810), S033 (104,520), S050 (104,000), S027 (103,835) and S022 (103,699). The lowest, S004, made 99,300, only about 5% less than the top. Store performance is very even.
  
  #8 CATEGORIZE THE STORE ON SELLING PRODUCTS QUANTITY?
  select st.store_name,
         sum(s.quantity) as t_qty,
         case when sum(s.quantity)>10000 then "high performer"
         when sum(s.quantity)>=5000 then "medium"
         else "low"
         end as store_category from sales s
         join stores st on s.store_id=st.store_id group by st.store_id,st.store_name order by t_qty desc;
         
  #9 WHICH CITY HAVE TOTAL REVENUE GREATER THAN 10000
  select st.city,sum(s.revenue)as total_revenue from sales s join stores st on s.store_id=st.store_id
  group by st.city having sum(s.revenue)>1000 order by total_revenue desc;
  #insights:Toronto (4.59M), London (4.06M), Paris (4.05M), New York (3.84M), Sydney (3.32M), Melbourne (3.06M) and Berlin (2.56M). The order follows store count (18 in Toronto, 10 in Berlin), so the ₹100,000 cutoff doesn't separate anything.
  
  #10 WHICH PRODUCT HAS THE HIGHEST REVENUE IN EACH CATEGORY?
  select p.category,
         p.product_name,
         sum(s.revenue) as t_revenue from sales s
         join products p on s.product_id=p.product_id group by p.category,p.product_name order by t_revenue desc;
         
#Recommendations:
#1.Keep best sellers in stock. Milk Chocolate 70% (Praline), Dark Chocolate 50% and Truffle Chocolate 80% earn a lot of money, so don't let them run out.      
#2.Get customers to buy more. Right now, each sale is about 3 chocolates. Try offers like "buy 4 and save" in a few stores, and check that profit goes up. 
 select avg(quantity) from sales;
 select*from sales where quantity>(select avg(quantity) from sales);
  