-- Vấn đề nằm ở đây:
-- Trong logic toán học của SQL, bất kỳ phép so sánh nào với NULL đều trả về kết quả là UNKNOWN.
-- Một chuỗi các phép AND mà chỉ cần có một mắt xích là UNKNOWN, thì kết quả cuối cùng của cả biểu thức đó sẽ là FALSE hoặc UNKNOWN.
-- Vì điều kiện WHERE chỉ cho phép những dòng có kết quả TRUE đi qua, nên khi gặp NULL, toàn bộ các dòng (kể cả những dòng hợp lệ) đều bị loại bỏ. Kết quả: 0 dòng dữ liệu.
-- Để NOT IN có thể sống sót trước dữ liệu bẩn, bạn phải đảm bảo tập hợp trả về từ Subquery tuyệt đối không được chứa NULL.
-- Mệnh đề cần vá: Bạn phải thêm điều kiện IS NOT NULL vào ngay trong Subquery để loại bỏ các dòng rác trước khi đưa chúng vào danh sách so sánh.

SELECT * FROM Courses
WHERE id NOT IN (
    SELECT course_id 
    FROM Enrollments 
    WHERE course_id IS NOT NULL -- Loại bỏ giá trị Unknown
);