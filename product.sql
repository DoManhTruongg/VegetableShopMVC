CREATE DATABASE  IF NOT EXISTS `vegetableshop` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `vegetableshop`;
-- MySQL dump 10.13  Distrib 8.0.32, for Win64 (x86_64)
--
-- Host: localhost    Database: laptopshop
-- ------------------------------------------------------
-- Server version	8.0.32

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE products
(
	id int auto_increment primary key
    , `name` varchar(150) not null
    , avatar varchar(250)
    , price decimal(13,2) not null
    , cost_price decimal(13,2)
    , quantity int default 0 
    , status tinyint(1) default 1 
    , short_desc nvarchar(1000) not null
    , detail_desc text not null
    , category_id int 
    , foreign key (category_id) references categories(id) on delete set null
);
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO products (name, avatar, cost_price, price, quantity, status, short_desc, detail_desc, category_id) VALUES
('Táo xanh', '', 90000, 120000, 150, 1,
 'Táo xanh giòn ngọt, tươi mát.',
 'Táo xanh được tuyển chọn từ những nông trại chất lượng cao, vỏ bóng, thịt giòn và vị ngọt thanh mát. Giàu vitamin C và chất xơ, giúp tăng cường sức khỏe và làm đẹp da.',
 1),

('Táo ta ngọt', '', 95000, 130000, 200, 1,
 'Táo ta ngọt thơm tự nhiên.',
 'Những trái táo được chọn lọc kỹ lưỡng, hương vị ngọt dịu và giòn tan trong miệng. Rất thích hợp làm món tráng miệng hoặc ép nước giải khát.', 
 1),

('Cam tươi mọng nước', '', 100000, 140000, 180, 1,
 'Cam tươi chua ngọt, bổ dưỡng.',
 'Cam tươi chứa nhiều vitamin C, giúp tăng đề kháng, hỗ trợ tiêu hóa và làm đẹp da. Mỗi múi cam căng mọng là nguồn năng lượng thiên nhiên tuyệt vời cho ngày mới.',
 1),

('Ngô ngọt tươi', '', 50000, 80000, 100, 1,
 'Ngô vàng tươi, vị ngọt tự nhiên.',
 'Ngô tươi mới thu hoạch, hạt vàng óng, mềm dẻo và ngọt thanh. Rất thích hợp cho các món luộc, nướng hoặc làm nguyên liệu trong món salad và súp.',
 2),

('Cà tím tươi', '', 45000, 70000, 120, 1,
 'Cà tím bóng mượt, tươi non.',
 'Cà tím chứa nhiều chất chống oxy hóa, giúp giảm cholesterol và tốt cho tim mạch. Thịt cà mềm, ngọt, thích hợp cho món xào, nướng hoặc hấp.',
 2),

('Cà chua đỏ', '', 40000, 65000, 200, 1,
 'Cà chua chín mọng, nhiều vitamin.',
 'Cà chua đỏ mọng, giàu lycopene – chất chống oxy hóa giúp sáng da và ngăn ngừa lão hóa. Là nguyên liệu không thể thiếu trong mọi bữa ăn gia đình.',
 2),

('Cải bẹ xanh', '', 30000, 50000, 150, 1,
 'Rau cải xanh sạch, non tươi.',
 'Cải bẹ xanh giàu chất xơ, vitamin A, C và khoáng chất. Rau được trồng hữu cơ, đảm bảo an toàn và giữ trọn vị tươi mát tự nhiên.',
 2),

('Ớt xanh', '', 25000, 40000, 180, 1,
 'Ớt xanh cay nhẹ, thơm tự nhiên.',
 'Ớt xanh tươi ngon, cay dịu, tăng hương vị cho các món ăn. Giàu vitamin C và chất chống oxy hóa, giúp kích thích tiêu hóa và tăng cường sức khỏe.',
 2),

('Ớt chuông xanh', '', 30000, 45000, 150, 1,
 'Ớt chuông xanh tươi giòn.',
 'Ớt chuông xanh là loại rau giàu vitamin, có hương vị dịu nhẹ và màu sắc đẹp mắt. Thích hợp cho các món salad, xào hoặc nướng.', 
 2),

('Ớt chuông đỏ', '', 35000, 50000, 150, 1,
 'Ớt chuông đỏ mọng, ngọt nhẹ.',
 'Ớt chuông đỏ không chỉ đẹp mắt mà còn rất bổ dưỡng. Giàu vitamin A và C, giúp tăng sức đề kháng và bảo vệ da.',
 2),

('Xà lách tươi', '', 30000, 45000, 120, 1,
 'Xà lách xanh giòn, vị thanh mát.',
 'Rau xà lách được trồng hữu cơ, giòn ngon tự nhiên, rất thích hợp ăn kèm hoặc làm món salad. Cung cấp nhiều vitamin và chất xơ có lợi cho sức khỏe.',
 2),

('Khoai tây vàng', '', 40000, 60000, 150, 1,
 'Khoai tây tươi ngon, vỏ mỏng.',
 'Khoai tây tươi được tuyển chọn kỹ, thích hợp để chiên, hầm, nghiền hoặc nấu súp. Giàu tinh bột và năng lượng, là nguyên liệu chính trong nhiều món ăn hấp dẫn.',
 2),

('Bột làm bánh', '', 80000, 120000, 100, 1,
 'Bột làm bánh đa dụng, mịn màng.',
 'Bột làm bánh chất lượng cao, giúp bánh nở xốp, thơm ngon. Thích hợp dùng cho bánh mì, bánh ngọt và nhiều món ăn khác.',
 6),

('Bánh mì tươi', '', 20000, 35000, 200, 1,
 'Bánh mì thơm giòn, nướng mỗi ngày.',
 'Bánh mì được làm từ bột mì nguyên chất, nướng vàng ruộm, giòn ngoài mềm trong. Hương vị hấp dẫn, thích hợp cho bữa sáng tiện lợi.',
 6),

('Dầu ăn cao cấp', '', 90000, 120000, 150, 1,
 'Dầu ăn tinh luyện, tốt cho sức khỏe.',
 'Dầu ăn được chiết xuất từ nguyên liệu tự nhiên, không cholesterol, giữ trọn hương vị cho món ăn và an toàn cho tim mạch.',
 7),

('Gia vị nấu ăn', '', 60000, 90000, 150, 1,
 'Gia vị đầy đủ cho món ăn chuẩn vị.',
 'Bộ gia vị gồm nhiều loại thiết yếu cho bếp nhà bạn: muối, đường, bột ngọt, tiêu và nước mắm. Giúp món ăn thêm tròn vị, đậm đà.',
 7),

('Sản phẩm sữa dinh dưỡng', '', 110000, 140000, 100, 1,
 'Sữa bột và thực phẩm dinh dưỡng cho mọi lứa tuổi.',
 'Cung cấp đầy đủ canxi, protein và vitamin cần thiết cho sức khỏe. Sản phẩm an toàn, phù hợp cho cả trẻ em và người lớn.',
 4),

('Đồ uống giải khát', '', 80000, 110000, 200, 1,
 'Nước giải khát mát lạnh, đa dạng hương vị.',
 'Tập hợp các loại nước uống phổ biến như nước khoáng, nước trái cây, trà và soda. Giúp bạn giải nhiệt và sảng khoái tức thì.',
 4),

('Thịt và cá tươi', '', 120000, 180000, 100, 1,
 'Thịt cá tươi sạch, đảm bảo chất lượng.',
 'Nguồn thịt và hải sản được bảo quản lạnh chuẩn quốc tế, đảm bảo tươi ngon, an toàn cho sức khỏe và giữ nguyên giá trị dinh dưỡng.',
 3),

('Thực phẩm cho người tiểu đường', '', 130000, 170000, 80, 1,
 'Thực phẩm chuyên biệt giúp kiểm soát đường huyết.',
 'Các sản phẩm được chọn lọc dành cho người ăn kiêng và người bị tiểu đường, giúp duy trì sức khỏe và kiểm soát năng lượng hiệu quả.',
 5),

('Đồ chăm sóc sức khỏe & sắc đẹp', '', 150000, 190000, 100, 1,
 'Mỹ phẩm và sản phẩm chăm sóc cơ thể cao cấp.',
 'Gồm sữa tắm, dầu gội, kem dưỡng và nhiều sản phẩm chăm sóc sắc đẹp uy tín, giúp bạn thư giãn và tự tin hơn mỗi ngày.',
 5),

('Đồ ăn nhẹ & snack', '', 60000, 90000, 150, 1,
 'Snack giòn tan, hương vị hấp dẫn.',
 'Tổng hợp nhiều loại bánh, snack, đồ ăn nhanh tiện lợi và ngon miệng. Thích hợp cho bữa phụ hoặc mang đi chơi, picnic.',
 6);

/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-03-22 12:37:00