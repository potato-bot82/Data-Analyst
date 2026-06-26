-- String Functions

SELECT LENGTH('skyfall');

SELECT first_name, LENGTH(first_name)
FROM employee_demographics
ORDER BY 2;

SELECT UPPER('sky');
SELECT LOWER('SKY');

# TRIM menghapus spasi
SELECT TRIM('              Sky            ');

#Substring contoh
SELECT first_name,
LEFT(first_name, 4),
RIGHT(first_name, 4),
SUBSTRING(first_name, 3,2),
birth_date,
SUBSTRING(birth_date, 1,4) AS Birth_Years
FROM employee_demographics;

#Mencari lokasi nama dan mengembalikan ke boolean
SELECT first_name, LOCATE('An', first_name)
FROM employee_demographics;

SELECT first_name, last_name,
CONCAT(first_name, ' ', last_name) AS Full_Name
FROM employee_demographics;