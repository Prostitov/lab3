-- Временно удаляем ограничение внешнего ключа в зависимой таблице Laboratories,
-- чтобы система позволила добавить запись с несуществующим номером кафедры.
ALTER TABLE Laboratories 
DROP CONSTRAINT laboratories_department_number_fkey;

-- Добавляем в таблицу Laboratories запись с несуществующим кодом кафедры (99).
INSERT INTO Laboratories (
    laboratory_number, 
    lab_name, 
    activity_type, 
    head_of_lab, 
    workstations_count, 
    has_project_equipment, 
    department_number
) 
VALUES (
    20, 
    'Лаборатория квантовых вычислений', 
    'Квантовые симуляции', 
    'Орлов П.С.', 
    8, 
    TRUE, 
    99
);




-- Выполняет 1-е условие: выводятся ВСЕ кафедры из левой таблицы (Departments).
-- Для кафедры «Маркетинг» (№7), у которой нет лабораторий, поля лаборатории будут NULL.
SELECT 
    d.department_number AS "Код кафедры",
    d.department_name AS "Название кафедры",
    l.laboratory_number AS "Код лаборатории",
    l.lab_name AS "Название лаборатории",
    l.head_of_lab AS "Заведующий лабораторией"
FROM Departments d
LEFT JOIN Laboratories l ON d.department_number = l.department_number;




-- Выполняет 2-е условие: выводятся ВСЕ лаборатории из правой таблицы (Laboratories).
-- Для лаборатории №20 (кафедра №99, которой нет в БД) поля кафедры будут NULL.
SELECT 
    d.department_number AS "Код кафедры",
    d.department_name AS "Название кафедры",
    l.laboratory_number AS "Код лаборатории",
    l.lab_name AS "Название лаборатории",
    l.head_of_lab AS "Заведующий лабораторией"
FROM Departments d
RIGHT JOIN Laboratories l ON d.department_number = l.department_number;


SELECT 
    d.department_number AS "Код кафедры",
    d.department_name AS "Название кафедры",
    l.laboratory_number AS "Код лаборатории",
    l.lab_name AS "Название лаборатории"
FROM Departments d
INNER JOIN Laboratories l ON d.department_number = l.department_number;


SELECT 
    l.laboratory_number AS "Код лаборатории",
    l.lab_name AS "Название лаборатории",
    l.department_number AS "Несуществующий код кафедры"
FROM Departments d
RIGHT JOIN Laboratories l ON d.department_number = l.department_number
WHERE d.department_number IS NULL;



-- 1. Удаляем некорректную запись из таблицы Laboratories (иначе БД не даст вернуть ключ).
DELETE FROM Laboratories 
WHERE department_number = 99;

-- 2. Возвращаем ограничение внешнего ключа с каскадными правилами, как в исходной схеме.
ALTER TABLE Laboratories 
ADD CONSTRAINT laboratories_department_number_fkey 
FOREIGN KEY (department_number) 
REFERENCES Departments(department_number) 
ON DELETE CASCADE 
ON UPDATE CASCADE;
