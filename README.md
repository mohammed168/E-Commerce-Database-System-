# E-Commerce Database System

## Project Overview
This project is a relational database system designed for an E-Commerce platform. It manages products, categories, customers, carts, and sales using SQL.

## Project Description
The system simulates a real-world online store database. It allows storing and managing data related to products, customers, shopping carts, and purchase transactions.

The database is designed using relational tables with proper constraints to ensure data integrity and consistency.

## Database Structure
The project includes the following main tables:

- Categories: Stores product categories
- Category_Order: Controls category display order
- Products: Stores product details such as name, price, and stock
- Customers: Stores customer information
- Cart: Represents shopping carts for customers
- Cart_Items: Stores items inside each cart
- Sales: Stores purchase transactions

## Features
- Relational database design using primary and foreign keys
- Data integrity using constraints (CHECK, UNIQUE)
- Organized data structure for real-world applications
- Sample data inserted for testing

## Constraints Used
- Primary Keys for unique identification
- Foreign Keys to maintain relationships
- CHECK constraints for:
  - Price >= 0
  - Stock >= 0
  - Quantity > 0
- UNIQUE constraint for customer email

## Technologies Used
- SQL
- Oracle Database

## Purpose of the Project
This project was created to practice database design, SQL queries, and understanding how real-world e-commerce systems manage data.

## Author
Mohammed H. A. Alnakhal