-- 1. Cầu trúc bằng Giỏ hàng (Tạm thời)
CREATE TABLE CART_ITEMS (
	CartItemID INT PRIMARY KEY AUTO_INCREMENT,
	UserID INT, -- ID của người mua hàng
	ProductID INT, -- ID sản phảm
	Quantity INT, -- Số lượng
	AddedDate DATETIME DEFAULT (CURRENT_DATE)
);

-- TÍNH NĂNG 1: ADD TO CART (Thêm vào giỏ hàng - Xử lý bẫy trùng lặp sản phẩm)

INSERT INTO CART_ITEMS (UserID, ProductID, Quantity)
VALUES (10, 555, 2)
ON DUPLICATE KEY UPDATE Quantity = Quantity + 2;

-- TÍNH NĂNG 2: VIEW CART (Xem giỏ hàng)

SELECT 
    CartItemID,
    ProductID,
    Quantity,
    AddedDate
FROM CART_ITEMS
WHERE UserID = 10
ORDER BY AddedDate DESC; -- Hiển thị món mới thêm lên trên cùng

-- TÍNH NĂNG 3: UPDATE QUANTITY (Cập nhật số lượng - Xử lý bẫy số âm)

UPDATE CART_ITEMS
-- Dùng hàm CASE để chặn đứng số âm. Nếu gõ < 1, tự động ép về 1.
SET Quantity = CASE 
                  WHEN 5 > 0 THEN 5 -- Thay số 5 bằng biến số lượng khách truyền vào
                  ELSE 1 
               END
WHERE UserID = 10 
  AND ProductID = 555;

-- TÍNH NĂNG 4: REMOVE ITEM (Xóa khỏi giỏ hàng)

DELETE FROM CART_ITEMS
WHERE UserID = 10 
  AND ProductID = 555;