-- Creacion de la base de datos

CREATE DATABASE  devcamp_university_schema;

USE devcamp_university_schema;


-- Creacion de las tablas


CREATE TABLE `devcamp_university_schema`.`students` (
  `student_id` INT NOT NULL AUTO_INCREMENT,
  `student_first_name` VARCHAR(45) NOT NULL,
  `student_last_name` VARCHAR(45) NOT NULL,
  `student_birthday` DATE NOT NULL,
  `student_email` VARCHAR(90) NOT NULL,
  `student_created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`student_id`),
  UNIQUE INDEX `student_id_UNIQUE` (`student_id` ASC) VISIBLE,
  UNIQUE INDEX `student_email_UNIQUE` (`student_email` ASC) VISIBLE);



CREATE TABLE `devcamp_university_schema`.`professors` (
  `professor_id` INT NOT NULL AUTO_INCREMENT,
  `professor_first_name` VARCHAR(45) NOT NULL,
  `professor_last_name` VARCHAR(45) NOT NULL,
  `professor_email` VARCHAR(90) NOT NULL,
  `professor_department` VARCHAR(90),
  `professor_category` VARCHAR(45),
  `professor_created_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`professor_id`),
  UNIQUE INDEX `professor_id_UNIQUE` (`professor_id` ASC) VISIBLE,
  UNIQUE INDEX `professor_email_UNIQUE` (`professor_email` ASC) VISIBLE);


CREATE TABLE `devcamp_university_schema`.`courses` (
  `course_id` INT NOT NULL AUTO_INCREMENT,
  `course_name` VARCHAR(90) NOT NULL,
  `course_code` VARCHAR(25) NOT NULL,
  `course_credit` INT NOT NULL,
  `course_semestre` VARCHAR(25) NOT NULL,
  `professor_id` INT NOT NULL,
  `course_creaated_at` TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`course_id`),
  UNIQUE INDEX `course_id_UNIQUE` (`course_id` ASC) VISIBLE,
  INDEX `professor_id_idx` (`professor_id` ASC) VISIBLE,
  CONSTRAINT `professor_id`
    FOREIGN KEY (`professor_id`)
    REFERENCES `devcamp_university_schema`.`professors` (`professor_id`)
    ON DELETE CASCADE
    ON UPDATE NO ACTION);




CREATE TABLE `devcamp_university_schema`.`grades` (
  `grade_id` INT NOT NULL AUTO_INCREMENT,
  `grade_note` DECIMAL(4,2) NOT NULL,
  `grade_date` DATE NOT NULL,
  `student_id` INT NOT NULL,
  `course_id` INT NOT NULL,
  PRIMARY KEY (`grade_id`),
  UNIQUE INDEX `grade_id_UNIQUE` (`grade_id` ASC) VISIBLE,
  INDEX `couse_id_idx` (`course_id` ASC) VISIBLE,
  INDEX `student_id_idx` (`student_id` ASC) VISIBLE,
  CONSTRAINT `couse_id`
    FOREIGN KEY (`course_id`)
    REFERENCES `devcamp_university_schema`.`courses` (`course_id`)
    ON DELETE CASCADE
    ON UPDATE NO ACTION,
  CONSTRAINT `student_id`
    FOREIGN KEY (`student_id`)
    REFERENCES `devcamp_university_schema`.`students` (`student_id`)
    ON DELETE CASCADE
    ON UPDATE NO ACTION);


-- Modifica la tabla para que no de notas por encima de 10 ni por debajo de 0
ALTER TABLE `grades`
ADD CONSTRAINT `check_grade_note_range`
CHECK (`grade_note` >= 0 AND `grade_note` <= 10);