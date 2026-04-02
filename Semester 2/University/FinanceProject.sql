-- Creation of Departments table
CREATE TABLE Departments (
    DeptID SERIAL PRIMARY KEY,
    DeptName VARCHAR(50) NOT NULL
);

-- Creation of Employees table
CREATE TABLE Employees (
    EmpID SERIAL PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    DeptID INT REFERENCES Departments(DeptID)
);

-- Sample data
INSERT INTO Departments (DeptName) VALUES ('Finance'), ('IT'), ('HR');

INSERT INTO Employees (FirstName, LastName, DeptID) 
VALUES ('Kerollos', 'Farhoud', 2), ('John', 'Doe', 1);

SELECT * FROM Employees;