DROP TABLE IF EXISTS Bookings;
DROP TABLE IF EXISTS Restaurants;

CREATE TABLE Restaurants (
    id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_name VARCHAR(255) NOT NULL,
    city VARCHAR(100),
    created_at DATE 
);

CREATE TABLE Bookings (
    id INT PRIMARY KEY AUTO_INCREMENT,
    restaurant_id INT,
    total_price DECIMAL(15, 2),
    status ENUM('COMPLETED', 'CANCELLED', 'PENDING'),
    city VARCHAR(100),
    FOREIGN KEY (restaurant_id) REFERENCES Restaurants(id)
);

INSERT INTO Restaurants (restaurant_name, city, created_at) VALUES 
('Phở Thìn', 'Hà Nội', '2024-01-01'),
('Bún Chả Sinh Từ', 'Hà Nội', '2024-02-15'),
('Cơm Tấm Cali', 'TP.HCM', '2024-03-10'),
('Bánh Mì Huỳnh Hoa', 'TP.HCM', '2024-04-05'),
('Hải Sản Năm Đảnh', 'Đà Nẵng', '2024-04-18'),
('The Deck Saigon', 'TP.HCM', '2024-04-10'),
('Ngon Villa', 'Đà Nẵng', '2024-04-15'),    
('Hải Sản Năm Đảnh', 'Đà Nẵng', '2024-04-18'); 

INSERT INTO Bookings (restaurant_id, total_price, status, city) VALUES 
(1, 450000.00, 'COMPLETED', 'Hà Nội'),
(1, 320000.00, 'COMPLETED', 'Hà Nội'),
(2, 550000.00, 'COMPLETED', 'Hà Nội'),
(2, 120000.00, 'CANCELLED', 'Hà Nội'),
(3, 1200000.00, 'COMPLETED', 'Hà Nội'),
(4, 850000.00, 'COMPLETED', 'TP.HCM'),
(4, 400000.00, 'PENDING', 'TP.HCM'),
(5, 250000.00, 'COMPLETED', 'TP.HCM'),
(6, 3500000.00, 'COMPLETED', 'TP.HCM'),	
(7, 200000.00, 'COMPLETED', 'Đà Nẵng'),
(8, 1500000.00, 'COMPLETED', 'Đà Nẵng');

SELECT * FROM Restaurants;
SELECT * FROM Bookings;

SELECT city, SUM(total_price) AS revenue
FROM Bookings
WHERE status = 'COMPLETED'             
GROUP BY city                          
HAVING revenue > 0              
ORDER BY revenue DESC;          