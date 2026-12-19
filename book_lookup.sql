-- Experiment 12
-- Updated version: Book lookup procedure
USE library_lab;

DROP PROCEDURE IF EXISTS e12_book_lookup;

DELIMITER //

CREATE PROCEDURE e12_book_lookup(IN p_book_id INT)
BEGIN
    IF EXISTS (
        SELECT 1
        FROM books
        WHERE book_id = p_book_id
    ) THEN
        SELECT book_id, title, price, stock
        FROM books
        WHERE book_id = p_book_id;
    ELSE
        SELECT 'Book not found' AS message;
    END IF;
END //

DELIMITER ;
