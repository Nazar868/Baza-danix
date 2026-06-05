-- =====================================================
-- Publishing Database - TRIGGERS LAB
-- Business Logic Control using SQL Triggers
-- =====================================================

USE publishing;

-- =====================================================
-- TRIGGER 1: BEFORE INSERT
-- Контроль створення контрактів
-- =====================================================

DELIMITER $$

CREATE TRIGGER trg_contracts_bi
BEFORE INSERT ON Contracts
FOR EACH ROW
BEGIN

  -- 1. Перевірка: рівно один власник контракту
  IF (NEW.AuthorID IS NULL AND NEW.EmployeeID IS NULL)
     OR (NEW.AuthorID IS NOT NULL AND NEW.EmployeeID IS NOT NULL) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Exactly one of AuthorID or EmployeeID must be set';
  END IF;

  -- 2. Перевірка відповідності типу контракту
  IF (NEW.AuthorID IS NOT NULL AND NEW.ContractType <> 'Author')
     OR (NEW.EmployeeID IS NOT NULL AND NEW.ContractType <> 'Employee') THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'ContractType must match owner (Author/Employee)';
  END IF;

  -- 3. Перевірка дат
  IF NEW.EndDate IS NOT NULL AND NEW.EndDate < NEW.StartDate THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'EndDate must be >= StartDate';
  END IF;

END$$

DELIMITER ;

-- =====================================================
-- TRIGGER 2: BEFORE UPDATE
-- Контроль оновлення контрактів
-- =====================================================

DELIMITER $$

CREATE TRIGGER trg_contracts_bu
BEFORE UPDATE ON Contracts
FOR EACH ROW
BEGIN

  -- 1. Перевірка власника
  IF (NEW.AuthorID IS NULL AND NEW.EmployeeID IS NULL)
     OR (NEW.AuthorID IS NOT NULL AND NEW.EmployeeID IS NOT NULL) THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Exactly one of AuthorID or EmployeeID must be set';
  END IF;

  -- 2. Перевірка типу контракту
  IF (NEW.AuthorID IS NOT NULL AND NEW.ContractType <> 'Author')
     OR (NEW.EmployeeID IS NOT NULL AND NEW.ContractType <> 'Employee') THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'ContractType must match owner (Author/Employee)';
  END IF;

  -- 3. Перевірка дат
  IF NEW.EndDate IS NOT NULL AND NEW.EndDate < NEW.StartDate THEN
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'EndDate must be >= StartDate';
  END IF;

END$$

DELIMITER ;

-- =====================================================
-- TEST CASES
-- =====================================================

-- ✅ Коректна вставка
INSERT INTO Contracts (AuthorID, ContractType, StartDate, EndDate)
VALUES (1, 'Author', '2025-06-01', '2025-12-31');

-- ❌ Помилка: два власники
INSERT INTO Contracts (AuthorID, EmployeeID, ContractType, StartDate)
VALUES (1, 1, 'Author', '2025-06-01');

-- ❌ Помилка: неправильний тип
INSERT INTO Contracts (AuthorID, ContractType, StartDate)
VALUES (1, 'Employee', '2025-06-01');

-- ❌ Помилка: неправильні дати
INSERT INTO Contracts (AuthorID, ContractType, StartDate, EndDate)
VALUES (1, 'Author', '2025-12-01', '2025-01-01');

-- =====================================================
-- CHECK DATA
-- =====================================================

SELECT ContractID, ContractType, StartDate, EndDate
FROM Contracts
ORDER BY StartDate DESC;
