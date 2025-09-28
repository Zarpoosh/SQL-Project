CREATE TABLE inventory (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    quantity INT,
    reorder_level INT,
    last_updated DATE
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2),
    category VARCHAR(100)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    product_id INT,
    quantity INT,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- جدول فرضی customers برای نام مشتری
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    name VARCHAR(100)
);


INSERT INTO customers (customer_id, name)
VALUES
(1, 'Ali Rezaei'),
(2, 'Sara Mohammadi'),
(3, 'Mehdi Karimi'),
(4, 'Niloofar Azizi'),
(5, 'Hamed Safari');


INSERT INTO products (product_id, product_name, price, category)
VALUES
(101, 'Laptop', 1500.00, 'Electronics'),
(102, 'Mouse', 25.00, 'Electronics'),
(103, 'Office Chair', 120.00, 'Furniture'),
(104, 'Desk Lamp', 45.00, 'Furniture'),
(105, 'Notebook', 5.00, 'Stationery');


INSERT INTO inventory (product_id, product_name, quantity, reorder_level, last_updated)
VALUES
(101, 'Laptop', 3, 5, '2025-06-01'),
(102, 'Mouse', 20, 10, '2025-06-02'),
(103, 'Office Chair', 2, 4, '2025-06-03'),
(104, 'Desk Lamp', 8, 6, '2025-06-01'),
(105, 'Notebook', 15, 20, '2025-06-04');



INSERT INTO orders (order_id, customer_id, order_date, product_id, quantity, total_amount)
VALUES
(201, 1, '2025-06-01', 101, 1, 1500.00),
(202, 2, '2025-06-02', 102, 2, 50.00),
(203, 3, '2025-06-02', 103, 1, 120.00),
(204, 1, '2025-06-03', 105, 5, 25.00),
(205, 4, '2025-06-04', 104, 2, 90.00),
(206, 5, '2025-06-04', 101, 1, 1500.00),
(207, 2, '2025-06-05', 105, 10, 50.00),
(208, 3, '2025-06-05', 102, 1, 25.00),
(209, 4, '2025-06-06', 103, 1, 120.00),
(210, 5, '2025-06-06', 104, 1, 45.00);



-- ---------------------------------گزارش فروش به تفکیک مشتری و محصول------------------------------------------
SELECT
    c.name AS customer_name,
    p.product_name,
    SUM(o.total_amount) AS total_sales,
    o.order_date,
    p.category
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id
GROUP BY c.name, p.product_name, o.order_date, p.category
ORDER BY c.name, o.order_date;

-- ----------------------------محصولاتی که نیاز به تجدید موجودی دارند + تاریخ آخرین به‌روزرسانی------------------
SELECT
    product_name,
    quantity,
    reorder_level,
    last_updated
FROM inventory
WHERE quantity < reorder_level;

-- ------------------------مجموع فروش، تعداد سفارش و دسته‌بندی — مرتب‌سازی نزولی بر اساس فروش--------------------------
SELECT
    p.product_name,
    p.category,
    SUM(o.total_amount) AS total_sales,
    SUM(o.quantity) AS total_quantity
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name, p.category
ORDER BY total_sales DESC;




