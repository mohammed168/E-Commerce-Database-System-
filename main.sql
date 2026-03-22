-- =========================
-- Categories Table
-- =========================
CREATE TABLE Categories (
    category_id NUMBER PRIMARY KEY,
    category_name VARCHAR2(100) NOT NULL,
    description VARCHAR2(255)
);

-- =========================
-- Category_Order Table
-- =========================
CREATE TABLE Category_Order (
    order_id NUMBER PRIMARY KEY,
    category_id NUMBER NOT NULL,
    display_order NUMBER,
    CONSTRAINT fk_category
    FOREIGN KEY (category_id)
    REFERENCES Categories(category_id)
);

-- =========================
-- Products Table
-- =========================
CREATE TABLE Products (
    product_id NUMBER PRIMARY KEY,
    product_name VARCHAR2(100) NOT NULL,
    price NUMBER NOT NULL,
    stock NUMBER NOT NULL,
    category_id NUMBER NOT NULL,
    CONSTRAINT fk_product_category
    FOREIGN KEY (category_id)
    REFERENCES Categories(category_id)
);

-- =========================
-- Customers Table
-- =========================
CREATE TABLE Customers (
    customer_id NUMBER PRIMARY KEY,
    name VARCHAR2(100) NOT NULL,
    email VARCHAR2(100) NOT NULL,
    phone VARCHAR2(20),
    address VARCHAR2(200),
    CONSTRAINT uq_customer_email UNIQUE (email)
);

-- =========================
-- Cart Table
-- =========================
CREATE TABLE Cart (
    cart_id NUMBER PRIMARY KEY,
    customer_id NUMBER NOT NULL,
    created_date DATE NOT NULL,
    CONSTRAINT fk_cart_customer
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);

-- =========================
-- Cart_Items Table
-- =========================
CREATE TABLE Cart_Items (
    cart_item_id NUMBER PRIMARY KEY,
    cart_id NUMBER NOT NULL,
    product_id NUMBER NOT NULL,
    quantity NUMBER NOT NULL,
    CONSTRAINT fk_cartitem_cart
    FOREIGN KEY (cart_id)
    REFERENCES Cart(cart_id),
    CONSTRAINT fk_cartitem_product
    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);

-- =========================
-- Sales Table
-- =========================
CREATE TABLE Sales (
    sale_id NUMBER PRIMARY KEY,
    customer_id NUMBER NOT NULL,
    product_id NUMBER NOT NULL,
    quantity NUMBER NOT NULL,
    sale_date DATE NOT NULL,
    total_price NUMBER NOT NULL,
    CONSTRAINT fk_sales_customer
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id),
    CONSTRAINT fk_sales_product
    FOREIGN KEY (product_id)
    REFERENCES Products(product_id)
);

-- =========================
-- CHECK Constraints
-- =========================

ALTER TABLE Products
ADD CONSTRAINT chk_product_price CHECK (price >= 0);

ALTER TABLE Products
ADD CONSTRAINT chk_product_stock CHECK (stock >= 0);

ALTER TABLE Cart_Items
ADD CONSTRAINT chk_cartitem_quantity CHECK (quantity > 0);

ALTER TABLE Sales
ADD CONSTRAINT chk_sales_quantity CHECK (quantity > 0);

ALTER TABLE Sales
ADD CONSTRAINT chk_sales_total_price CHECK (total_price >= 0);

-- =========================
-- Modify data types
-- =========================

ALTER TABLE Products MODIFY (price NUMBER(10,2));
ALTER TABLE Sales MODIFY (total_price NUMBER(10,2));


-- Categories
INSERT INTO Categories VALUES (1,'Clothing','All clothes');
INSERT INTO Categories VALUES (2,'Electronics','Electronic devices');
INSERT INTO Categories VALUES (3,'Accessories','Fashion accessories');

-- Category Order
INSERT INTO Category_Order VALUES (1,1,1);
INSERT INTO Category_Order VALUES (2,2,2);
INSERT INTO Category_Order VALUES (3,3,3);

-- Products
INSERT INTO Products VALUES (1,'T-Shirt',25,60,1);
INSERT INTO Products VALUES (2,'Jeans',45,35,1);
INSERT INTO Products VALUES (3,'Smartphone',1200,12,2);
INSERT INTO Products VALUES (4,'Watch',150,20,3);

-- Customers
INSERT INTO Customers VALUES (1,'Mohammed Alnajjar','m.alnajjar@email.com','0599123456','Gaza - Al Rimal');
INSERT INTO Customers VALUES (2,'Ahmad Abu Shamala','ahmad.shamala@email.com','0599234567','Rafah');
INSERT INTO Customers VALUES (3,'Sara Almasri','sara.masri@email.com','0599345678','Khan Younis');
INSERT INTO Customers VALUES (4,'Yousef Alhaddad','yousef.haddad@email.com','0599456789','Deir al-Balah');
INSERT INTO Customers VALUES (5,'Lina Abu Odeh','lina.odeh@email.com','0599567890','Nuseirat');

-- Cart
INSERT INTO Cart VALUES (1,1,SYSDATE);
INSERT INTO Cart VALUES (2,2,SYSDATE);
INSERT INTO Cart VALUES (3,3,SYSDATE);

-- Cart Items
INSERT INTO Cart_Items VALUES (1,1,1,2);
INSERT INTO Cart_Items VALUES (2,1,2,1);
INSERT INTO Cart_Items VALUES (3,2,3,1);
INSERT INTO Cart_Items VALUES (4,3,4,2);

-- Sales
INSERT INTO Sales VALUES (1,1,1,2,SYSDATE,50);
INSERT INTO Sales VALUES (2,2,3,1,SYSDATE,1200);
INSERT INTO Sales VALUES (3,3,4,1,SYSDATE,150);
INSERT INTO Sales VALUES (4,4,2,1,SYSDATE,45);
INSERT INTO Sales VALUES (5,5,1,3,SYSDATE,75);


-- Display products with categories
SELECT
    p.product_id,
    p.product_name,
    p.price,
    p.stock,
    c.category_name
FROM Products p
JOIN Categories c
    ON p.category_id = c.category_id
ORDER BY p.product_id;

-- Displaying baskets with customers
SELECT
    c.cart_id,
    cu.customer_id,
    cu.name AS customer_name,
    cu.phone,
    c.created_date
FROM Cart c
JOIN Customers cu
    ON c.customer_id = cu.customer_id
ORDER BY c.cart_id;

-- View cart content
SELECT
    c.cart_id,
    cu.name AS customer_name,
    p.product_name,
    p.price,
    ci.quantity,
    (p.price * ci.quantity) AS item_total
FROM Cart_Items ci
JOIN Cart c
    ON ci.cart_id = c.cart_id
JOIN Customers cu
    ON c.customer_id = cu.customer_id
JOIN Products p
    ON ci.product_id = p.product_id
ORDER BY c.cart_id, p.product_name;

-- Sales presentation
SELECT
    s.sale_id,
    cu.name AS customer_name,
    p.product_name,
    s.quantity,
    s.sale_date,
    s.total_price
FROM Sales s
JOIN Customers cu
    ON s.customer_id = cu.customer_id
JOIN Products p
    ON s.product_id = p.product_id
ORDER BY s.sale_id;

-- Total sales for each product
SELECT
    p.product_id,
    p.product_name,
    SUM(s.quantity) AS total_sold
FROM Sales s
JOIN Products p
    ON s.product_id = p.product_id
GROUP BY p.product_id, p.product_name
ORDER BY total_sold DESC;

