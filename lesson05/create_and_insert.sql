CREATE TABLE departments (
                             id     SERIAL PRIMARY KEY,
                             name   VARCHAR(50) NOT NULL,
                             location VARCHAR(50)
);

CREATE TABLE employees (
                           id           SERIAL PRIMARY KEY,
                           name         VARCHAR(50) NOT NULL,
                           position     VARCHAR(50),
                           salary       NUMERIC(10,2),
                           department_id INTEGER REFERENCES departments(id) ON DELETE SET NULL,
                           manager_id   INTEGER REFERENCES employees(id) ON DELETE SET NULL
);

CREATE TABLE customers (
                           id   SERIAL PRIMARY KEY,
                           name VARCHAR(100) NOT NULL,
                           city VARCHAR(50)
);

CREATE TABLE orders (
                        id          SERIAL PRIMARY KEY,
                        order_date  DATE NOT NULL,
                        amount      NUMERIC(10,2),
                        employee_id INTEGER REFERENCES employees(id) ON DELETE SET NULL,
                        customer_id INTEGER REFERENCES customers(id) ON DELETE SET NULL
);
CREATE TABLE products (
                          id    SERIAL PRIMARY KEY,
                          name  VARCHAR(100) NOT NULL,
                          price NUMERIC(10,2)
);

CREATE TABLE order_items (
                             id         SERIAL PRIMARY KEY,
                             order_id   INTEGER REFERENCES orders(id) ON DELETE CASCADE,
                             product_id INTEGER REFERENCES products(id) ON DELETE SET NULL,
                             quantity   INTEGER NOT NULL
);


insert into departments (name, location) values
                                             ('Fintech', 'Yunusabad, 1-9'),
                                             ('Accounting', 'Shaykhontokhur, 2nd building'),
                                             ('Management', 'Olmazor, Mirzo-Ulugbek street, 17'),
                                             ('Main', 'Tashkent');

insert into employees (name, position, salary,
                       department_id, manager_id) values
                                                      ('Bob', 'Employee', 5000000, 1, null),
                                                      ('John', 'Team lead', 15000000, 1, 1),
                                                      ('James', 'Main Accounter', 20000000, 2, null),
                                                      ('James', 'Accounter', 12000000, 2, 3),
                                                      ('Peter', 'Lead manager', 20000000, 3, null),
                                                      ('Max', 'Intern manager', 5000000, 3, 4),
                                                      ('Bron', 'junior manager', 6000000, null, 4);


insert into customers (name, city) VALUES
                                       ('Marley', 'Moscow'),
                                       ('Schmidt', 'Switzerland'),
                                       ('Bobur', 'Tashkent'),
                                       ('Krish', 'India');

insert into orders (order_date, amount, employee_id, customer_id) values
                                                                      ('2025-11-01', 101000, 1, 1),
                                                                      ('2025-10-19', 233000, 2, 2),
                                                                      ('2025-11-02', 7000, 4, 3),
                                                                      ('2025-09-09', 744000, 6, 3),
                                                                      ('2025-10-10', 458000, 3, 1),
                                                                      ('2025-08-17', 1230000, 5, 2),
                                                                      ('2025-07-21', 10000, null, 2),
                                                                      ('2025-08-28', 890000, 5, null);

insert into products (name, price) values
                                       ('Watches', 1000000),
                                       ('Tea', 22000),
                                       ('Cup', 57000),
                                       ('Nike Shoes', 230000),
                                       ('Pocket', 3000),
                                       ('Mini cooker', 372000),
                                       ('Case', 7000);

insert into order_items (order_id, product_id, quantity) values
                                                             (1, 2, 2),
                                                             (1, 3, 1),
                                                             (2, 4, 1),
                                                             (2, 5, 1),
                                                             (3, 7, 1),
                                                             (4, 6, 2),
                                                             (5, 2, 1),
                                                             (5, 3, 1),
                                                             (5, 6, 1),
                                                             (5, 7, 1),
                                                             (6, 1, 1),
                                                             (6, 4, 1);
