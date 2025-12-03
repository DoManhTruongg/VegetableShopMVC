USE vegetableshop;

-- Roles
INSERT INTO roles (name, description) VALUES
('ADMIN', 'Quản trị hệ thống'),
('USER', 'Khách hàng thông thường');

-- Users
INSERT INTO `users` (`full_name`, `avatar`, `email`, `password`, `address`, `phone`, `role_id`)
VALUES
('Quản trị viên', '1759978973312-ảnh.png', 'admin@gmail.com',
 '$2a$10$FsswNLBYi7L6j7k4Z3fB3OUaXkQqCuG5P1Fpjq7ii/gWfJBqeh3We',
 'Hà Nội', '0909000000', 1),

('Đỗ Mạnh Trường', '1759979009749-anh.jpg', 'user@gmail.com',
 '$2a$10$7aG53NTkpGkklD7gs0UnjOhCqD.qeJVo9OsSLM3ibapBy/lMDRvcW',
 'Hà Nam', '0909000001', 2);

-- categories

INSERT INTO categories (id, name, description) VALUES
(1, 'Trái cây tươi', 'Các loại trái cây tươi ngon, mọng nước, tốt cho sức khỏe.'),
(2, 'Rau củ', 'Rau củ sạch, tươi mới mỗi ngày từ nông trại.'),
(3, 'Gà và Thịt', 'Các loại thịt và hải sản tươi, đảm bảo chất lượng.'),
(4, 'Sữa và Nước', 'Sữa, nước giải khát và đồ uống dinh dưỡng.'),
(5, 'Sữa chua và Kem', 'Sản phẩm sữa chua, kem và các món tráng miệng lạnh.'),
(6, 'Bánh mì & Bột', 'Các loại bánh, nguyên liệu làm bánh và ngũ cốc.'),
(7, 'Nấu ăn & Gia vị', 'Nguyên liệu, dầu ăn và gia vị cho mọi món ngon.');
  

-- Bảng PRODUCTS

INSERT INTO products (name, avatar, cost_price, price, quantity, status, short_desc, detail_desc, category_id) VALUES
('Táo xanh', '1760331928678-Apple.png', 190000, 120000, 150, 1,
 'Táo xanh giòn ngọt, tươi mát.',
 'Táo xanh được tuyển chọn từ những nông trại chất lượng cao, vỏ bóng, thịt giòn và vị ngọt thanh mát. Giàu vitamin C và chất xơ, giúp tăng cường sức khỏe và làm đẹp da.',
 1),

('Táo ta ngọt', '1760331962405-apples-table.png', 195000, 130000, 200, 1,
 'Táo ta ngọt thơm tự nhiên.',
 'Những trái táo được chọn lọc kỹ lưỡng, hương vị ngọt dịu và giòn tan trong miệng. Rất thích hợp làm món tráng miệng hoặc ép nước giải khát.', 
 1),

('Cam tươi mọng nước', '1760331970557-Orange.png', 200000, 140000, 180, 1,
 'Cam tươi chua ngọt, bổ dưỡng.',
 'Cam tươi chứa nhiều vitamin C, giúp tăng đề kháng, hỗ trợ tiêu hóa và làm đẹp da. Mỗi múi cam căng mọng là nguồn năng lượng thiên nhiên tuyệt vời cho ngày mới.',
 1),

('Ngô ngọt tươi', '1760331984528-Maize.png', 1000000, 80000, 100, 1,
 'Ngô vàng tươi, vị ngọt tự nhiên.',
 'Ngô tươi mới thu hoạch, hạt vàng óng, mềm dẻo và ngọt thanh. Rất thích hợp cho các món luộc, nướng hoặc làm nguyên liệu trong món salad và súp.',
 2),

('Cà tím tươi', '1760807776153-Eggplant', 105000, 70000, 120, 1,
 'Cà tím bóng mượt, tươi non.',
 'Cà tím chứa nhiều chất chống oxy hóa, giúp giảm cholesterol và tốt cho tim mạch. Thịt cà mềm, ngọt, thích hợp cho món xào, nướng hoặc hấp.',
 2),

('Cà chua đỏ', '1760332004764-Tomatos.png', 100000, 65000, 200, 1,
 'Cà chua chín mọng, nhiều vitamin.',
 'Cà chua đỏ mọng, giàu lycopene – chất chống oxy hóa giúp sáng da và ngăn ngừa lão hóa. Là nguyên liệu không thể thiếu trong mọi bữa ăn gia đình.',
 2),

('Cải bẹ xanh', '1760332032330-BokChoy.png', 630000, 50000, 150, 1,
 'Rau cải xanh sạch, non tươi.',
 'Cải bẹ xanh giàu chất xơ, vitamin A, C và khoáng chất. Rau được trồng hữu cơ, đảm bảo an toàn và giữ trọn vị tươi mát tự nhiên.',
 2),

('Ớt xanh', '1760332040975-GreenChili.png', 65000, 40000, 180, 1,
 'Ớt xanh cay nhẹ, thơm tự nhiên.',
 'Ớt xanh tươi ngon, cay dịu, tăng hương vị cho các món ăn. Giàu vitamin C và chất chống oxy hóa, giúp kích thích tiêu hóa và tăng cường sức khỏe.',
 2),

('Ớt chuông xanh', '1760332337978-Green-Capsicum.png', 60000, 45000, 150, 1,
 'Ớt chuông xanh tươi giòn.',
 'Ớt chuông xanh là loại rau giàu vitamin, có hương vị dịu nhẹ và màu sắc đẹp mắt. Thích hợp cho các món salad, xào hoặc nướng.', 
 2),

('Ớt chuông đỏ', '1760332330684-Red-Capsicum.png', 85000, 50000, 150, 1,
 'Ớt chuông đỏ mọng, ngọt nhẹ.',
 'Ớt chuông đỏ không chỉ đẹp mắt mà còn rất bổ dưỡng. Giàu vitamin A và C, giúp tăng sức đề kháng và bảo vệ da.',
 2),

('Xà lách tươi', '1760332058215-GreenLettuce.png', 60000, 45000, 120, 1,
 'Xà lách xanh giòn, vị thanh mát.',
 'Rau xà lách được trồng hữu cơ, giòn ngon tự nhiên, rất thích hợp ăn kèm hoặc làm món salad. Cung cấp nhiều vitamin và chất xơ có lợi cho sức khỏe.',
 2),

('Khoai tây vàng', '1760332073260-Potatos.png', 80000, 60000, 150, 1,
 'Khoai tây tươi ngon, vỏ mỏng.',
 'Khoai tây tươi được tuyển chọn kỹ, thích hợp để chiên, hầm, nghiền hoặc nấu súp. Giàu tinh bột và năng lượng, là nguyên liệu chính trong nhiều món ăn hấp dẫn.',
 2),

('Bột làm bánh', '1760332156672-Cooking.png', 180000, 120000, 100, 1,
 'Bột làm bánh đa dụng, mịn màng.',
 'Bột làm bánh chất lượng cao, giúp bánh nở xốp, thơm ngon. Thích hợp dùng cho bánh mì, bánh ngọt và nhiều món ăn khác.',
 6),

('Bánh mì tươi', '1760332175997-Bread&Bakery.png', 520000, 35000, 200, 1,
 'Bánh mì thơm giòn, nướng mỗi ngày.',
 'Bánh mì được làm từ bột mì nguyên chất, nướng vàng ruộm, giòn ngoài mềm trong. Hương vị hấp dẫn, thích hợp cho bữa sáng tiện lợi.',
 6),

('Dầu ăn cao cấp', '1760332188564-Oil.png', 190000, 120000, 150, 1,
 'Dầu ăn tinh luyện, tốt cho sức khỏe.',
 'Dầu ăn được chiết xuất từ nguyên liệu tự nhiên, không cholesterol, giữ trọn hương vị cho món ăn và an toàn cho tim mạch.',
 7),

('Gia vị nấu ăn', '1760332215187-Cooking.png', 960000, 90000, 150, 1,
 'Gia vị đầy đủ cho món ăn chuẩn vị.',
 'Bộ gia vị gồm nhiều loại thiết yếu cho bếp nhà bạn: muối, đường, bột ngọt, tiêu và nước mắm. Giúp món ăn thêm tròn vị, đậm đà.',
 7),

('Sản phẩm sữa dinh dưỡng', '1760332233061-DiabeticFood.png', 160000, 140000, 100, 1,
 'Sữa bột và thực phẩm dinh dưỡng cho mọi lứa tuổi.',
 'Cung cấp đầy đủ canxi, protein và vitamin cần thiết cho sức khỏe. Sản phẩm an toàn, phù hợp cho cả trẻ em và người lớn.',
 4),

('Đồ uống giải khát', '1760332242859-Beverages-image.png', 180000, 110000, 200, 1,
 'Nước giải khát mát lạnh, đa dạng hương vị.',
 'Tập hợp các loại nước uống phổ biến như nước khoáng, nước trái cây, trà và soda. Giúp bạn giải nhiệt và sảng khoái tức thì.',
 4),

('Thịt và cá tươi', '1760332250178-Meat&Fish.png', 220000, 180000, 100, 1,
 'Thịt cá tươi sạch, đảm bảo chất lượng.',
 'Nguồn thịt và hải sản được bảo quản lạnh chuẩn quốc tế, đảm bảo tươi ngon, an toàn cho sức khỏe và giữ nguyên giá trị dinh dưỡng.',
 3),

('Thực phẩm cho người tiểu đường', '1760332291500-BakingNeeds.png', 230000, 170000, 80, 1,
 'Thực phẩm chuyên biệt giúp kiểm soát đường huyết.',
 'Các sản phẩm được chọn lọc dành cho người ăn kiêng và người bị tiểu đường, giúp duy trì sức khỏe và kiểm soát năng lượng hiệu quả.',
 5),

('Đồ chăm sóc sức khỏe & sắc đẹp', '1760332268539-Beauty&Health.png', 250000, 190000, 100, 1,
 'Mỹ phẩm và sản phẩm chăm sóc cơ thể cao cấp.',
 'Gồm sữa tắm, dầu gội, kem dưỡng và nhiều sản phẩm chăm sóc sắc đẹp uy tín, giúp bạn thư giãn và tự tin hơn mỗi ngày.',
 5),

('Đồ ăn nhẹ & snack', '1760332279130-Snacks-image.png', 1060000, 90000, 150, 1,
 'Snack giòn tan, hương vị hấp dẫn.',
 'Tổng hợp nhiều loại bánh, snack, đồ ăn nhanh tiện lợi và ngon miệng. Thích hợp cho bữa phụ hoặc mang đi chơi, picnic.',
 6);

/*slides*/
INSERT INTO slides (title, subtitle, description, image_url, button_text, button_link, order_index, is_active)
VALUES
('Vật dụng Gia đình', 'WELCOME TO VEGETABLE', 'Ưu đãi 20% OFF', '1760297437781-slider1.png', 'Khám phá', '#', 1, TRUE),
('Ưu đãi Tốt nhất', 'WELCOME TO VEGETABLE', 'Ưu đãi sản phẩm đặc biệt của tháng', '1760297555694-slider2.png', 'Mua ngay', '#', 2, TRUE),
('Rau củ tươi Thực phẩm', 'WELCOME TO VEGETABLE SHOP', 'Được giảm giá 30% OFF', '1760297566820-slider3.png', 'Truy cập ngay', '#', 3, TRUE);

SELECT 
    p.id,
    p.name,
    FORMAT(p.price, 0, 'vi_VN') AS price_vn,
    FORMAT(p.cost_price, 0, 'vi_VN') AS cost_vn,
    p.quantity,
    c.name AS category_name,
    p.short_desc,
    p.status
FROM products p
LEFT JOIN categories c ON p.category_id = c.id
ORDER BY p.category_id, p.id;