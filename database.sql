-- ============================================
-- DATABASE: game_store
-- Chạy file này trong phpMyAdmin
-- ============================================

CREATE DATABASE IF NOT EXISTS game_store CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE game_store;

-- Bảng thể loại game
CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Bảng game
CREATE TABLE games (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT,
    name VARCHAR(200) NOT NULL,
    slug VARCHAR(200) NOT NULL UNIQUE,
    description TEXT,
    price DECIMAL(10,2) NOT NULL DEFAULT 0,
    sale_price DECIMAL(10,2) DEFAULT NULL,
    image VARCHAR(255) DEFAULT 'default.jpg',
    developer VARCHAR(100),
    publisher VARCHAR(100),
    release_date DATE,
    platform VARCHAR(100) DEFAULT 'PC',
    stock INT DEFAULT 100,
    is_featured TINYINT(1) DEFAULT 0,
    status ENUM('active','inactive') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

-- Bảng người dùng
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100),
    phone VARCHAR(20),
    role ENUM('admin','user') DEFAULT 'user',
    status ENUM('active','banned') DEFAULT 'active',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Bảng đơn hàng
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    total_amount DECIMAL(10,2) NOT NULL,
    status ENUM('pending','approved','cancelled','completed') DEFAULT 'pending',
    payment_method VARCHAR(50) DEFAULT 'cod',
    note TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE SET NULL
);

-- Bảng chi tiết đơn hàng
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    game_id INT,
    game_name VARCHAR(200) NOT NULL,
    quantity INT NOT NULL DEFAULT 1,
    price DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (game_id) REFERENCES games(id) ON DELETE SET NULL
);

-- ============================================
-- DỮ LIỆU MẪU
-- ============================================

-- Thể loại
INSERT INTO categories (name, slug, description) VALUES
('Hành Động', 'hanh-dong', 'Game hành động tốc độ cao'),
('Nhập Vai', 'nhap-vai', 'Game nhập vai RPG'),
('Chiến Thuật', 'chien-thuat', 'Game chiến thuật'),
('Thể Thao', 'the-thao', 'Game thể thao'),
('Kinh Dị', 'kinh-di', 'Game kinh dị'),
('Phiêu Lưu', 'phieu-luu', 'Game phiêu lưu');

-- Game mẫu
INSERT INTO games (category_id, name, slug, description, price, sale_price, image, developer, publisher, release_date, platform, is_featured) VALUES
(1, 'GTA V', 'gta-v', 'Grand Theft Auto V là game hành động thế giới mở nổi tiếng của Rockstar Games.', 499000, 299000, 'gta5.jpg', 'Rockstar North', 'Rockstar Games', '2013-09-17', 'PC/PS4/Xbox', 1),
(2, 'Elden Ring', 'elden-ring', 'Elden Ring là game nhập vai hành động của FromSoftware, thế giới mở rộng lớn đầy thử thách.', 1299000, NULL, 'eldenring.jpg', 'FromSoftware', 'Bandai Namco', '2022-02-25', 'PC/PS5/Xbox', 1),
(1, 'Call of Duty: Modern Warfare', 'cod-mw', 'Game bắn súng góc nhìn thứ nhất hấp dẫn với chế độ multiplayer sôi động.', 899000, 599000, 'cod.jpg', 'Infinity Ward', 'Activision', '2019-10-25', 'PC/PS4/Xbox', 1),
(3, 'Age of Empires IV', 'aoe-4', 'Chiến thuật thời gian thực cổ điển trở lại với đồ họa hiện đại.', 699000, NULL, 'aoe4.jpg', 'Relic Entertainment', 'Xbox Game Studios', '2021-10-28', 'PC', 0),
(2, 'Cyberpunk 2077', 'cyberpunk-2077', 'Game nhập vai thế giới mở trong tương lai dystopian của CD Projekt Red.', 999000, 499000, 'cyberpunk.jpg', 'CD Projekt Red', 'CD Projekt', '2020-12-10', 'PC/PS5/Xbox', 1),
(4, 'FIFA 24', 'fifa-24', 'Siêu phẩm bóng đá với đồ họa và gameplay được cải thiện.', 799000, 699000, 'fifa24.jpg', 'EA Sports', 'Electronic Arts', '2023-09-29', 'PC/PS5/Xbox', 0),
(5, 'Resident Evil Village', 're-village', 'Game kinh dị sinh tồn với bối cảnh làng quê bí ẩn đầy quái vật.', 799000, NULL, 'revillage.jpg', 'Capcom', 'Capcom', '2021-05-07', 'PC/PS5/Xbox', 0),
(6, 'The Witcher 3', 'witcher-3', 'Game nhập vai hành động với cốt truyện sâu sắc và thế giới mở rộng lớn.', 599000, 199000, 'witcher3.jpg', 'CD Projekt Red', 'CD Projekt', '2015-05-19', 'PC/PS4/Xbox', 1);

-- Tài khoản Admin (password: admin123)
INSERT INTO users (username, email, password, full_name, role) VALUES
('admin', 'admin@gamestore.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Administrator', 'admin');

-- Tài khoản User mẫu (password: password)
INSERT INTO users (username, email, password, full_name, role) VALUES
('user1', 'user1@gmail.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Nguyễn Văn A', 'user'),
('user2', 'user2@gmail.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 'Trần Thị B', 'user');

-- Đơn hàng mẫu
INSERT INTO orders (user_id, total_amount, status, payment_method) VALUES
(2, 598000, 'completed', 'bank_transfer'),
(2, 1299000, 'approved', 'momo'),
(3, 499000, 'pending', 'cod');

INSERT INTO order_items (order_id, game_id, game_name, quantity, price) VALUES
(1, 1, 'GTA V', 1, 299000),
(1, 6, 'FIFA 24', 1, 699000),
(2, 2, 'Elden Ring', 1, 1299000),
(3, 5, 'Cyberpunk 2077', 1, 499000);
