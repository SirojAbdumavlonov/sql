CREATE TABLE students (
                          student_id INT PRIMARY KEY,
                          full_name VARCHAR(100),
                          age INT,
                          group_id INT
);

CREATE TABLE groups (
                        group_id INT PRIMARY KEY,
                        group_name VARCHAR(50)
);

CREATE TABLE subjects (
                          subject_id INT PRIMARY KEY,
                          subject_name VARCHAR(50)
);

CREATE TABLE grades (
                        grade_id INT PRIMARY KEY,
                        student_id INT,
                        subject_id INT,
                        grade INT,
                        FOREIGN KEY (student_id) REFERENCES students(student_id),
                        FOREIGN KEY (subject_id) REFERENCES subjects(subject_id)
);

-- Напишите INSERT для заполнения таблиц
INSERT INTO groups (group_id, group_name) VALUES
                                              (1, 'CSE-01'),
                                              (2, 'CSE-02'),
                                              (3, 'CIE-01');

INSERT INTO students (student_id, full_name, age, group_id) VALUES
                                                                (1, 'Иванов Алексей', 19, 1),
                                                                (2, 'Петрова Мария', 20, 1),
                                                                (3, 'Сидоров Дмитрий', 18, 2),
                                                                (4, 'Смирнова Екатерина', 21, 2),
                                                                (5, 'Кузнецов Иван', 19, 3),
                                                                (6, 'Новикова Ольга', 20, 3),
                                                                (7, 'Лебедев Артём', 21, 1),
                                                                (8, 'Козлова Дарья', 19, 2),
                                                                (9, 'Медведев Николай', 20, 3),
                                                                (10, 'Орлов Максим', 19, 1);

INSERT INTO subjects (subject_id, subject_name) VALUES
                                                    (1, 'Математика'),
                                                    (2, 'Физика'),
                                                    (4, 'Английский язык');

INSERT INTO grades (grade_id, student_id, subject_id, grade) VALUES
-- Студент 1 (Иванов Алексей)
(1, 1, 1, 10),
(2, 1, 2, 10),
(3, 1, 4, 8),

-- Студент 2 (Петрова Мария)
(4, 2, 1, 5),
(5, 2, 2, 7),

-- Студент 3 (Сидоров Дмитрий)
(6, 3, 1, 9),
(7, 3, 4, 9),

-- Студент 4 (Смирнова Екатерина)
(8, 4, 1, 10),
(9, 4, 2, 2),

-- Студент 5 (Кузнецов Иван)
(10, 5, 1, 10),
(11, 5, 2, 5),

-- Студент 6 (Новикова Ольга)
(12, 6, 1, 8),
(13, 6, 4, 3),

-- Студент 7 (Лебедев Артём)
(14, 7, 1, 7),

-- Студент 8 (Козлова Дарья)
(15, 8, 2, 1),
(16, 8, 4, 3),

-- Студент 9 (Медведев Николай)
(17, 9, 1, 4),
(18, 9, 2, 5),

-- Студент 10 (Орлов Максим)
(19, 10, 1, 10),
(20, 10, 2, 5);


-- Подсчитайте количество студентов в университете.
select count(*) from students
where group_id is not null;

-- Найдите средний возраст студентов.
select avg(age) from students;

-- Определите минимальный и максимальный возраст студентов.
select min(age), max(age) from students;

-- Подсчитайте, сколько всего оценок выставлено.
select count(*) from grades;

-- Подсчитайте, сколько студентов учится в каждой группе.
select group_id, count(1) from students
group by group_id;

-- Найдите средний возраст студентов по каждой группе.
select group_id, avg(age) from students
group by group_id;

-- Определите средний балл по каждому предмету.
select subject_id, avg(grade) from grades
group by subject_id;

-- Найдите количество студентов, у которых есть оценки по каждому предмету.
select count(distinct student_id) from grades
group by student_id
having count(subject_id) = (select count(1) from subjects);

-- Выведите только те группы, где учится больше 1 студента.
select group_id from students
group by group_id
having count(distinct student_id) > 1;

-- Покажите предметы, где средний балл выше 8.
select subject_id, avg(grade) from grades
group by subject_id
having avg(grade) > 8;

-- Найдите студентов, у которых средний балл по всем предметам выше 8.5.
select student_id, avg(grade) from grades
group by student_id
having avg(grade) > 8.5