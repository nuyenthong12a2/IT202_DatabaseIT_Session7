--...
    -- HAVING SUM(amount) > 10000000
); -- <--- SAI Ở ĐÂY
-- Sau dấu đóng ngoặc ), bạn đã kết thúc câu lệnh bằng dấu ; mà không đặt tên cho khối lệnh nằm trong ngoặc. MySQL sẽ không biết gọi cái bảng vừa được tính toán xong đó là gì, dẫn đến lỗi: "Every derived table must have its own alias"

-- Thực thi sủa lỗi , tạo bảng và dữ liệu mẫu 

CREATE TABLE Payments (
payment_id INT PRIMARY KEY AUTO_INCREMENT,
student_id INT NOT NULL,
amount DECIMAL(15,2) CHECK (amount>0),
payment_date DATE
);


INSERT INTO Payments (student_id,amount,payment_date) 
VALUES 
(1,6000000000,'2026-05-01'),
(1,50000000,'2026-05-02'),
(2,10000000,'2026-05-03'),
(3,200000,'2026-05-04');

select * from Payments 

-- Câu lệnh SQL đúng chuẩn 

SELECT SUM(total_spent) AS Doanh_Thu_Vip
FROM (
    SELECT student_id, SUM(amount) AS total_spent
    FROM Payments
    GROUP BY student_id
    HAVING SUM(amount) > 10000000
) AS VIP_Table;



