CREATE TABLE sale(
    id INT AUTO_INCREMENT PRIMARY KEY,
    product VARCHAR(50),
    amount DECIMAL(10,2)
);

INSERT INTO sale(product, amount) VALUES
('Laptop', 55000.00),
('Mouse', 500.00),
('Keyboard', 1200.00),
('Monitor', 8500.00),
('Laptop', 60000.00),
('Mouse', 450.00),
('Webcam', 2200.00);

select * from sale;

-- sum() over()
SELECT
    id,
    product,
    amount,
    SUM(amount) OVER (ORDER BY id) AS running_total
FROM sale;

SELECT
    id,
    product,
    amount,
    SUM(amount) OVER (PARTITION BY product ORDER BY id) AS running_total_per_product
FROM sale;

WITH avg_sales AS (
    SELECT AVG(amount) AS avg_amount FROM sale
)
SELECT s.id, s.product, s.amount
FROM sale s, avg_sales a
WHERE s.amount > a.avg_amount;

CREATE TABLE E1 (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    salary DECIMAL(10,2)
);

DELIMITER //

CREATE PROCEDURE add_employee (
    IN emp_name VARCHAR(100),
    IN emp_salary DECIMAL(10,2)
)
BEGIN
    INSERT INTO E1 (name, salary)
    VALUES (emp_name, emp_salary);
END //

DELIMITER ;

CALL add_employee('Priya', 45000.00);
CALL add_employee('Arjun', 52000.00);

SELECT * FROM E1;

DELIMITER //

CREATE PROCEDURE update_salary (
    IN emp_id INT,
    IN new_salary DECIMAL(10,2)
)
BEGIN
    UPDATE E1
    SET salary = new_salary
    WHERE id = emp_id;
END //

DELIMITER ;

CALL update_salary(1, 48000.00);

SELECT * FROM E1;