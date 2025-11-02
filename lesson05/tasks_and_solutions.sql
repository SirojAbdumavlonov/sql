-- Вывести сотрудников с зарплатой выше средней по компании
select e.id, e.name from employees e
group by e.id, e.name
having avg(e.salary) > (select avg(salary) from employees);


-- Вывести продукты дороже среднего
select p.id, p.name from products p
where p.price > (select avg(price) from products)
group by p.id, p.name;

-- Вывести отделы, где есть хотя бы один сотрудник с зарплатой > 10 000
select d.id, d.name from departments d
                             inner join employees e on d.id = e.department_id
where e.salary > 10000
group by d.id, d.name;

-- Вывести продукты, которые чаще всего встречаются в заказах
select p.id, p.name, count(oi.id) AS order_count
from products p
         left join order_items oi ON p.id = oi.product_id
group by p.id, p.name
order by order_count DESC;

-- Вывести для каждого клиента количество его заказов
select c.id, c.name, count(o.id) AS order_count
from customers c
         left join orders o on c.id = o.customer_id
group by c.id, c.name;

-- Вывести топ 3 отдела по средней зарплате
select d.id, d.name, round(avg(e.salary), 2) as avg_salary
from departments d
         left join employees e on d.id = e.department_id
group by d.id, d.name
order by avg_salary desc
limit 3;

-- Вывести клиентов без заказов
select c.id, c.name
from customers c
         left join orders o on c.id = o.customer_id
where o.id is null;


-- Вывести сотрудников, зарабатывающих больше, чем любой из менеджеров.
select e.id, e.name, e.salary
from employees e
where e.manager_id is null and e.salary > (
    select max(manager.salary)
    from employees manager
             left join employees employee on
        manager.id = employee.manager_id
);

-- Вывести отделы, где все сотрудники зарабатывают выше 5000.
select d.id, d.name
from departments d
where not exists (
    select 1 from employees e
    where e.department_id = d.id
      and e.salary <= 5000
);