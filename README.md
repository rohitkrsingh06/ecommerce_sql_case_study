# 🛒 E-commerce SQL Case Study

## 📌 Project Overview
This project is an E-commerce data analysis case study using SQL. It focuses on analyzing customer behavior, sales performance, product trends, and order details using relational datasets.

---

## 📂 Datasets Used

1. *ecommerce_customers.csv*
   - Contains customer details such as customer_id, name, location, and segment.

2. *ecommerce_orders.csv*
   - Contains order-level information such as order_id, order_date, customer_id, and order status.

3. *ecommerce_products.csv*
   - Contains product information such as product_id, category, product name, and price.

4. *ecommerce_orderdetails.csv*
   - Contains order line items including order_id, product_id, quantity, and sales amount.

---

## 🔗 Data Relationship

- customers → orders (customer_id)
- orders → orderdetails (order_id)
- products → orderdetails (product_id)

This creates a relational database structure for SQL analysis.

---

## 🛠️ Files in Repository

- ecommerce_customers.csv → Customer data  
- ecommerce_orders.csv → Order data  
- ecommerce_products.csv → Product data  
- ecommerce_orderdetails.csv → Order line items  
- queries.sql → SQL queries used for analysis  
- README.md → Project documentation  

---

## 📊 Business Analysis Performed

- Total sales and revenue calculation  
- Top selling products  
- Customer purchase behavior analysis  
- Category-wise performance  
- Monthly/Yearly sales trends  
- Order level analysis  

---

## 🧠 Key Insights

- Identified top revenue generating products  
- Found most valuable customers  
- Analyzed product category performance  
- Observed sales trends over time  
- Detected high quantity vs high revenue products  

---

## 🚀 How to Use

1. Import all CSV files into your SQL database  
2. Create tables using proper data types  
3. Define relationships using primary and foreign keys  
4. Run queries from queries.sql  
5. Analyze results for business insights  

---

## 👨‍💻 Author
Rohit Kumar Singh