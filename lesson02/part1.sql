-- task 1
CREATE TABLE orders (
                        id SERIAL PRIMARY KEY,
                        customer_name TEXT,
                        customer_email TEXT,
                        product_name TEXT,
                        product_price NUMERIC(10,2)
);

create table orders (
    id          serial primary key,
    customer_id int references customers (id),
    product_id  int references products (id)
)

create table customers (
    id serial primary key,
    name text not null,
    email text not null
)

create table products(
    id    serial primary key,
    name  text           not null,
    price numeric(10, 2) not null
)

-- task 2
CREATE TABLE order_items (
                             order_id INT,
                             product_id INT,
                             quantity INT,
                             product_name TEXT,
                             PRIMARY KEY (order_id, product_id)
);

create table order_items(
    order_id   int not null,
    product_id int not null,
    quantity   int not null,
    primary key (order_id, product_id),
    foreign key (order_id) references orders (id),
    foreign key (product_id) references products (id)
)

-- task 3
CREATE TABLE customers (
    id SERIAL PRIMARY KEY,
    name TEXT,
    city TEXT,
    region TEXT
);

create table regions {
    id serial primary key,
    name text not null
}

create table cities (
    id serial primary key,
    name text not null,
    region_id int references regions(id)
)

create table customers(
    id      serial primary key name text not null,
    city_id int references cities (id)
)