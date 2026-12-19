USE library_lab;

-- Test an existing book
CALL e12_book_lookup(101);

-- Test a missing book
CALL e12_book_lookup(999);

-- Verify total books and stock
SELECT COUNT(*) AS total_titles,
       SUM(stock) AS total_copies
FROM books;
