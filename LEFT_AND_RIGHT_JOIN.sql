-- 1. Запрос 1 (LEFT JOIN) вывод всех кафедр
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

-- 2. Запрос 2 (RIGHT JOIN) вывод всех преподавателей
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

-- 3. "Удалить несуществующую кафедру"
DELETE FROM public."Teachers" WHERE "Department_id" = 999;

-- 4. "Вернуть внешний ключ"
ALTER TABLE public."Teachers"
ADD CONSTRAINT "Teachers_Department_id_fkey" 
FOREIGN KEY ("Department_id")
REFERENCES public."Departments" ("Department_id")
ON UPDATE CASCADE 
ON DELETE CASCADE;