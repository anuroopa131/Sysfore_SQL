CREATE TABLE tbl_Customers(
customer_id INT PRIMARY KEY IDENTITY(1,1),
customer_name NVARCHAR(100),
city NVARCHAR(100),
phone_number VARCHAR(10),
created_on DATETIME DEFAULT GETDATE(),
created_by NVARCHAR(50),
updated_on DATETIME DEFAULT GETDATE(),
updated_by NVARCHAR(50),
is_active BIT DEFAULT 1
);


INSERT INTO tbl_Customers
(customer_name, city, phone_number, created_by)
VALUES
('Rahul', 'Bangalore', '9876543210', 'Anu'),
('Sneha', 'Chennai', '9876543211', 'Anu'),
('Kiran', 'Hyderabad', '9876543212', 'Anu'),
('Aditi', 'Mumbai', '9876543213', 'Anu'),
('Rohit', 'Pune', '9876543214', 'Anu');

SELECT * FROM tbl_Customers;


CREATE TABLE tbl_Categories
(
category_id INT PRIMARY KEY IDENTITY(1,1),
category_name NVARCHAR(50),
created_on DATETIME DEFAULT GETDATE(),
created_by NVARCHAR(50),
updated_on DATETIME DEFAULT GETDATE(),
updated_by NVARCHAR(50),
is_active BIT DEFAULT 1
);

INSERT INTO tbl_Categories(category_name,created_by)
VALUES('Electronic','Anu'),
('Wearables','Anu')

SELECT * FROM tbl_Categories;


CREATE TABLE tbl_Payments
(
payment_id INT PRIMARY KEY IDENTITY(1,1),
order_id INT,
payment_method NVARCHAR(50),
payment_status NVARCHAR(50),
paid_amount DECIMAL(10,2),
created_on DATETIME DEFAULT GETDATE(),
created_by NVARCHAR(50),
updated_on DATETIME,
updated_by NVARCHAR(50),
is_active BIT DEFAULT 1,
    FOREIGN KEY (order_id)
    REFERENCES tbl_Orders(order_id)
);

INSERT INTO tbl_Payments
(order_id, payment_method, payment_status, paid_amount, created_by)
VALUES
(1, 'UPI', 'Completed', 50000.00, 'Anu'),
(2, 'Credit Card', 'Completed', 60000.00, 'Anu'),
(3, 'Cash', 'Completed', 10000.00, 'Anu'),
(4, 'Debit Card', 'Pending', 5000.00, 'Anu'),
(5, 'UPI', 'Completed', 6000.00, 'Anu');

SELECT * FROM tbl_Payments;


SELECT
    tbl_Orders.order_id,
    tbl_Orders.customer_name,
    tbl_Products.product_name

FROM tbl_Orders
INNER JOIN tbl_Products
ON tbl_Orders.product_id = tbl_Products.product_id;
















SELECT
    o.order_id,
    o.customer_name,
    p.product_name,
    pay.payment_method
FROM tbl_Orders o
INNER JOIN tbl_Products p
ON o.product_id = p.product_id
INNER JOIN tbl_Payments pay
ON o.order_id = pay.order_id;


SELECT 
cust.customer_name,
cust.city,
cust.phone_number,
p.product_name,
cat.category_name,
o.quantity,
o.total_amount,
pay.payment_method,
pay.payment_status,
pay.paid_amount
FROM tbl_Customers cust

INNER JOIN tbl_Orders o
ON cust.customer_name = o.customer_name

INNER JOIN tbl_Products p
ON o.product_id = p.product_id

INNER JOIN tbl_Categories cat
ON p.category = cat.category_name

INNER JOIN tbl_Payments pay
ON o.order_id = pay.order_id;


CREATE PROCEDURE usp_GetProductsByCategory
    @category NVARCHAR(50)
AS
BEGIN
    SELECT *
    FROM tbl_Products
    WHERE category = @category;

END;

EXEC usp_GetProductsByCategory 'Electronic'