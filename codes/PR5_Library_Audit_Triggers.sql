DROP TABLE IF EXISTS Library_Audit;
DROP TABLE IF EXISTS Library;

CREATE TABLE Library (
    Book_ID INT PRIMARY KEY,
    Book_Name VARCHAR(100),
    Author VARCHAR(100),
    Price DECIMAL(10,2)
);

CREATE TABLE Library_Audit (
    Book_ID INT,
    Book_Name VARCHAR(100),
    Author VARCHAR(100),
    Price DECIMAL(10,2),
    Operation VARCHAR(20),
    Audit_Date DATETIME
);

DELIMITER //

CREATE TRIGGER Before_Update
BEFORE UPDATE ON Library
FOR EACH ROW
BEGIN
    INSERT INTO Library_Audit
    VALUES (
        OLD.Book_ID,
        OLD.Book_Name,
        OLD.Author,
        OLD.Price,
        'UPDATE',
        NOW()
    );
END //

CREATE TRIGGER Before_Delete
BEFORE DELETE ON Library
FOR EACH ROW
BEGIN
    INSERT INTO Library_Audit
    VALUES (
        OLD.Book_ID,
        OLD.Book_Name,
        OLD.Author,
        OLD.Price,
        'DELETE',
        NOW()
    );
END //

DELIMITER ;

INSERT INTO Library VALUES
(1, 'DBMS', 'Korth', 500.00),
(2, 'Java', 'Herbert Schildt', 600.00);

UPDATE Library
SET Price = 700.00
WHERE Book_ID = 1;

DELETE FROM Library
WHERE Book_ID = 2;

SELECT * FROM Library;
SELECT * FROM Library_Audit;
