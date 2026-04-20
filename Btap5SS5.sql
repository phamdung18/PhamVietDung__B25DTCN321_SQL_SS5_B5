-- Giải pháp kiến trúc
/*
Để rẽ nhánh logic ngay trong câu truy vấn và tạo ra một cột ảo Xep_Hang, công cụ chuẩn trong SQL là CASE WHEN.
CASE cho phép kiểm tra điều kiện
WHEN ... THEN ... để gán giá trị tương ứng
ELSE cho trường hợp còn lại
*/

-- Xử lý dữ liệu NULL 
/*
Phân loại rõ ràng
Nếu total_orders IS NULL → gán nhãn riêng (ví dụ: 'Mới')
*/

SELECT 
    user_name AS Ten_Khach_Hang,
    CASE
        WHEN total_orders IS NULL THEN 'Mới'
        WHEN total_orders > 500 THEN 'Kim Cương'
        WHEN total_orders BETWEEN 100 AND 500 THEN 'Vàng'
        ELSE 'Bạc'
    END AS Xep_Hang
FROM Users;