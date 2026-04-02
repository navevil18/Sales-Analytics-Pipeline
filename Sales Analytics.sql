use salesdb;
show tables;
 select * from sales_data;

 -- select count(*) from sales_data;
 
 SELECT 
    Order_Date, 
    SUM(Cost) AS daily_revenue,
    SUM(SUM(Cost)) OVER (ORDER BY Order_Date) AS running_total
FROM sales_data
GROUP BY Order_Date
ORDER BY Order_Date;

