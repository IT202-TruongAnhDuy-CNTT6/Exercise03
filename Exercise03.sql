CREATE DATABASE bt03;
USE bt03;

CREATE TABLE authors (
	id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    birth_year INT,
    nationality VARCHAR(50)
);
CREATE TABLE books (
	id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(150) NOT NULL,
    category VARCHAR(200),
    author_id INT,
    price DECIMAL(10, 2) NOT NULL DEFAULT 0 CHECK(price > 0),
    publish_year INT,
    FOREIGN KEY (author_id) REFERENCES authors(id)
);
CREATE TABLE customers (
	id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    phone VARCHAR(50) UNIQUE,
    registration_date DATE DEFAULT(CURRENT_DATE)
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Agatha Christie', 1890, 'Anh'),
('Dale Carnegie', 1888, 'Mỹ');
INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Mắt Biếc', 'Văn học', 1, 50000, 1990),
('Cho Tôi Xin Một Vé Đi Tuổi Thơ', 'Văn học', 1, 60000, 2008),
('Án Mạng Trên Chuyến Tàu Tốc Hành Phương Đông', 'Trinh thám', 2, 120000, 1934),
('Vụ Án Mạng Ở Nhà Khách Styles', 'Trinh thám', 2, 90000, 1920),
('Cái Chết Trên Sông Nile', 'Trinh thám', 2, 110000, 1937),
('Đắc Nhân Tâm', 'Kỹ năng', 3, 90000, 1936),
('Quẳng Gánh Lo Đi Và Vui Sống', 'Kỹ năng', 3, 85000, 1948),
('Nghệ Thuật Giao Tiếp', 'Kỹ năng', 3, 95000, 1950),
('Lập Trình Python Hiện Đại', 'Công nghệ', 3, 150000, 2021),
('Kỹ Năng Làm Việc Từ Xa', 'Kỹ năng', 3, 120000, 2022);
INSERT INTO customers (full_name, email, phone) VALUES
('Trần Văn A', 'a@gmail.com', '0900000001'),
('Lê Thị B', 'b@yahoo.com', '0900000002'),
('Phạm Văn C', 'c@gmail.com', '0900000003'),
('Nguyễn Thị D', 'd@outlook.com', '0900000004'),
('Hoàng Văn E', 'e@gmail.com', '0900000005');

SELECT category, price
FROM books
WHERE category = 'Trinh thám' AND price < 100000;

SELECT *
FROM customers
WHERE email LIKE '%@gmail.com';

SELECT *
FROM books
ORDER BY price DESC
LIMIT 3;

SET SQL_SAFE_UPDATES = 0;
UPDATE books
SET price = price * 0.9
WHERE publish_year < 2020;
SET SQL_SAFE_UPDATES = 1;