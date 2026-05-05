CREATE TABLE Patients (
    Patient_ID INT AUTO_INCREMENT PRIMARY KEY,
    Full_Name VARCHAR(100),
    Phone VARCHAR(20),
    Age INT,
    Address VARCHAR(255)
);

DELIMITER //
CREATE PROCEDURE SeedPatients()
BEGIN
    DECLARE i INT DEFAULT 1;
    SET autocommit = 0;
    WHILE i <= 500000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES (CONCAT('Patient ', i), CONCAT('090', i), FLOOR(RAND()*100), 'Ho Chi Minh City');
        SET i = i + 1;
        IF i % 10000 = 0 THEN COMMIT; END IF;
    END WHILE;
    COMMIT;
    SET autocommit = 1;
END //
DELIMITER ;

CALL SeedPatients();

EXPLAIN SELECT * FROM Patients WHERE Phone = '090250000';

CREATE INDEX idx_phone ON Patients(Phone);

EXPLAIN SELECT * FROM Patients WHERE Phone = '090250000';

DELIMITER //
CREATE PROCEDURE TestInsertPerformance()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE start_time TIMESTAMP(6);
    DECLARE end_time TIMESTAMP(6);
    SET start_time = CURRENT_TIMESTAMP(6);
    WHILE i <= 1000 DO
        INSERT INTO Patients (Full_Name, Phone, Age, Address)
        VALUES ('New Patient', CONCAT('080', i), 30, 'Test City');
        SET i = i + 1;
    END WHILE;
    SET end_time = CURRENT_TIMESTAMP(6);
    SELECT TIMEDIFF(end_time, start_time) AS Execution_Time;
END //
DELIMITER ;

CALL TestInsertPerformance();