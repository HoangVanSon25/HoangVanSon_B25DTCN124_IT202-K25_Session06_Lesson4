-- nếu không dùng where để lọc ngay từ đầu thi nó sẽ gây ra ngốn ram và khiến nó bị phình ra 
-- việc này khi ta nhóm hết vào rồi bắt đầu mới sử dụng having thì lúc này nó sẽ làm việc cùng lúc 2 nhiệm vụ khiens cpu xử lý cùng 1 lúc hàng triệu dữ liệu khiến nó bị ngen và quá tải

-- còn khi chia ra và sử dụng where việc lọc ra các ddieuf kiện không cần thiết trước khiến ram chạy nhẹ hơn sau đó ta mới nhóm thì lúc này having sẽ có ít dữ liệu để nó
-- lọc sau khi đã nhóm hơn 

-- giống như việc chạy dealline mình làm 1 cái dự án nào đó việc chia nhỏ từng ngày ra sẽ nhẹ nhàng hơn so với kiểu nước đén chân mới nhảy 
-- lúc đó đầu nó quá tải không load đ và tạch và 3tr học lại...

-- code hoàn chỉnh 
SELECT 
    hotel_id
FROM 
    Bookings
WHERE 
    status = 'COMPLETED'
GROUP BY 
    hotel_id
HAVING 
    COUNT(booking_id) >= 50 
    AND AVG(total_price) > 3000000;