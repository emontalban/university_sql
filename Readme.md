### Requisitos del proyecto para el curso de SQL


Construir una base de datos SQL para una universidad que gestione estudiantes, cursos, profesores y calificaciones.

El proyecto debe contener las siguientes características técnicas:

1.  Crear una base de datos con las siguientes tablas:
    ```text
    Students      → Estudiantes
    Courses       → Cursos
    Professors    → Profesores
    Grades        → Calificaciones / Notas
    ```
    Crear relaciones con claves foráneas entre las tablas.

2. Crear un script que rellene todas las tablas de la base de datos con datos de ejemplo.

3. Crear scripts de consultas SQL para:

    - Calcular la nota media que da cada profesor.

    - Obtener las mejores notas de cada estudiante.

    - Ordenar a los estudiantes por los cursos en los que están matriculados.

    - Crear un informe resumen de los cursos y sus notas medias, ordenado desde el curso más difícil —el curso con la media más baja— hasta el más fácil.

    - Encontrar qué estudiante y qué profesor tienen más cursos en común.

<br>
</br>

---

```mermaid


erDiagram

direction TB
     STUDENTS ||--o{ GRADES : " "
    COURSES ||--o{ GRADES : " "
    PROFESSORS ||--o{ COURSES : " "
   

    STUDENTS {
        INT student_id PK
        VARCHAR student_first_name
        VARCHAR student_last_name
        VARCHAR student_email
        TIMESTAMP student_created_at
    }

    COURSES {
        INT course_id PK
        VARCHAR course_name
        VARCHAR course_code
        INT course_credit
        VARCHAR course_semestre
        INT professor_id FK
        TIMESTAMP course_created_at
    }


    PROFESSORS {
        INT professor_id PK
        VARCHAR professor_first_name
        VARCHAR professor_last_name
        VARCHAR professor_email
        VARCHAR professor_department
        TIMESTAMP professor_created_at
    }

    
    GRADES {
        INT grade_id PK
        DECIMAL grade_note
        DATE grade_date
        INT student_id FK
        INT course_id FK
        TIMESTAMP grade_created_at
    }

```


