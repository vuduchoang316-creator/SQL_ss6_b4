-- trường hợp một ta không sử dụng where từ trước mà  group luôn rồi having điều này khiến dữ liệu bị gòi bó , giamr hiệu xuất trong khi lọc chỉ một cái thì phải học cả dữ liệu không cần thiêts 
-- cách 2 là ta dùng where lọc trước ra cac status = 'COMPLETED' rồi sau đó group by theo hotel_id sau đó having để kiểm tra các điều kiện còn lại bằng hàm tổng hợp . Từ  đây ra chỉ cần gom nhóm các giá trị đã được sau khi where và bước lọc bằng having tiếp theo sẽ nhanh hơn 

SELECT hotel_id , AVG(total_price) as AVG_price,status
FROM Bookings
WHERE status = 'COMPLETED'
GROUP BY hotel_id
having count(status = 'COMPLETED') >= 50 and AVG(total_price) > 300000;