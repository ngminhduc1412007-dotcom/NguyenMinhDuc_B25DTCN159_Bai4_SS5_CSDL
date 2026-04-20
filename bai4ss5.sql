-- Giải pháp 1: Sử dụng liên tiếp các toán tử = kết hợp với logic OR
-- Giải pháp 2: Sử dụng toán tử tập hợp IN (...)

-- Bảng so sánh:
/*
------------------------|-----------------------------------|-----------------------------------
Tiêu chí				|		Cách 1						|		Cách 2
------------------------|-----------------------------------|-----------------------------------
Mức độ code sạch		|	Dài, nhiều điều kiện, khó đọc 	|	 Ngắn hơn, rõ ràng hơn 
------------------------|-----------------------------------|-----------------------------------
Khả năng mở rộng		|	Rất khó khi có nhiều giá trị 	|	Thêm giá trị rất dễ 
------------------------|-----------------------------------|-----------------------------------
Hiệu năng biên dịch 	|	Có thể tối ưu nhưng parse dài	|	SQL Engine tối ưu tốt hơn
------------------------|-----------------------------------|-----------------------------------
*/

-- Xử lí backend
/*
Nhận danh sách delivery_failed từ hệ thống
IF delivery_failed IS NULL thì chuyển tới danh sách rỗng
ELSE IF delivery_failed không có dữ liệu thì chuyển tới danh sách rỗng
ELSE thì dùng IN
*/

CREATE TABLE Orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    status VARCHAR(30) NOT NULL,
    delivery_failed VARCHAR(50),
    total_amount DECIMAL(10,2),
    created_at DATETIME NOT NULL
);

INSERT INTO Orders (customer_id, status, delivery_failed, total_amount, created_at) 
VALUES
(101, 'SUCCESS', NULL, 150000, '2025-05-01 10:15:00'),
(102, 'SUCCESS', NULL, 220000, '2025-05-01 10:20:00'),
(103, 'FAILED', 'KHACH_HUY', 180000, '2025-05-01 10:25:00'),
(104, 'FAILED', 'KHACH_HUY', 250000, '2025-05-01 10:30:00'),
(105, 'FAILED', 'QUAN_DONG_CUA', 300000, '2025-05-01 10:35:00'),
(106, 'FAILED', 'QUAN_DONG_CUA', 120000, '2025-05-01 10:40:00'),
(107, 'FAILED', 'KHONG_CO_TAI_XE', 190000, '2025-05-01 10:45:00'),
(108, 'FAILED', 'KHONG_CO_TAI_XE', 210000, '2025-05-01 10:50:00'),
(109, 'FAILED', 'BOM_HANG', 270000, '2025-05-01 10:55:00'),
(110, 'FAILED', 'BOM_HANG', 160000, '2025-05-01 11:00:00'),
(111, 'FAILED', 'LOI_HE_THONG', 200000, '2025-05-01 11:05:00'),
(112, 'FAILED', 'HET_MON', 230000, '2025-05-01 11:10:00'),
(113, 'FAILED', 'KHACH_HUY', 175000, '2025-05-01 11:15:00'),
(114, 'FAILED', 'QUAN_DONG_CUA', 260000, '2025-05-01 11:20:00'),
(115, 'FAILED', 'KHONG_CO_TAI_XE', 310000, '2025-05-01 11:25:00'),
(116, 'FAILED', 'BOM_HANG', 140000, '2025-05-01 11:30:00'),
(117, 'SUCCESS', NULL, 195000, '2025-05-01 11:35:00'),
(118, 'SUCCESS', NULL, 225000, '2025-05-01 11:40:00'),
(119, 'FAILED', 'KHACH_HUY', 205000, '2025-05-01 11:45:00'),
(120, 'FAILED', 'KHONG_CO_TAI_XE', 285000, '2025-05-01 11:50:00');

SELECT order_id, customer_id, status, delivery_failed, created_at
FROM Orders
WHERE delivery_failed IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG')
ORDER BY created_at DESC;