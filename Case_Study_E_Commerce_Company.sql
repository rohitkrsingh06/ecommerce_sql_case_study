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