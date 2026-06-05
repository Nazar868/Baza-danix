-- Publishing Database SQL
DROP DATABASE IF EXISTS publishing;
CREATE DATABASE publishing
  DEFAULT CHARACTER SET utf8mb4
  DEFAULT COLLATE utf8mb4_unicode_ci;
USE publishing;

CREATE TABLE Authors (
  AuthorID INT AUTO_INCREMENT PRIMARY KEY,
  Name VARCHAR(200) NOT NULL,
  Email VARCHAR(255) UNIQUE,
  Phone VARCHAR(50),
  Country VARCHAR(100)
);

CREATE TABLE Employees (
  EmployeeID INT AUTO_INCREMENT PRIMARY KEY,
  Name VARCHAR(200) NOT NULL,
  Role ENUM('Editor','Proofreader','Translator','Designer') NOT NULL,
  Email VARCHAR(255) UNIQUE
);

CREATE TABLE Books (
  BookID INT AUTO_INCREMENT PRIMARY KEY,
  Title VARCHAR(300) NOT NULL,
  Genre VARCHAR(100),
  ISBN VARCHAR(32) NOT NULL UNIQUE,
  PublishYear YEAR
);

CREATE TABLE Orders (
  OrderID INT AUTO_INCREMENT PRIMARY KEY,
  OrderDate DATE NOT NULL,
  ClientName VARCHAR(200) NOT NULL,
  Status ENUM('New','InProgress','Completed','Canceled') NOT NULL DEFAULT 'New'
);

CREATE TABLE Contracts (
  ContractID INT AUTO_INCREMENT PRIMARY KEY,
  AuthorID INT NULL,
  EmployeeID INT NULL,
  ContractType ENUM('Author','Employee') NOT NULL,
  StartDate DATE NOT NULL,
  EndDate DATE NULL,
  FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID),
  FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);

CREATE TABLE AuthorBook (
  AuthorID INT NOT NULL,
  BookID INT NOT NULL,
  AuthorOrder INT NULL,
  PRIMARY KEY (AuthorID, BookID),
  FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID),
  FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

CREATE TABLE EmployeeBook (
  EmployeeID INT NOT NULL,
  BookID INT NOT NULL,
  Task ENUM('Edit','Proofread','Translate','Design') NOT NULL,
  PRIMARY KEY (EmployeeID, BookID),
  FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID),
  FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

CREATE TABLE OrderItem (
  OrderItemID INT AUTO_INCREMENT PRIMARY KEY,
  OrderID INT NOT NULL,
  BookID INT NOT NULL,
  Quantity INT NOT NULL CHECK (Quantity >= 1),
  UnitPrice DECIMAL(10,2) NOT NULL CHECK (UnitPrice >= 0),
  FOREIGN KEY (OrderID) REFERENCES Orders(OrderID),
  FOREIGN KEY (BookID) REFERENCES Books(BookID)
);

-- Add your INSERT, UPDATE, DELETE and SELECT statements below as required.
