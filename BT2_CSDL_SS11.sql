-- Tao database
create database b2;
use b2;

-- Tao bang
create table Inventory (
    item_id INT PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0 check(stock_quantity>0)
);
-- Chen du lieu
insert into Inventory (item_id, item_name, stock_quantity) values
(10, 'Khau trang y te N95', 1000),
(11, 'Gang tay vo trung', 500),
(12, 'Dung dich sat khuan', 200);

-- Tao procedure loi
DELIMITER //
CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    UPDATE Inventory
    SET stock_quantity = stock_quantity + p_quantity
    WHERE item_id = p_item_id;
END //
DELIMITER ;

-- Doan loi
CALL AddInventory(10, -500);
-- Giai thich 
-- Do hệ thống không kiểm tra tính hợp lệ của tham số đầu vào, khi cộng một số âm 
-- (ví dụ: 1000 + (-500)), về mặt toán học nó trở thành phép trừ, khiến tồn kho bị giảm đi một cách vô lý.

-- Xoa doan cu
DROP PROCEDURE IF EXISTS AddInventory;
-- Tao moi
DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    -- Kiểm tra quy tắc hệ thống: Số lượng nhập phải lớn hơn 0
    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    ELSE
        SELECT 'Lỗi: Số lượng nhập kho phải lớn hơn 0!' AS Error_Message;
    END IF;
END //

DELIMITER ;

-- Test 
CALL AddInventory(10, 200); 
SELECT * FROM Inventory WHERE item_id = 10;
