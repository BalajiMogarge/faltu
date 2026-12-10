CREATE TABLE IF NOT EXISTS Borrower (
    Roll_no INT,
    Name VARCHAR(50),
    Date_of_Issue DATE,
    Name_of_Book VARCHAR(100),
    Status CHAR(1)
);

CREATE TABLE IF NOT EXISTS Fine (
    Roll_no INT,
    Date DATE,
    Amt INT
);

TRUNCATE TABLE Borrower;
TRUNCATE TABLE Fine;

INSERT INTO Borrower VALUES
(101, 'Rahul', '2026-08-01', 'DBMS', 'I'),
(102, 'Amit', '2026-08-20', 'Java', 'I'),
(103, 'Priya', '2026-08-25', 'Python', 'I');

DROP PROCEDURE IF EXISTS ReturnBook;

DELIMITER //

CREATE PROCEDURE ReturnBook(
    IN p_roll_no INT,
    IN p_book_name VARCHAR(100)
)
BEGIN
    DECLARE v_issue_date DATE;
    DECLARE v_days INT;
    DECLARE v_fine INT DEFAULT 0;
    DECLARE v_status CHAR(1);

    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Error occurred while processing the book.' AS Message;
    END;

    START TRANSACTION;

    SELECT Date_of_Issue, Status
    INTO v_issue_date, v_status
    FROM Borrower
    WHERE Roll_no = p_roll_no
    AND Name_of_Book = p_book_name;

    IF v_status = 'I' THEN
        SET v_days = DATEDIFF(CURDATE(), v_issue_date);

        IF v_days <= 15 THEN
            SET v_fine = 0;
        ELSEIF v_days <= 30 THEN
            SET v_fine = (v_days - 15) * 5;
        ELSE
            SET v_fine = (15 * 5) + ((v_days - 30) * 50);
        END IF;

        UPDATE Borrower
        SET Status = 'R'
        WHERE Roll_no = p_roll_no
        AND Name_of_Book = p_book_name;

        IF v_fine > 0 THEN
            INSERT INTO Fine(Roll_no, Date, Amt)
            VALUES(p_roll_no, CURDATE(), v_fine);
        END IF;

        COMMIT;

        SELECT
            p_roll_no AS Roll_No,
            p_book_name AS Book_Name,
            v_days AS Days,
            v_fine AS Fine_Amount,
            'Book Returned Successfully' AS Message;
    ELSE
        ROLLBACK;
        SELECT 'Book is already returned.' AS Message;
    END IF;
END //

DELIMITER ;

CALL ReturnBook(101, 'DBMS');
CALL ReturnBook(102, 'Java');

SELECT * FROM Borrower;
SELECT * FROM Fine;
