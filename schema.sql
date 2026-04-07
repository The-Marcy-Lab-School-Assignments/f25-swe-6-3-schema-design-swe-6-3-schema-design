-- schema.sql
-- Schema Design Assignment
--
-- Scenario chosen: B. Library System
--
-- Instructions:
--   1. Write \c to connect to your database.
--   2. Write DROP TABLE IF EXISTS statements in reverse dependency order.
--   3. Write CREATE TABLE statements in dependency order (parent tables first).
--      Use REFERENCES other_table(other_table_id) for every foreign key.
--      Use UNIQUE (col1, col2) on your association table's two foreign key columns.
--   4. Seed each table with at least 3 rows of realistic data.
--   5. Run: psql -f schema.sql  (Mac) or  sudo -u postgres psql -f schema.sql  (WSL)
--      Run it a second time to confirm it runs cleanly.

-- ============================================================
-- Step 1: Connect to your database
-- ============================================================

\c library_db;

-- ============================================================
-- Step 2: Drop tables in reverse dependency order
-- (most dependent first, so foreign key constraints aren't violated)
-- ============================================================

DROP TABLE IF EXISTS checkouts;
DROP TABLE IF EXISTS books_authors;
DROP TABLE IF EXISTS patrons;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS authors;

-- ============================================================
-- Step 3: Create tables in dependency order
-- (parent tables first, then tables that reference them)
-- ============================================================

CREATE TABLE authors (
  author_id SERIAL PRIMARY KEY,
  name TEXT NOT NULL
);

CREATE TABLE books (
  book_id SERIAL PRIMARY KEY,
  title TEXT NOT NULL
);

CREATE TABLE patrons (
  patron_id SERIAL PRIMARY KEY,
  name TEXT NOT NULL
);

CREATE TABLE books_authors (
  books_authors_id SERIAL PRIMARY KEY,
  book_id INT REFERENCES books(book_id),
  author_id INT REFERENCES authors(author_id),
  UNIQUE (book_id, author_id)
);

CREATE TABLE checkouts (
  checkout_id SERIAL PRIMARY KEY,
  patron_id INT REFERENCES patrons(patron_id),
  book_id INT REFERENCES books(book_id),
  checkout_date DATE
);

-- ============================================================
-- Step 4: Seed each table with at least 3 rows
-- ============================================================

INSERT INTO authors (name) VALUES
('J.K. Rowling'),
('George Orwell'),
('J.R.R. Tolkien');

INSERT INTO books (title) VALUES
('Harry Potter'),
('1984'),
('The Hobbit');

INSERT INTO patrons (name) VALUES
('Sadia'),
('Alex'),
('Jordan');

INSERT INTO books_authors (book_id, author_id) VALUES
(1,1),
(2,2),
(3,3);

INSERT INTO checkouts (patron_id, book_id, checkout_date) VALUES
(1,1,'2026-04-01'),
(2,2,'2026-04-02'),
(3,3,'2026-04-03');