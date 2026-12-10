DROP TABLE IF EXISTS Old_Student;
DROP TABLE IF EXISTS New_Student;

CREATE TABLE Old_Student (
    Student_ID INT PRIMARY KEY,
    Name VARCHAR(50)
);

INSERT INTO Old_Student VALUES
(101, 'Aarav'),
(102, 'Diya'),
(103, 'Rohan');

CREATE TABLE New_Student (
    Student_ID INT PRIMARY KEY,
    Name VARCHAR(50)
);

INSERT INTO New_Student VALUES
(102, 'Diya'),
(103, 'Rohan'),
(104, 'Ishita'),
(105, 'Kabir');

DROP PROCEDURE IF EXISTS Merge_Student;

DELIMITER //

CREATE PROCEDURE Merge_Student()
BEGIN
    DECLARE v_ID INT;
    DECLARE v_Name VARCHAR(50);
    DECLARE done INT DEFAULT 0;

    DECLARE cur CURSOR FOR
    SELECT Student_ID, Name FROM New_Student;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO v_ID, v_Name;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        IF NOT EXISTS (
            SELECT 1
            FROM Old_Student
            WHERE Student_ID = v_ID
        ) THEN
            INSERT INTO Old_Student
            VALUES (v_ID, v_Name);
        END IF;
    END LOOP;

    CLOSE cur;
END //

DELIMITER ;

CALL Merge_Student();

SELECT * FROM Old_Student;
