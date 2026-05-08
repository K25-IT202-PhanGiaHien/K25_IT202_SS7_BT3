-- EXISTS dùng cơ chế "short-circuit": chỉ cần tìm thấy 1 bản ghi phù hợp là dừng ngay.
-- Với dữ liệu lớn (5 triệu học viên), NOT EXISTS hiệu quả hơn vì không cần duyệt hết toàn bộ tập kết quả.
-- Do đó, trong trường hợp này, cách của bạn B tối ưu hơn về hiệu năng.

SELECT s.email
FROM Students s
WHERE NOT EXISTS (
    SELECT 1
    FROM Payments p
    WHERE p.student_id = s.id
      AND YEAR(p.payment_date) = 2024
);
