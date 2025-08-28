# [SETTING 1]

-- CREATE TABLE employee
-- (
--     emp_id     INT,
--     name       VARCHAR(255),
--     salary     INT,
--     manager_id INT,
--     PRIMARY KEY(emp_id)
-- );
-- INSERT INTO employee (emp_id, name, salary, manager_id)
-- VALUES (1, 'Joe', 70000, 3),
--     (2, 'Henry', 80000, 4),
--     (3, 'Sam', 60000, NULL),
--     (4, 'Max', 90000, NULL);


CREATE TABLE employee
(
    emp_id         INT,
    name           VARCHAR(255),
    salary         INT,
    manager_id     INT,
    PRIMARY KEY(emp_id)
);
INSERT INTO employee (emp_id, name, salary, manager_id)
VALUES (1, 'Mark', 40000, 3),
    (2, 'Alan', 20000, NULL),
    (3, 'Jack', 30000, 2);

/*
[질문]
관리자(manager_id)보다 높은 급여(salary)를 받는 직원 이름(name)을 조회하는 SQL 쿼리를 작성합니다.
*/

select e.name
from employee e inner join employee m on e.manager_id = m.emp_id
where e.salary > m.salary;