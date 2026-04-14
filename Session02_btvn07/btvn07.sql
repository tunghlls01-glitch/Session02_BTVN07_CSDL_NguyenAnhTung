CREATE DATABASE Btth;
USE Btth;
-- thao tác 1
CREATE TABLE book (
	bookId INT PRIMARY KEY,
    bookName VARCHAR(200) NOT NULL,
    quantity INT CHECK ( quantity > 0),
    price DECIMAL(10, 2) DEFAULT '5000'
);
-- thao tac 2
ALTER TABLE book 
ADD bookDate DATE;
-- thao tac 3
CREATE TABLE borrow_books(
	borrowId INT PRIMARY KEY,
    bookId INT,
    borrowDate DATE DEFAULT (CURRENT_DATE),
    FOREIGN KEY (bookId) REFERENCES book(bookId)
);


