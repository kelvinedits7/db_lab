USE library_lab;

DELIMITER //

CREATE PROCEDURE e12_find_book(IN p_book_id INT)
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