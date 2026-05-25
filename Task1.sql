USE Sysfore_training

CREATE TABLE tbl_Products
(
    product_id INT PRIMARY KEY IDENTITY(1,1),
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    unit_price DECIMAL(10,2),
    created_on DATETIME DEFAULT GETDATE(),
    created_by VARCHAR(50),
    updated_on DATETIME,
    updated_by VARCHAR(50),
    is_active BIT DEFAULT 1
);


INSERT INTO tbl_Products( product_name,category,unit_price,created_by)
VALUES('Laptop','Electronic',50000.00,'Anu'),
('Smart Phone','Electronic',30000.00,'Anu'),
('Speaker','Electronic',10000.00,'Anu'),
('Smart Watch','Wearables',5000.00,'Anu'),
('Shoes','Wearables',3000.00,'Anu');

SELECT * FROM tbl_Products;


CREATE TABLE tbl_Orders
(
 order_id INT PRIMARY KEY IDENTITY(1,1),
 product_id INT,
 customer_name varchar(100),
 quantity INT,
 total_amount DECIMAL(10,2),
 created_on DATETIME DEFAULT GETDATE(),
 created_by VARCHAR(50),
 updated_on DATETIME,
 updated_by VARCHAR(50),
 is_active BIT DEFAULT 1,
    FOREIGN KEY (product_id)
    REFERENCES tbl_Products(product_id)
);

INSERT INTO tbl_Orders(product_id, customer_name, quantity, total_amount, created_by)
VALUES(1, 'Rahul', 1, 50000.00, 'Anu'),
(2,'Sneha',2,60000.00,'Anu'),
(3,'Kiran',1,10000.00,'Anu'),
(4,'Aditi',1,5000.00,'Anu'),
(5,'Rohit',2,6000.00,'Anu');

SELECT * FROM tbl_Orders

SELECT * FROM tbl_Products WHERE category = 'Electronic';

SELECT * FROM tbl_Products WHERE category = 'Electronic' AND unit_price > 20000;

SELECT * FROM tbl_Products WHERE category = 'Electronic' OR category = 'Wearables';

SELECT * FROM tbl_Products WHERE product_name LIKE 'S%';

SELECT * FROM tbl_Products ORDER BY unit_price ASC;

UPDATE tbl_Products SET unit_price = 7000.00,updated_on = GETDATE(),updated_by = 'Anu' WHERE product_name = 'Smart Watch';

DELETE FROM tbl_Products WHERE product_name = 'Shoes';

UPDATE tbl_Products SET product_name = 'Sports Shoes' WHERE product_name='Shoes';

SELECT COUNT(*) FROM tbl_Products 

