CREATE TABLE sales (
                       id SERIAL PRIMARY KEY,
                       region VARCHAR(20),
                       amount BIGINT,
                       sale_date DATE
);

INSERT INTO sales (region, amount, sale_date) VALUES
                                                  ('North', 1000, '2024-01-01'),
                                                  ('South', 700, '2024-01-02'),
                                                  ('North', 500, '2024-01-03'),
                                                  ('West', NULL, '2024-01-04'),
                                                  ('South', 900, '2024-01-05'),
                                                  ('North', 1500, '2024-01-06');

-- Найди сумму продаж по каждому региону.
select region, sum(amount) from sales
group by region;

-- Покажи среднюю сумму продаж по регионам, где больше одной продажи.
select region, avg(amount) from sales
group by region
having count(*) > 1;

-- Найди регион с максимальной суммой продаж.
select region, sum(amount) as total_sales from sales
where amount is not null
group by region
order by total_sales desc
limit 1;

-- Выведи общее количество продаж и сколько из них имеют ненулевую сумму.
select count(*) as total_sales, count(amount) not_null_sales from sales;

-- Покажи регионы, где продажи превышают среднюю по всем регионам.
select region, sum(amount) from sales
group by region
having sum(amount) > (
    select avg(amount) from sales
);