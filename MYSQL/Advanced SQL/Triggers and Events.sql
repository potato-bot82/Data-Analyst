-- Triggers

DELIMITER $$
CREATE TRIGGER employee_insert
	AFTER INSERT ON employee_salary
    FOR EACH ROW
BEGIN
    INSERT INTO employee_demographics (employee_id,first_name,last_name)
    VALUES (NEW.employee_id,NEW.first_name,NEW.last_name);
END $$
DELIMITER ;

SHOW TRIGGERS;
DROP TRIGGER employee_insert;

INSERT INTO employee_salary (employee_id, first_name, last_name, occupation, salary, dept_id)
VALUES ('13','Jean','Claude','Entertaiment', 700000, NULL);

SELECT * 
FROM employee_salary;

SELECT *
FROM employee_demographics;

-- Events

DELIMITER $$
CREATE EVENT delete_retirees
ON SCHEDULE EVERY 30 SECOND
DO
BEGIN
	DELETE
    FROM employee_demographics
    WHERE age >= 60;
END $$
DELIMITER ; 

SHOW EVENTS;
DROP EVENT delete_retirees;











