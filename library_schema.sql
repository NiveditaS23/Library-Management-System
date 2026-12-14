-- =========================================================
-- Library Management System - Schema
-- =========================================================

CREATE TABLE IF NOT EXISTS Books (
    book_id INTEGER PRIMARY KEY AUTOINCREMENT,
    book_name TEXT NOT NULL,
    author TEXT NOT NULL,
    tot_copies INTEGER NOT NULL CHECK (tot_copies >= 0),
    remaining_copies INTEGER NOT NULL
        CHECK (remaining_copies >= 0
        AND remaining_copies <= tot_copies)
);

CREATE TABLE IF NOT EXISTS Customer (
    cust_id INTEGER PRIMARY KEY AUTOINCREMENT,
    cust_name TEXT NOT NULL,
    fees_owed REAL NOT NULL DEFAULT 0
        CHECK (fees_paid >= 0)
);

CREATE TABLE IF NOT EXISTS IssuedBooks (
    issue_id INTEGER PRIMARY KEY AUTOINCREMENT,
    cust_id INTEGER NOT NULL,
    book_id INTEGER NOT NULL,
    issue_date TEXT NOT NULL,
    return_date TEXT,
    FOREIGN KEY (cust_id) REFERENCES Customer(cust_id),
    FOREIGN KEY (book_id) REFERENCES Books(book_id),
    CHECK (return_date IS NULL OR return_date >= issue_date)
);
