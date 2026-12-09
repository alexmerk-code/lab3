-- 1. Нарушение ссылочной целостности: удаление внешнего ключа
ALTER TABLE public."Teachers" 
DROP CONSTRAINT IF EXISTS "Teachers_Department_id_fkey";

-- Добавление преподавателя с несуществующим номером кафедры (999)
INSERT INTO public."Teachers" ("Last_name", "First_name", "Middle_name", "Education", "Experience", "Department_id")
VALUES ('Тестов', 'Тест', 'Тестович', 'Высшее', 5, 999);

-- 2. Запрос с левосторонним соединением (LEFT JOIN) — вывод всех кафедр
SELECT 
    d."Department_id",
    d."Department_name",
    d."Is_graduating",
    t."Teachers_id",
    t."Last_name",
    t."First_name",
    t."Middle_name"
FROM public."Departments" d
LEFT JOIN public."Teachers" t ON d."Department_id" = t."Department_id"
ORDER BY d."Department_id";

-- 3. Запрос с правосторонним соединением (RIGHT JOIN) — вывод всех преподавателей
SELECT 
    d."Department_id",
    d."Department_name",
    d."Is_graduating",
    t."Teachers_id",
    t."Last_name",
    t."First_name",
    t."Middle_name"
FROM public."Departments" d
RIGHT JOIN public."Teachers" t ON d."Department_id" = t."Department_id"
ORDER BY t."Teachers_id";

-- 4. Запрос, выявляющий нарушение ссылочной целостности данных
SELECT 
    t."Teachers_id",
    t."Last_name",
    t."First_name",
    t."Middle_name",
    t."Department_id"
FROM public."Teachers" t
LEFT JOIN public."Departments" d ON t."Department_id" = d."Department_id"
WHERE d."Department_id" IS NULL;

-- 5. Восстановление ссылочной целостности данных
DELETE FROM public."Teachers" WHERE "Department_id" = 999;

ALTER TABLE public."Teachers"
ADD CONSTRAINT "Teachers_Department_id_fkey" 
FOREIGN KEY ("Department_id")
REFERENCES public."Departments" ("Department_id")
ON UPDATE CASCADE 
ON DELETE CASCADE;
