-- 1.1. Удаляем ограничение внешнего ключа
ALTER TABLE Laboratories 
DROP CONSTRAINT laboratories_department_number_fkey;

-- 1.2. Добавляем запись, нарушающую ссылочную целостность (кафедры №999 не существует)
INSERT INTO Laboratories (
    laboratory_number, lab_name, activity_type, head_of_lab, 
    workstations_count, has_project_equipment, department_number
) VALUES (
    20, 'Тестовая лаборатория робототехники', 'Робототехника', 'Тестов Т.Т.', 
    10, TRUE, 999
);
-- Скрипт 1: Левостороннее соединение (LEFT JOIN)
SELECT *
FROM Departments
LEFT JOIN Laboratories 
    ON Departments.department_number = Laboratories.department_number;
-- Скрипт 2: Правостороннее соединение (RIGHT JOIN)
SELECT *
FROM Departments
RIGHT JOIN Laboratories 
    ON Departments.department_number = Laboratories.department_number;
-- Скрипт 3: Поиск нарушений ссылочной целостности
SELECT Laboratories.*
FROM Departments
RIGHT JOIN Laboratories 
    ON Departments.department_number = Laboratories.department_number
WHERE Departments.department_number IS NULL;
-- 7.1. Удаляем запись с несуществующим кодом кафедры
DELETE FROM Laboratories 
WHERE department_number = 999;

-- 7.2. Восстанавливаем внешний ключ (FOREIGN KEY)
ALTER TABLE Laboratories 
ADD CONSTRAINT laboratories_department_number_fkey 
FOREIGN KEY (department_number) 
REFERENCES Departments(department_number) 
ON DELETE CASCADE 
ON UPDATE CASCADE;
