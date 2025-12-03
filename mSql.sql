DROP DATABASE IF EXISTS cellworld;
CREATE DATABASE cellworld;
USE cellworld;

CREATE TABLE roles(
	id				INT PRIMARY KEY AUTO_INCREMENT,
    `name`			NVARCHAR(20) NOT NULL DEFAULT "USER",
    `description`	NVARCHAR(200)
);

CREATE TABLE users(
	id 				INT AUTO_INCREMENT PRIMARY KEY,
    username 		VARCHAR(100) UNIQUE,
	email			VARCHAR(100) NOT NULL UNIQUE,
    `password`		VARCHAR(100),
    full_name		NVARCHAR(100)  NOT NULL,
    address			NVARCHAR(100),
    phone			CHAR(15) UNIQUE,
    avatar			VARCHAR(1000) ,
    role_id			INT NOT NULL,
    created_date	DATETIME DEFAULT NOW(),
    FOREIGN KEY(role_id) REFERENCES roles(id) ON DELETE CASCADE
);
INSERT INTO roles (name, description) VALUES
('ADMIN', 'Quản trị hệ thống'),
('USER', 'Khách hàng thông thường');

INSERT INTO `users` (`username`, `email`, `password`, `full_name`, `address`, `phone`, `role_id`)
VALUES
('admin', 'admin@gmail.com',
 '$2a$10$QC4Zst7C2G7Lco5BJizqwunU3FE5QXPLGH/91LjEa4QlidL/G6cWK','Quản trị viên',
 'Hà Nội', '0909000000', 1),

('user', 'user@gmail.com',
 '$2a$10$QC4Zst7C2G7Lco5BJizqwunU3FE5QXPLGH/91LjEa4QlidL/G6cWK','Đỗ Mạnh Trường',
 'Hà Nam', '0909000001', 2);

