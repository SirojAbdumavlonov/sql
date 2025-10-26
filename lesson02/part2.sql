-- Создай две таблицы:
-- customers — клиенты (id, имя, email)
-- orders — заказы (id, сумма, дата, клиент)
--
-- Требования:
-- id — первичный ключ (PK)
-- email — уникальный
-- связь между orders и customers — внешним ключом (FK)
-- task 1
create table customers (
    id serial primary key,
    имя text not null,
    email text unique
);

create table orders(
    id     serial primary key,
    сумма  numeric(10, 2) not null,
    дата   timestamp default NOW(),
    клиент int references customers (id)
);

-- task 2
-- Создай две таблицы:
-- departments (id, название)
-- employees (id, имя, должность, отдел)
--
-- Требования:
-- Один отдел может иметь много сотрудников.
-- Если отдел удаляется — сотрудники должны остаться, но без отдела (NULL).

create table departments (
    id serial primary key,
    название text not null
);

create table employees (
    id serial primary key,
    имя text not null,
    должность text not null,
    отдел int not null references departments(id) on delete set null
);

-- task 3
-- Создай две таблицы:
-- categories (id, name)
-- products (id, name, price, category_id)
--
-- Требования:
-- Цена не может быть отрицательной (CHECK).
-- Названия категорий и товаров — обязательные поля.

create table categories (
    id serial primary key,
    name text not null
);

create table products (
    id serial primary key,
    name text not null,
    price numeric(10, 2) not null check (price >= 0),
    category_id int references categories(id)
);

-- task 4
-- Создай 3 таблицы:
-- customers — покупатели
-- products — товары
-- orders — заказы
--
-- Связи:
-- Один клиент → много заказов
-- Один заказ → много товаров (через таблицу связей order_items)

create table customers (
                           id serial primary key,
                           имя text not null,
                           email text unique
);

create table orders(
                       id     serial primary key,
                       сумма  numeric(10, 2) not null,
                       дата   timestamp default NOW(),
                       клиент int not null references customers (id)
);

create table order_items (
    order_id int references orders(id) on delete cascade,
    product_id int references products(id) on delete cascade,
    primary key(order_id, product_id)
);

create table products (
                          id serial primary key,
                          name text not null,
                          price numeric(10, 2) not null check (price >= 0)
);

-- task 5
-- Создай таблицы:
-- students (id, name, group_id)
-- groups (id, name, faculty_id)
-- faculties (id, name)
-- courses (id, name, teacher_id)
-- teachers (id, name)
-- student_courses (student_id, course_id, grade)
--
-- Требования:
-- Один студент может учиться на нескольких курсах.
-- Каждому курсу назначен преподаватель.
-- Оценка (grade) — от 1 до 5.

create table students (
    id serial primary key,
    name text not null,
    group_id int references groups(id) on delete set null
);

create table groups (
    id serial primary key,
    name text not null,
    faculty_id int references faculties(id) on delete cascade
);

create table faculties (
    id serial primary key,
    name text not null
);

create table courses (
    id serial primary key,
    name text not null,
    teacher_id int references teachers(id) on delete cascade
);

create table teachers (
    id serial primary key,
    name text not null
);

create table student_courses (
    student_id int references students(id) on delete cascade,
    course_id int references courses(id) on delete cascade,
    grade int not null check (grade >= 1 and grade <= 5),
    PRIMARY KEY (student_id, course_id)
);

-- task 6
-- Создай таблицы:
-- users (id, name, email, created_at)
-- posts (id, user_id, text, created_at)
-- comments (id, post_id, user_id, text, created_at)
-- likes (user_id, post_id)
--
-- Требования:
-- Один пользователь может писать посты и комментировать.
-- Один пользователь может лайкать один пост только один раз.
-- При удалении пользователя — удалить все его посты, комментарии и лайки.

create table users (
    id serial primary key,
    name text not null,
    email text not null unique,
    created_at timestamp default NOW()
);

create table posts (
    id serial primary key,
    user_id int references users(id) on delete cascade,
    text text,
    created_at timestamp default NOW()
);
create table comments (
    id serial primary key,
    post_id int references posts(id) on delete cascade,
    user_id int references users(id) on delete cascade,
    text text,
    created_at timestamp default NOW()
);
create table likes (
    user_id int references users(id) on delete cascade,
    post_id int references posts(id) on delete cascade,
    primary key (user_id, post_id)
)