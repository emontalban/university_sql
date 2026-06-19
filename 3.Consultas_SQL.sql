-- Nota media que da cada profesor.

SELECT 
    p.professor_first_name AS Nombre,
    p.professor_last_name AS Apellido,
    ROUND(AVG(g.grade_note), 2) AS `Nota Media`
FROM professors p
JOIN courses c
 ON p.professor_id = c.professor_id
JOIN grades g
 ON c.course_id = g.course_id
GROUP BY 
  p.professor_id,
  p.professor_first_name,
  p.professor_last_name;


 -- Mejores notas de cada estudiante

 SELECT 
    s.student_first_name AS Nombre,
    s.student_last_name AS Apellido,
    MAX(g.grade_note) AS Nota
FROM students s
JOIN grades g
 ON s.student_id = g.student_id
GROUP BY  
 s.student_id;
 s.student_first_name,
 s.student_last_name;


-- Ordenar a los estudiantes por los cursos matriculados.

 SELECT 
	c.course_name,
    s.student_first_name AS Nombre,
    s.student_last_name AS Apellido
FROM students s
JOIN grades g
 ON s.student_id = g.student_id
JOIN courses c
 ON g.course_id = c.course_id
ORDER BY 
    c.course_name,
    s.student_last_name,
    s.student_first_name;

--- Informe resumen de los cursos y sus notas medias

SELECT 
    c.course_id AS ID,
    c.course_name AS Curso,
    c.course_code AS Codigo,
    ROUND(AVG(g.grade_note), 2) AS `Nota Media`
FROM courses c
JOIN grades g
    ON c.course_id = g.course_id
GROUP BY
    c.course_id,
    c.course_name,
    c.course_code
ORDER BY 
    `Nota Media` ASC;


-- Encontrar qué estudiante y qué profesor tienen más cursos en común.

 SELECT 
    CONCAT(s.student_first_name, ' ', s.student_last_name) AS Estudiante,
    CONCAT(p.professor_first_name, ' ', p.professor_last_name) AS Profesor,
    COUNT(DISTINCT c.course_id) AS `Cursos en comun`
FROM grades g
JOIN students s
    ON g.student_id = s.student_id
JOIN courses c
    ON g.course_id = c.course_id
JOIN professors p
    ON c.professor_id = p.professor_id
GROUP BY 
    s.student_id,
    s.student_first_name,
    s.student_last_name,
    p.professor_id,
    p.professor_first_name,
    p.professor_last_name
ORDER BY `Cursos en comun` DESC;