CREATE DATABASE Company; 
use Company
CREATE TABLE Employees ( 
    Ssn int PRIMARY KEY identity (1,1),
    FirstName VARCHAR(20) NOT NULL, 
    LastName VARCHAR(20) NOT NULL, 
    Gender VARCHAR(10), 
    Bdate Date ,
    Super_id INT,
    FOREIGN KEY (Super_id) REFERENCES Employees(Ssn)
);

CREATE TABLE Department (
    Dnum INT PRIMARY KEY IDENTITY(1,1),
    Dname VARCHAR(30) NOT NULL,
    Manger_id INT,
    Hiredate DATE
    FOREIGN KEY (Manger_id)
    REFERENCES Employees(Ssn)

);
ALTER TABLE Employees

ADD Dnum INT;

ALTER TABLE Employees

ADD FOREIGN KEY (Dnum)

REFERENCES Department(Dnum);

CREATE TABLE Location(
Dnum INT,
Location VARCHAR (30) NOT NULL,
PRIMARY KEY(Dnum,Location),
FOREIGN KEY (Dnum)
REFERENCES  Department(Dnum)
);
CREATE TABLE Project(
P_Num INT PRIMARY KEY IDENTITY(1,1),
P_Name VARCHAR(30) NOT NULL,
City VARCHAR (30) NOT NULL,
Locat VARCHAR(50)NOT NULL,
Dnum INT,
FOREIGN KEY (Dnum)
REFERENCES Department(Dnum)

);
CREATE TABLE Workon(
Ssn int,
P_Num int,
Work_hours int  CHECK (Work_hours > 0),
PRIMARY KEY (Ssn, P_Num),

  FOREIGN KEY (Ssn)
  REFERENCES Employees(Ssn),

  FOREIGN KEY (P_Num)
  REFERENCES Project(P_Num)
  );

  CREATE TABLE Dependent(
    Dname VARCHAR(30),
    Gender VARCHAR(10),
    BD DATE,
    SSN INT,
    PRIMARY KEY (Dname, SSN),
    FOREIGN KEY (SSN)
    REFERENCES Employees(Ssn)

);



