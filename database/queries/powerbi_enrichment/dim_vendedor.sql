SELECT employee_id, employee_code,
       concat_ws(' ', first_name, last_name) AS seller_name,
       status AS employee_status, hired_on, terminated_on
FROM core.employees
