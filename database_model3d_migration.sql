-- =====================================================
-- GIAI ĐOẠN 2 & 5: Bổ sung cột model_3d vào bảng products
-- & Gắn mô hình 3D thực tế cho các thiết bị flagship
-- =====================================================

-- 1. Kiểm tra và thêm cột model_3d nếu chưa tồn tại
ALTER TABLE products 
ADD COLUMN IF NOT EXISTS model_3d VARCHAR(500) NULL DEFAULT NULL 
COMMENT 'ID mô hình Sketchfab (ví dụ: b8e0ddc69a7c4f4a8647cce303ffad3b) hoặc URL nhúng iframe';

-- =====================================================
-- 2. GẮN MÔ HÌNH 3D THỰC TẾ CHO CÁC SẢN PHẨM HÀNG ĐẦU
-- =====================================================

-- 2.1. Apple iPhone 16 Pro Max / iPhone 16 Series
UPDATE products 
SET model_3d = 'b8e0ddc69a7c4f4a8647cce303ffad3b' 
WHERE id = 28 OR name LIKE '%iPhone 16%' OR name LIKE '%16 Pro%';

-- 2.2. Apple iPhone 14 Pro Max / iPhone 15 Pro
UPDATE products 
SET model_3d = '28a9561ee6a147e4b95ddde0a85aa2d5' 
WHERE name LIKE '%iPhone 14%' OR name LIKE '%iPhone 15%';

-- 2.3. Samsung Galaxy S24 Ultra / S25 Ultra / S26 Ultra
UPDATE products 
SET model_3d = '9c1488c03c584488b39414e25a2df463' 
WHERE id IN (14, 26) OR name LIKE '%Galaxy S24%' OR name LIKE '%Galaxy S25%' OR name LIKE '%Galaxy S26%';

-- 2.4. Samsung Galaxy Z Fold (Màn hình gập)
UPDATE products 
SET model_3d = 'd1dfd9a5b3a44d2d854cebb3d944c688' 
WHERE id IN (19, 27) OR name LIKE '%Galaxy Z Fold%' OR name LIKE '%Z Fold%';

-- 2.5. Apple MacBook Pro / MacBook Air
UPDATE products 
SET model_3d = '2be2792622744365b267ca08eec93145' 
WHERE id = 29 OR name LIKE '%MacBook%';

-- 2.6. Apple iPad Pro M4 (Màn hình OLED siêu mỏng)
UPDATE products 
SET model_3d = 'f52e50529d8a43f888f4b010636cf408' 
WHERE id = 32 OR name LIKE '%iPad Pro%' OR name LIKE '%iPad%';

-- 2.7. Apple AirPods Pro 2 (USB-C)
UPDATE products 
SET model_3d = 'a1e1fc08c4bc47d3989c7201b1eb3288' 
WHERE id = 34 OR name LIKE '%AirPods%';

-- 2.8. Apple Watch Ultra / Series 10
UPDATE products 
SET model_3d = '69661b181db84ea68b9dbf8b89417dc4' 
WHERE id = 37 OR name LIKE '%Apple Watch%' OR name LIKE '%Watch%';

-- =====================================================
-- 3. TRUY VẤN KIỂM TRA KẾT QUẢ GẮN MÔ HÌNH 3D
-- =====================================================
SELECT id, name, brand, model_3d 
FROM products 
WHERE model_3d IS NOT NULL;
