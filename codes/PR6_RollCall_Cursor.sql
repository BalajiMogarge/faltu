DROP TABLE IF EXISTS O_RollCall;
DROP TABLE IF EXISTS N_RollCall;

CREATE TABLE O_RollCall (
    Roll_No INT PRIMARY KEY,
    Name VARCHAR(50)
);

INSERT INTO O_RollCall VALUES
(1, 'Amit'),
(2, 'Rahul'),
(3, 'Priya');

CREATE TABLE N_RollCall (
    Roll_No INT PRIMARY KEY,
    Name VARCHAR(50)
);

INSERT INTO N_RollCall VALUES
(2, 'Rahul'),
(3, 'Priya'),
(4, 'Sneha'),
(5, 'Neha');

DROP PROCEDURE IF EXISTS Merge_RollCall;

DELIMITER //

CREATE PROCEDURE Merge_RollCall()
BEGIN
    DECLARE v_Roll_No INT;
    DECLARE v_Name VARCHAR(50);
    DECLARE done INT DEFAULT 0;

    DECLARE cur CURSOR FOR
    SELECT Roll_No, Name FROM N_RollCall;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN cur;

    read_loop: LOOP
        FETCH cur INTO v_Roll_No, v_Name;
        IF done = 1 THEN
            LEAVE read_loop;
        END IF;

        IF NOT EXISTS (
            SELECT 1
            FROM O_RollCall
            WHERE Roll_No = v_Roll_No
        ) THEN
            INSERT INTO O_RollCall
            VALUES (v_Roll_No, v_Name);
        END IF;
    END LOOP;

    CLOSE cur;
END //

DELIMITER ;

CALL Merge_RollCall();

SELECT * FROM O_RollCall;
