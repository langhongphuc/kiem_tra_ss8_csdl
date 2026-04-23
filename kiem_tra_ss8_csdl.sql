create database kiem_tra_ss8;

USE kiem_tra_ss8;

CREATE TABLE Categoty (
	category_id INT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,
    description VARCHAR(255)
);

CREATE TABLE Book (
	book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(150) NOT NULL,
    status INT DEFAULT 1,
    publish_date DATE,
    price DECIMAL(10, 2),
    category_id INT,
    foreign key (category_id) references Categoty(category_id)
);

CREATE TABLE BookOrder (
	order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    order_date DATE DEFAULT (CURRENT_DATE),
    delivery_date DATE,
    book_id INT,
    foreign key (book_id) references Book(book_id)
    ON DELETE CASCADE
);

ALTER TABLE Book
ADD  author_name VARCHAR(100) NOT NULL;

-- ALTER TABLE BookOrder;

INSERT INTO Category (category_name, description) VALUES
('IT & Tech', 'Sách lập trình'),
('Business', 'Sách kinh doanh'),
('Novel', 'Tiểu thuyết');

insert INTO Book (book_id, title, status, publish_date, price, category_id) VALUES
('Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C.Martin'),
('Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
('JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
('Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');

insert INTO BookOrder (order_id, customer_name, book_id, order_date, delivery_date) VALUES
(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
(103, 'Le Hoang Yen', 4, '2025-03-12', NULL);

-- 2. Cập nhật dữ liệu
UPDATE Category
SET price = price +  50000
where category_id = 1;

UPDATE BookOrder
SET delivery_date = '2025-12-31'
WHERE delivery_date IS NULL;

-- 3. Xóa dữ liệu
DELETE FROM BookOrder
WHERE order_date < '2025-02-01';

-- Câu 4: Truy vấn dữ liệu nâng cao 
-- CASE & AS
SELECT title AS 'Tiêu đề', 
	   author_name AS 'Tên tác giả', 
       status AS 'Trạng thái',
		   CASE
				WHEN status = 1 THEN 'Còn hàng'
                WHEN status = 0 THEN 'Hết hàng'
                ELSE 'Không xác định'
			END AS 'Trạng thái sách'
FROM Book;

-- Hàm hệ thống
SELECT
	upper(title) as upper_title,
    year(current_date()) - year(publish_date) AS book_publication
FROM Book;

-- INNER JOIN: Hiển thị title, price và category_name của từng cuốn sách.
SELECT b.title, b.price, c.category_name
FROM Book b
inner join Category c
ON b.category_id = c.category_id;

-- ORDER BY & LIMIT: Lấy thông tin 2 cuốn sách có giá (price) cao nhất, sắp xếp giảm dần
SELECT *
FROM Book
order by price DESC
LIMIT 2;

-- GROUP BY & HAVING: Thống kê số lượng sách theo từng thể loại, chỉ hiển thị thể loại có từ 2 cuốn sách trở lên.
SELECT category_id, COUNT(*) AS total_products
FROM Book
GROUP BY category_id
HAVING COUNT(*) >= 2;

-- Scalar Subquery: Tìm những cuốn sách có giá cao hơn mức giá trung bình của toàn bộ cửa hàng.
SELECT *
FROM Book
WHERE price > (
    SELECT AVG(price) FROM Book
);