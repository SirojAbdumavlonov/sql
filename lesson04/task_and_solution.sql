
-- Вывести employee.id, employee.name, department.name — сотрудники без отдела должны показать No Department.
select e.id, e.name,
       case when e.department_id is null then 'No Department'
            else d.name
           end as department_name
from employees e
         left join departments d on e.department_id = d.id;

-- Сотрудники, у которых есть менеджер (показать имя сотрудника и имя менеджера).
select employee.name, manager.name from employees manager
                                            inner join employees employee on manager.id = employee.manager_id;

-- Отделы без сотрудников.
select * from departments d
where not exists (
    select 1
    from employees e
    where e.department_id = d.id);

-- Все заказы с именем сотрудника и именем клиента — если employee или customer отсутствует, показывать No Employee / No Customer.
select case when e.name is null then 'No Employee'
            else e.name
           end as employee_name,
       case when c.name is null then 'No Customer'
            else c.name
           end as client_name
from orders o
         left join employees e on o.employee_id = e.id
         left join customers c on o.customer_id = c.id;

-- Список заказов с товарами: для каждого заказа вывести order_id, product_name, quantity. Показать также заказы без позиций.
select o.id as order_id,
       p.name as product_name,
       oi.quantity
from orders o
         left join order_items oi on o.id = oi.order_id
         left join products p on oi.product_id = p.id;


-- Для каждого отдела — все заказы (через сотрудников этого отдела); включать отделы с нулём заказов.
select o.*, d.id from departments d
                          left join employees e on e.department_id = d.id
                          left join orders o on o.employee_id = e.id;

-- Найти пары клиентов и продуктов, которые этот клиент никогда не покупал (т.е. построить Cartesian клиент×продукт и исключить реальные покупки).
select * from customers c
                  cross join products p
                  left join orders o on o.customer_id = c.id
                  left join order_items oi on oi.order_id = o.id
    and oi.product_id = p.id
where oi.product_id is null;

-- Показать, какие продукты никогда не продавались.
select * from products p
where not exists(
    select 1
    from order_items oi
    where oi.product_id = p.id
);

-- Для каждого менеджера — показать суммарную сумму заказов, оформленных его подчинёнными.
select sum(o.amount), employee.name from employees manager
                                             inner join employees employee on manager.id = employee.manager_id
                                             inner join orders o on o.employee_id = employee.id
group by employee.name;

-- Общее количество заказов и суммарная выручка (amount).
select count(id), sum(amount) from orders;

-- Средняя и максимальная зарплата по отделам.
select d.id, AVG(e.salary) as average_salary, MAX(e.salary) as maximum_salary from departments d
                                                                                       inner join employees e on e.department_id = d.id
group by d.id;

-- Для каждого заказа — общее количество товаров (sum quantity) и уникальных позиций (count distinct product_id).
select o.id, sum(oi.quantity) as quantity, count(distinct oi.product_id) as unique_products from orders o
                                                                                                     inner join order_items oi on o.id = oi.order_id
group by o.id;

-- Топ-3 продукта по суммарной выручке (price*quantity).
select p.name, sum(p.price * oi.quantity) from products p
                                                   left join order_items oi on p.id = oi.product_id
group by p.name
order by sum(p.price * oi.quantity) desc
    limit 3;

-- Количество клиентов, у которых есть хотя бы один заказ.
select * from customers c
where exists(
    select 1
    from orders o
    where o.customer_id = c.id
);

-- Для каждого отдела — количество сотрудников, средняя зарплата, суммарная сумма заказов (через сотрудников этого отдела).
select d.id, d.name, count(distinct e.id), coalesce(avg(e.salary), 0), coalesce(sum(o.amount), 0) from departments d
                                                                                                           left join employees e on e.department_id = d.id
                                                                                                           left join orders o on o.employee_id = e.id
group by d.id, d.name;

-- Найти клиентов, чья средняя сумма заказа выше средней по всем заказам.
select c.id, avg(o.amount) from customers c
                                    left join orders o on c.id = o.customer_id
group by c.id
having avg(o.amount) > (select avg(amount) from orders);

-- Сформировать полное имя сотрудника
select coalesce(name, '') from employees;

-- Вывести дату заказа в формате DD.MM.YYYY HH24:MI.
select to_char(order_date, 'DD.MM.YYYY HH24:MI') as formatted_date from orders;

-- Найти заказы старше N дней (параметр)
select * from orders
where order_date < CURRENT_DATE - (:n || ' days')::interval;

-- Для таблицы employees: заменить NULL в salary на 0 в вычислениях и вывести salary + bonus (bonus = 10% для определённой позиции).
select case when salary is null then 0
            when position = 'Team lead' then salary + (salary / 10)
            else salary
           end as changed_salary
from employees;