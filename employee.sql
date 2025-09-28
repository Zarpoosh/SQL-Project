CREATE DATABASE EMPLOYEE;
USE EMPLOYEE;

CREATE  TABLE EMPLOYEE(
    EmployeeID INT  PRIMARY KEY
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Department VARCHAR(50) NOT NULL,
    Salary DECIMAL(10,2)
);


INSERT INTO EMPLOYEE(EmployeeID ,FirstName , LastName,Department,Salary)
VALUES
(1 , "maryam", "zarpoosh" , "علوم اجتماعی " , 50000),
(2 , "minoo", "zarpoosh" , "علوم پایه" , 1800000),
(3 , "kimia", "zarpoosh" , "هنر " , 650000),
(4 , "joseph", "zarpoosh" , "فنی   " ,  89000000),
(5 , "romina", "zarpoosh" , "علوم پزشکی  " , 760000);



UPDATE EMPLOYEE
SET Salary = Salary * 1.10;


DELETE FROM EMPLOYEE
WHERE Salary=(SELECT MIN(Salary) FROM EMPLOYEE);

SELECT * FROM EMPLOYEE