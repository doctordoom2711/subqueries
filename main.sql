ELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);


SELECT name, department
FROM employees
WHERE department_id IN (SELECT id FROM departments WHERE location = 'New York');


SELECT avg_salary
FROM (SELECT AVG(salary) as avg_salary FROM employees);


SELECT name
FROM employees e
WHERE EXISTS (SELECT 1 FROM orders o WHERE o.employee_id = e.id);


SELECT name, salary, department_id
FROM employees e1
WHERE salary = (SELECT MAX(salary) FROM employees e2 WHERE e1.department_id = e2.department_id);


SELECT name
FROM customers
WHERE (SELECT COUNT(*) FROM orders WHERE customer_id = customers.id) > 5;


SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees)
AND department_id IN (
    SELECT department_id 
    FROM employees 
    GROUP BY department_id 
    HAVING COUNT(*) > (SELECT AVG(dept_count) FROM (SELECT COUNT(*) as dept_count FROM employees GROUP BY department_id) as temp)
);


SELECT product_name
FROM products
WHERE product_id NOT IN (SELECT DISTINCT product_id FROM order_items);


SELECT name, salary
FROM employees e1
WHERE salary > (
    SELECT AVG(salary) 
    FROM employees e2 
    WHERE e2.department_id = e1.department_id
);


SELECT department_id, AVG(salary) as avg_dept_salary
FROM employees
GROUP BY department_id
HAVING AVG(salary) > (SELECT AVG(salary) FROM employees);
