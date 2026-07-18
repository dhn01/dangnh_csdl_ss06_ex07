-- Create talbe department, employee
CREATE TABLE Department
(
    id   SERIAL PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE Employee
(
    id            SERIAL PRIMARY KEY,
    full_name     VARCHAR(100),
    department_id INT REFERENCES Department (id),
    salary        NUMERIC(10, 2)
);

-- Liệt kê danh sách nhân viên cùng tên phòng ban của họ (INNER JOIN)
select e.full_name, d.name
from Employee e
         join Department d on e.department_id = d.id;

-- Tính lương trung bình của từng phòng ban, hiển thị:
-- department_name
-- avg_salary
-- Gợi ý: dùng GROUP BY và bí danh cột
select d.name, avg(e.salary)
from Department d
         join Employee e on d.id = e.department_id
group by d.id, d.name;

-- Hiển thị các phòng ban có lương trung bình > 10 triệu (HAVING)
select d.name, avg(e.salary)
from Department d
         join Employee e on d.id = e.department_id
group by d.id, d.name
having avg(e.salary) > 10000000;

-- Liệt kê phòng ban không có nhân viên nào (LEFT JOIN + WHERE employee.id IS NULL)
select d.name, e.id
from Department d
         left join Employee e on d.id = e.department_id
where e.id is null;