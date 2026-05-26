EXEC sp_rename 'tbl_Products', 'mst_Products';
EXEC sp_rename 'tbl_Categories', 'mst_Categories';


SELECT
    o.order_id,
    c.customer_name,
    p.product_name,
    o.quantity,
    pay.payment_method

FROM tbl_Orders o

INNER JOIN tbl_Customers c
ON o.customer_name = c.customer_name

INNER JOIN mst_Products p
ON o.product_id = p.product_id

INNER JOIN tbl_Payments pay
ON o.order_id = pay.order_id;






SELECT
    c.customer_name,
    o.order_id,
    o.total_amount

FROM tbl_Customers c

LEFT JOIN tbl_Orders o
ON c.customer_name = o.customer_name;




SELECT
    c.customer_name,
    o.order_id,
    o.total_amount

FROM tbl_Customers c

RIGHT JOIN tbl_Orders o
ON c.customer_name = o.customer_name;



SELECT
    c.customer_name,
    o.order_id,
    o.total_amount

FROM tbl_Customers c

FULL JOIN tbl_Orders o
ON c.customer_name = o.customer_name;




SELECT
    c.customer_name,
    p.product_name

FROM tbl_Customers c

CROSS JOIN mst_Products p;




SELECT
    A.customer_name AS Customer1,
    B.customer_name AS Customer2,
    A.city

FROM tbl_Customers A,
     tbl_Customers B

WHERE A.customer_name <> B.customer_name
AND A.city = B.city;



CREATE TABLE tbl_ErrorLog
(
    errorlog_id INT PRIMARY KEY IDENTITY(1,1),

    error_message NVARCHAR(MAX),

    error_procedure NVARCHAR(100),

    error_line INT,

    created_on DATETIME DEFAULT GETDATE()
);



CREATE PROCEDURE usp_GetProducts
AS
BEGIN

    SET NOCOUNT ON;

    SELECT
        product_id,
        product_name,
        unit_price

    FROM mst_Products;

END;

EXEC usp_GetProducts;




CREATE PROCEDURE usp_GetOrderDetails
AS
BEGIN

    SET NOCOUNT ON;

    SELECT
        o.order_id,
        o.customer_name,
        p.product_name,
        o.quantity,
        o.total_amount

    FROM tbl_Orders o

    INNER JOIN mst_Products p
    ON o.product_id = p.product_id;

END;
EXEC usp_GetOrderDetails;







CREATE PROCEDURE usp_InsertPayment
(
    @order_id INT,
    @payment_method NVARCHAR(50),
    @payment_status NVARCHAR(50),
    @paid_amount DECIMAL(10,2)
)
AS
BEGIN

    SET NOCOUNT ON;

    BEGIN TRY

        BEGIN TRANSACTION;

        INSERT INTO tbl_Payments
        (
            order_id,
            payment_method,
            payment_status,
            paid_amount
        )

        VALUES
        (
            @order_id,
            @payment_method,
            @payment_status,
            @paid_amount
        );

        COMMIT TRANSACTION;

    END TRY

    BEGIN CATCH

        ROLLBACK TRANSACTION;

        INSERT INTO tbl_ErrorLog
        (
            error_message,
            error_procedure,
            error_line
        )

        VALUES
        (
            ERROR_MESSAGE(),
            ERROR_PROCEDURE(),
            ERROR_LINE()
        );

    END CATCH

END;
EXEC usp_InsertPayment
     @order_id = 1,
     @payment_method = 'UPI',
     @payment_status = 'Completed',
     @paid_amount = 50000;


	 CREATE TYPE ProductType AS TABLE
(
    product_name NVARCHAR(100),

    unit_price DECIMAL(10,2)
);
CREATE PROCEDURE usp_InsertProducts
(
    @Products ProductType READONLY
)
AS
BEGIN

    SET NOCOUNT ON;

    INSERT INTO mst_Products
    (
        product_name,
        unit_price
    )

    SELECT
        product_name,
        unit_price

    FROM @Products;

END;
DECLARE @NewProducts ProductType;

INSERT INTO @NewProducts
VALUES
('Headphones', 2500),

('Tablet', 35000);

EXEC usp_InsertProducts @NewProducts;