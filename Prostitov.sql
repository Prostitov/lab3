-- 1. Удаляем внешний ключ (в PostgreSQL стандартное имя ограничения формируется так)
ALTER TABLE Laboratories 
DROP CONSTRAINT laboratories_department_number_fkey;

-- 2. Добавляем лабораторию для незарегистрированной кафедры (999)
INSERT INTO Laboratories (laboratory_number, lab_name, activity_type, head_of_lab, workstations_count, has_project_equipment, department_number) 
VALUES (20, 'Лаборатория робототехники', 'Робототехника', 'Орлов К.С.', 12, TRUE, 999);
SELECT *
FROM Departments d
LEFT JOIN Laboratories l ON d.department_number = l.department_number;
SELECT *
FROM Departments d
RIGHT JOIN Laboratories l ON d.department_number = l.department_number;
SELECT l.*
FROM Departments d
RIGHT JOIN Laboratories l ON d.department_number = l.department_number
WHERE d.department_number IS NULL;
-- 1. Удаляем лабораторию с несуществующей кафедрой
DELETE FROM Laboratories WHERE department_number = 999;

-- 2. Возвращаем внешний ключ с каскадным обновлением и удалением
ALTER TABLE Laboratories
ADD CONSTRAINT laboratories_department_number_fkey
FOREIGN KEY (department_number) 
REFERENCES Departments(department_number) 
ON DELETE CASCADE 
ON UPDATE CASCADE;
