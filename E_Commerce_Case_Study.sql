Create database E_Commerce_Company;

/* Problem statement 1:-
You can analyze all the tables by describing their contents.
Task: Describe the Tables:
1.Customers
2.Products
3.Orders
4.OrderDetails
*/

# Solution 1:-
Desc Customers;
Desc Products;
Desc Orders;
Desc OrderDetails;

/* Problem statement 2:-
Identify the top 3 cities with the highest number of customers to determine key markets for
targeted marketing and logistic optimization.
Hint:
Use the “Customers” Table.
Return the result table limited to top 3 locations in descending order*/

# Solution 2:-
Select location,Count(*) as number_of_customers From Customers 
Group by location Order by number_of_customers Desc Limit 3;

/* Problem statement 3:-
Determine how many customers fall into each order frequency category based on the number of 
orders they have placed.
Using the Orders table, calculate the number of customers who placed 1 order, 2 orders, 3 
orders, etc.
Return a table showing:
The number of orders placed
The count of customers who placed that many orders
Sort the results by NumberOfOrders in ascending order.*/

# Solution 3:-
SELECT NumberOfOrders, COUNT(*) AS CustomerCount
FROM (SELECT customer_id, COUNT(order_id) AS NumberOfOrders FROM Orders
GROUP BY customer_id) AS CustomerOrders
GROUP BY NumberOfOrders
ORDER BY NumberOfOrders ASC;

/* Problem statement 4:-
Identify products where the average purchase quantity per order is 2 but with a high total 
revenue, suggesting premium product trends.
Hint:
Use “OrderDetails”.
Return the result table which includes average quantity and the total revenue in descending 
order.*/

# Solution 4:-
Select Product_id,Sum(quantity)/Count(quantity) as AvgQuantity,
Sum(quantity*price_per_unit) as TotalRevenue From OrderDetails 
Group by Product_id Having AvgQuantity=2 
Order By AvgQuantity Desc,TotalRevenue Desc;


/* Problem statement 5:-
For each product category, calculate the unique number of customers purchasing from it. 
This will help understand which categories have wider appeal across the customer base.
Hint:
Use the “Products”, “OrderDetails” and “Orders” table.
Return the result table which will help you count the unique number of customers in 
descending order.*/

# Solution 5:-
SELECT p.category, COUNT(DISTINCT o.customer_id) AS unique_customers
FROM Products p
JOIN OrderDetails od ON p.product_id = od.product_id
JOIN Orders o ON od.order_id = o.order_id
GROUP BY p.category
ORDER BY unique_customers DESC;

/* Problem statement 6:-
Analyze the month-on-month percentage change in total sales to identify growth trends.
Hint:
Use the “Orders” table.
Return the result table which will help you get the month (YYYY-MM), Total Sales and 
Percent Change of the total amount 
(Present month value- Previous month value/ Previous month value)*100.
The resulting change in percentage should be rounded to 2 decimal places.*/

# Solution 6:-
WITH MonthlySales AS ( 
SELECT DATE_FORMAT(order_date, '%Y-%m') AS Month, SUM(total_amount) AS TotalSales 
FROM Orders 
GROUP BY Month
) 
    
SELECT Month,TotalSales, 
ROUND(((TotalSales - LAG(TotalSales) OVER (ORDER BY Month)) /
LAG(TotalSales) OVER (ORDER BY Month)) * 100, 2) AS PercentChange 
FROM MonthlySales;

/* Problem statement 7:-
Examine how the average order value changes month-on-month. Insights can guide pricing 
and promotional strategies to enhance order value.
Hint:
Use the “Orders” Table.
Return the result table which will help you get the month (YYYY-MM), 
Average order value and Change in the average order value
(Present month value- Previous month value).
Both the resulting AvgOrderValue and ChangeInValue column should be rounded to two 
decimal places, with the final results ordered in descending order by ChangeInValue.*/

# Solution 7:-
WITH CTE AS (
SELECT DATE_FORMAT(ORDER_DATE,'%Y-%m') AS Month,
ROUND(AVG(Total_amount),2) as AvgOrderValue
FROM Orders
GROUP BY Month
)

SELECT Month, AvgOrderValue,
Round(AvgOrderValue - lag(AvgOrderValue) over(order by Month) ,2) as ChangeInValue
from CTE
order by ChangeInValue DESC;


/* Problem statement 8:-
Based on sales data, identify products with the fastest turnover rates, suggesting high 
demand and the need for frequent restocking.
Hint:
Use the “OrderDetails” table.
Return the result table limited to top 5 product according to the SalesFrequency column in 
descending order.*/

# Solution 8:-
SELECT product_id,COUNT(*) AS SalesFrequency FROM OrderDetails 
GROUP BY product_id 
ORDER BY SalesFrequency DESC LIMIT 5;

/* Problem statement 9:-
List products purchased by less than 40% of the customer base, indicating potential 
mismatches between inventory and customer interest.
Hint:
Use the “Products”, “Orders”, “OrderDetails” and “Customers” table.
Return the result table which will help you get the product names along with the count 
of unique customers who belong to the lower 40% of the customer pool.*/

# Solution 9:-
select p.product_id, p.name, count(distinct o.customer_id) as uniquecustomercount 
from products p 
join orderDetails od on p.product_id = od.product_id
join orders o on od.order_id = o.order_id
group by p.product_id, p.name having
uniquecustomercount < (select count(*) from customers) * 0.40;

/* Problem statement 10:-
Evaluate the month-on-month growth rate in the customer base to understand the effectiveness 
of marketing campaigns and market expansion efforts.
Hint:
Use the “Orders” table.
Return the result table which will help you get the count of the number of customers who 
made the first purchase on monthly basis.
The resulting table should be ascendingly ordered according to the month.*/

# Solution 10:-
with MonthlyNewCustomers as (
select DATE_FORMAT(min(order_date),'%Y-%m') as firstPurchaseMonth, 
count(Distinct customer_id) as NewCustomers
from orders
group by customer_id)

select firstPurchaseMonth, Sum(NewCustomers) as TotalNewCustomers
from MonthlyNewCustomers group by FirstPurchaseMonth
order by FirstPurchaseMonth;

/* Problem statement 11:-
Identify the months with the highest sales volume, aiding in planning for stock levels, 
marketing efforts, and staffing in anticipation of peak demand periods.
Hint:
Use the “Orders” table.
Return the result table which will help you get the month (YYYY-MM) and the Total sales made
by the company limiting to top 3 months.
The resulting table should be in descending order suggesting the highest sales month.*/

# Solution 11:-
Select Date_Format(order_date,'%Y-%m') as Month,Sum(total_amount) as TotalSales 
From Orders 
Group by Month order by TotalSales DESC Limit 3;

/* Problem statement:- 12
As per the last query's result, Which of the cities must be focused as a part of marketing 
strategies?

# Solution 12:- Delhi,Chennai,Jaipur

Problem statement 13:-
As per the Engagement Depth Analysis question, What is the trend of 
the number of customers v/s number of orders?

# Solution 13:- As the number of orders increases,the customer count decreases

Problem statement :- 14
As per the Engagement Depth Analysis question, Which customers category does the company 
experiences the most?

# Solution 14:- Occasional Shoppers

Problem statement :- 15 
Among products with an average purchase quantity of two, 
which ones exhibit the highest total revenue?

# Solution 15:- Product 1

Problem statement :- 16 
As per the last question, Which product category needs more 
focus as it is in high demand among the customers?

# Solution 16:- Electronics 

Problem statement :- 17
As per Sales Trend Analysis question, During which month did the 
sales experience the largest decline?

# Solution 17:- Feb 2024

Problem statement :- 18
As per Sales Trend Analysis question, What could be inferred about the 
sales trend from March to August?

# Solution 18:- Sales fluctuated with no clear treand

Problem statement:- 19
As per last question, Which month has the highest change in the average order value?

# Solution 19:- December 

Problem statement:- 20
As per last question, Which product_id has the highest turnover rates and needs 
to be restocked frequently?

# Solution 20:- product_id 7

Problem statement:- 21
Why might certain products have purchase rates below 40% of the total customer base?

# Solution 21:- Poor Visibility on the platform

Problem statement :- 22
After running an analysis to identify products purchased by less than 40% of the customer 
base, it was found that a few products have lower purchase rates than expected.
What could be a strategic action to improve the sales of these underperforming products?

# Solution 22:- Implement targeted marketing campaigns to raise awareness an intrest

Problem statement:- 23
As per last question, What can be inferred about the growth trend in the 
customer base from the result table?

# Solution 23:- It is downward trend which implies the marketing 
campaign are not much effective.


Problem statement:- 24
As per last question, Which months will require major restocking of product 
and increased staffs?

# Solution 24:- September,December

*/