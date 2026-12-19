USE library_lab;

DROP PROCEDURE IF EXISTS e12_book_stock_summary;

DELIMITER //

CREATE PROCEDURE e12_book_stock_summary()
BEGIN
    DECLARE v_done INT DEFAULT 0;
    DECLARE v_book_id INT;
    DECLARE v_stock INT;
    DECLARE v_titles INT DEFAULT 0;
    DECLARE v_total_stock INT DEFAULT 0;

    DECLARE book_cursor CURSOR FOR
        SELECT book_id, stock FROM books;

    DECLARE CONTINUE HANDLER FOR NOT FOUND SET v_done = 1;

    OPEN book_cursor;

    read_loop: LOOP
        FETCH book_cursor INTO v_book_id, v_stock;

        IF v_done = 1 THEN
            LEAVE read_loop;
        END IF;

        SET v_titles = v_titles + 1;
        SET v_total_stock = v_total_stock + v_stock;
    END LOOP;

    CLOSE book_cursor;

    SELECT v_titles AS total_titles,
           v_total_stock AS total_copies;
END //

DELIMITER ;
