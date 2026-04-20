create database bai4ss5;
use bai4ss5;

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_name VARCHAR(255),
    restaurant_name VARCHAR(255),
    status VARCHAR(50),         
    failure_reason VARCHAR(50), 
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO orders (customer_name, restaurant_name, status, failure_reason, created_at) VALUES
('Nguyễn A', 'Nhà hàng A', 'FAILED', 'KHACH_HUY', '2026-04-20 10:00:00'),
('Trần B', 'Quán ăn B', 'FAILED', 'QUAN_DONG_CUA', '2026-04-20 10:05:00'),
('Lê C', 'Nhà hàng C', 'FAILED', 'KHONG_CO_TAI_XE', '2026-04-20 10:10:00'),
('Phạm D', 'Quán ăn D', 'FAILED', 'BOM_HANG', '2026-04-20 10:15:00'),
('Hoàng E', 'Nhà hàng E', 'SUCCESS', NULL, '2026-04-20 10:20:00'), 
('Vũ F', 'Quán ăn F', 'FAILED', 'KHACH_HUY', '2026-04-20 10:25:00'),
('Đỗ G', 'Nhà hàng G', 'FAILED', 'KHAC', '2026-04-20 10:30:00'),
('Bùi H', 'Quán ăn H', 'FAILED', 'KHONG_CO_TAI_XE', '2026-04-20 10:35:00'),
('Ngô I', 'Nhà hàng I', 'SUCCESS', NULL, '2026-04-20 10:40:00'),
('Phan J', 'Quán ăn J', 'FAILED', 'BOM_HANG', '2026-04-20 10:45:00');

SELECT order_id, customer_name, failure_reason
FROM orders
WHERE status = 'FAILED'
  AND failure_reason IN ('KHACH_HUY', 'QUAN_DONG_CUA', 'KHONG_CO_TAI_XE', 'BOM_HANG');