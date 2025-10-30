CREATE TABLE students (
                          student_id SERIAL PRIMARY KEY,
                          first_name VARCHAR(50) NOT NULL,
                          last_name VARCHAR(50) NOT NULL,
                          birth_date DATE NOT NULL,
                          email VARCHAR(100) UNIQUE,
                          group_id INT NOT NULL
);

-- Напишите INSERT для заполнения таблицы
insert into students (first_name, last_name, birth_date, email, group_id)
values
    ('Bob', 'John', '2000-01-01', 'bobjohn@gmail.com', 1),
    ('Bob', 'John', '1998-07-11', 'bobsmith@gmail.com', 2),
    ('James', 'Smith', '2003-03-19', 'jamessmith@gmail.com', 1),
    ('James', 'Smith', '2004-02-11', 'jamessmith321@gmail.com', 2);

-- Найти дубликаты по имени и фамилии студента
select first_name, last_name, count(*) as duplicated_count from students
group by first_name, last_name
having count(*) > 1;

-- Удалить дубликаты, оставить только первую запись
delete from students
where student_id in (
    select s1.student_id
        from students s1
        join students s2
        on s1.first_name = s2.first_name
        and s1.last_name = s2.last_name
        and s1.student_id > s2.student_id
);

select * from students;