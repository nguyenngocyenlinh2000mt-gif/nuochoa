
-- 0. KHỞI TẠO DATABASE
CREATE DATABASE IF NOT EXISTS perfume_shop_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE perfume_shop_db;

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS chi_tiet_don_hang;
DROP TABLE IF EXISTS don_hang;
DROP TABLE IF EXISTS phieu_giam_gia;
DROP TABLE IF EXISTS gio_hang;
DROP TABLE IF EXISTS bai_viet;
DROP TABLE IF EXISTS danh_muc_bai_viet;
DROP TABLE IF EXISTS banner;
DROP TABLE IF EXISTS san_pham;
DROP TABLE IF EXISTS thuong_hieu;
DROP TABLE IF EXISTS danh_muc_san_pham;
DROP TABLE IF EXISTS users;

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================================
-- 1. BẢNG users
-- ============================================================================
CREATE TABLE users (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    dien_thoai VARCHAR(20),
    mat_khau VARCHAR(255) NOT NULL,
    ho_ten VARCHAR(150) NOT NULL,
    trang_thai ENUM('active', 'blocked') NOT NULL DEFAULT 'active',
    vai_tro TINYINT UNSIGNED NOT NULL DEFAULT 0 COMMENT '0: user, 1: admin',
    last_login_at DATETIME NULL,
    email_verified_at DATETIME NULL,
    gioi_tinh ENUM('nam', 'nu', 'khac') NULL,
    dia_chi VARCHAR(500),
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT chk_users_vai_tro CHECK (vai_tro IN (0, 1))
) ENGINE = InnoDB;

-- Dữ liệu mẫu users (mật khẩu gốc là '123' đã mã hóa bcrypt)
INSERT INTO users (id, email, dien_thoai, mat_khau, ho_ten, trang_thai, vai_tro, last_login_at, email_verified_at, gioi_tinh, dia_chi) VALUES
(1, 'admin@perfumeshop.vn', '0901000001', '$2y$12$7xH7jjZqi24FAQ9RmmP49OVJHEAIaSkZgONzFMxGA55B9xX.f2M8m', 'Nguyễn Hoàng Admin', 'active', 1, '2026-08-17 08:30:00', '2026-01-01 09:00:00', 'nam', 'Quận 1, TP.HCM'),
(2, 'minhanh@gmail.com', '0901000002', '$2y$12$7xH7jjZqi24FAQ9RmmP49OVJHEAIaSkZgONzFMxGA55B9xX.f2M8m', 'Nguyễn Minh Anh', 'active', 0, '2026-08-17 19:20:00', '2026-02-10 10:00:00', 'nu', 'Thủ Đức, TP.HCM'),
(3, 'quanghuy@gmail.com', '0901000003', '$2y$12$7xH7jjZqi24FAQ9RmmP49OVJHEAIaSkZgONzFMxGA55B9xX.f2M8m', 'Trần Quang Huy', 'active', 0, '2026-08-17 21:15:00', '2026-03-11 09:20:00', 'nam', 'Bình Thạnh, TP.HCM'),
(4, 'thanhha@gmail.com', '0901000004', '$2y$12$7xH7jjZqi24FAQ9RmmP49OVJHEAIaSkZgONzFMxGA55B9xX.f2M8m', 'Lê Thanh Hà', 'active', 0, '2026-08-16 14:00:00', '2026-04-03 14:00:00', 'nu', 'Quận 7, TP.HCM'),
(5, 'hoangnam@gmail.com', '0901000005', '$2y$12$7xH7jjZqi24FAQ9RmmP49OVJHEAIaSkZgONzFMxGA55B9xX.f2M8m', 'Phạm Hoàng Nam', 'active', 0, '2026-08-17 12:10:00', '2026-05-21 08:30:00', 'nam', 'Gò Vấp, TP.HCM'),
(6, 'ngocmai@gmail.com', '0901000006', '$2y$12$7xH7jjZqi24FAQ9RmmP49OVJHEAIaSkZgONzFMxGA55B9xX.f2M8m', 'Võ Ngọc Mai', 'active', 0, '2026-08-17 16:30:00', '2026-06-12 11:00:00', 'nu', 'Quận 3, TP.HCM');

-- ============================================================================
-- 2. BẢNG danh_muc_san_pham
-- ============================================================================
CREATE TABLE danh_muc_san_pham (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    ten VARCHAR(150) NOT NULL UNIQUE,
    slug VARCHAR(180) NOT NULL UNIQUE,
    trang_thai TINYINT(1) NOT NULL DEFAULT 1,
    thu_tu_hien_thi INT UNSIGNED NOT NULL DEFAULT 0,
    image_url VARCHAR(500),
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE = InnoDB;

INSERT INTO danh_muc_san_pham (id, ten, slug, trang_thai, thu_tu_hien_thi, image_url) VALUES
(1, 'Nước hoa Nam', 'nuoc-hoa-nam', 1, 1, '/images/categories/nuoc-hoa-nam.jpg'),
(2, 'Nước hoa Nữ', 'nuoc-hoa-nu', 1, 2, '/images/categories/nuoc-hoa-nu.jpg'),
(3, 'Nước hoa Unisex', 'nuoc-hoa-unisex', 1, 3, '/images/categories/nuoc-hoa-unisex.jpg'),
(4, 'Nước hoa Niche', 'nuoc-hoa-niche', 1, 4, '/images/categories/nuoc-hoa-niche.jpg'),
(5, 'Nước hoa Mini', 'nuoc-hoa-mini', 1, 5, '/images/categories/nuoc-hoa-mini.jpg'),
(6, 'Bộ quà tặng nước hoa', 'bo-qua-tang-nuoc-hoa', 1, 6, '/images/categories/qua-tang-nuoc-hoa.jpg');

-- ============================================================================
-- 3. BẢNG thuong_hieu
-- ============================================================================
CREATE TABLE thuong_hieu (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    ten VARCHAR(150) NOT NULL UNIQUE,
    thu_tu_hien_thi INT UNSIGNED NOT NULL DEFAULT 0,
    mo_ta TEXT,
    logo_url VARCHAR(500),
    trang_thai TINYINT(1) NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE = InnoDB;

INSERT INTO thuong_hieu (id, ten, thu_tu_hien_thi, mo_ta, logo_url, trang_thai) VALUES
(1, 'Chanel', 1, 'Biểu tượng thời trang và nước hoa cao cấp hàng đầu nước Pháp.', '/images/brands/chanel.png', 1),
(2, 'Dior', 2, 'Nhà mốt xa xỉ Pháp nổi tiếng với các dòng nước hoa sang trọng và quyến rũ.', '/images/brands/dior.png', 1),
(3, 'Jo Malone', 3, 'Thương hiệu nước hoa Anh Quốc mang phong cách tối giản, thanh lịch và dễ layer mùi.', '/images/brands/jo-malone.png', 1),
(4, 'Diptyque', 4, 'Nhà chế tác nước hoa niche nghệ thuật đến từ Paris, Pháp.', '/images/brands/diptyque.png', 1),
(5, 'Tom Ford', 5, 'Thương hiệu nước hoa xa xỉ của Mỹ với phong cách táo bạo, gợi cảm và cá tính.', '/images/brands/tom-ford.png', 1),
(6, 'Maison Francis Kurkdjian', 6, 'Nhà nước hoa niche cao cấp Pháp do bậc thầy điều chế Francis Kurkdjian sáng lập.', '/images/brands/mfk.png', 1);

-- ============================================================================
-- 4. BẢNG san_pham (Có các thuộc tính đặc thù của nước hoa)
-- ============================================================================
CREATE TABLE san_pham (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    ten_san_pham VARCHAR(255) NOT NULL,
    slug VARCHAR(280) NOT NULL UNIQUE,
    gia DECIMAL(15,2) UNSIGNED NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    so_luong_ton_kho INT UNSIGNED NOT NULL DEFAULT 0,
    noi_bat TINYINT(1) NOT NULL DEFAULT 0,
    so_lan_xem BIGINT UNSIGNED NOT NULL DEFAULT 0,
    trang_thai ENUM('an', 'nhap', 'hien') NOT NULL DEFAULT 'nhap',
    hinh_chinh VARCHAR(500),
    id_danh_muc BIGINT UNSIGNED NOT NULL,
    id_thuong_hieu BIGINT UNSIGNED NULL,
    mo_ta_ngan VARCHAR(1000),
    mo_ta_dai TEXT,
    -- Nhóm thuộc tính đặc thù nước hoa
    nhom_huong VARCHAR(255),
    nong_do ENUM('EDC', 'EDT', 'EDP', 'Extrait') NULL,
    dung_tich_ml INT UNSIGNED NULL,
    gioi_tinh ENUM('nam', 'nu', 'unisex') NULL,
    huong_dau VARCHAR(500),
    huong_giua VARCHAR(500),
    huong_cuoi VARCHAR(500),
    do_luu_huong VARCHAR(100),
    do_toa_huong ENUM('gan', 'vua', 'xa') NULL,
    phong_cach VARCHAR(500),
    dip_su_dung VARCHAR(500),
    mua_phu_hop VARCHAR(255),
    xuat_xu VARCHAR(100),
    huong_dan_su_dung TEXT,
    ghi_chu_bao_quan TEXT,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_san_pham_danh_muc FOREIGN KEY (id_danh_muc) REFERENCES danh_muc_san_pham(id),
    CONSTRAINT fk_san_pham_thuong_hieu FOREIGN KEY (id_thuong_hieu) REFERENCES thuong_hieu(id) ON DELETE SET NULL,
    INDEX idx_san_pham_danh_muc (id_danh_muc),
    INDEX idx_san_pham_thuong_hieu (id_thuong_hieu),
    INDEX idx_san_pham_trang_thai (trang_thai),
    INDEX idx_san_pham_noi_bat (noi_bat),
    INDEX idx_san_pham_gioi_tinh (gioi_tinh),
    INDEX idx_san_pham_nong_do (nong_do)
) ENGINE = InnoDB;

-- 6 sản phẩm mẫu ban đầu
INSERT INTO san_pham (
    id, ten_san_pham, slug, gia, sku, so_luong_ton_kho, noi_bat, so_lan_xem, trang_thai, hinh_chinh,
    id_danh_muc, id_thuong_hieu, mo_ta_ngan, mo_ta_dai,
    nhom_huong, nong_do, dung_tich_ml, gioi_tinh, huong_dau, huong_giua, huong_cuoi,
    do_luu_huong, do_toa_huong, phong_cach, dip_su_dung, mua_phu_hop, xuat_xu,
    huong_dan_su_dung, ghi_chu_bao_quan
) VALUES
(1, 'Chanel Bleu de Chanel EDP', 'chanel-bleu-de-chanel-edp', 3850000, 'CH-BLEU-100', 30, 1, 1850, 'hien', '/images/products/bleu-de-chanel-edp.jpg',
 1, 1, 'Nước hoa nam hương gỗ thơm nam tính, lịch lãm và hiện đại.', 'Bleu de Chanel EDP mở ra nét tươi mát của bưởi và bạc hà, sau đó lắng đọng sâu sắc với gỗ đàn hương và hổ phách đầy cuốn hút.',
 'Gỗ thơm (Woody Aromatic)', 'EDP', 100, 'nam', 'Bưởi, Chanh vàng, Bạc hà, Tiêu hồng', 'Gừng, Nhục đậu khấu, Hoa nhài', 'Nhang trầm, Hổ phách, Gỗ tuyết tùng, Gỗ đàn hương',
 '7 - 10 giờ', 'vua', 'nam_tinh,lich_lam,sang_trong', 'di_lam,hen_ho,du_tiec', 'xuan,ha,thu,dong', 'Pháp',
 'Xịt cách da 15cm lên cổ tay, sau tai và gáy. Không chà xát sau khi xịt.', 'Bảo quản nơi khô ráo, thoáng mát, tránh ánh nắng trực tiếp.'),

(2, 'Chanel Coco Mademoiselle EDP', 'chanel-coco-mademoiselle-edp', 4150000, 'CH-COCO-100', 25, 1, 1920, 'hien', '/images/products/coco-mademoiselle-edp.jpg',
 2, 1, 'Nước hoa nữ hương hoa cỏ phương Đông sang trọng và quyến rũ.', 'Coco Mademoiselle mang đến vẻ đẹp hiện đại, tự tin với sự hòa quyện tinh tế giữa cam bergamot, hoa hồng Thổ Nhĩ Kỳ và hoắc hương.',
 'Hoa cỏ phương Đông (Amber Floral)', 'EDP', 100, 'nu', 'Cam ngọt, Quýt hồng, Cam bergamot', 'Hoa hồng Thổ Nhĩ Kỳ, Hoa nhài, Hoa trinh nữ', 'Hoắc hương, Xạ hương trắng, Vani, Cỏ hương bài',
 '8 - 12 giờ', 'xa', 'sang_trong,quyen_ru,nu_tinh', 'di_lam,hen_ho,du_tiec', 'xuan,thu,dong', 'Pháp',
 'Xịt lên các điểm mạch đập như cổ tay, gáy hoặc sau đầu gối.', 'Đậy kín nắp sau khi sử dụng, tránh nhiệt độ cao.'),

(3, 'Dior Sauvage EDP', 'dior-sauvage-edp', 3650000, 'DI-SAUVAGE-100', 35, 1, 2150, 'hien', '/images/products/dior-sauvage-edp.jpg',
 1, 2, 'Nước hoa nam hoang dã, mạnh mẽ với cam bergamot và ambroxan.', 'Lấy cảm hứng từ sa mạc lúc hoàng hôn, Dior Sauvage EDP kết hợp sự tươi mát cay nồng của tiêu Tứ Xuyên cùng lớp nền vani ấm áp.',
 'Hương dương xỉ phương Đông (Amber Fougere)', 'EDP', 100, 'nam', 'Cam bergamot Calabria', 'Hoa oải hương, Tiêu Tứ Xuyên, Đại hồi, Nhục đậu khấu', 'Ambroxan, Vani Papua New Guinea',
 '8 - 12 giờ', 'xa', 'manh_me,nam_tinh,cuon_hut', 'di_lam,di_choi,du_tiec', 'xuan,thu,dong', 'Pháp',
 'Xịt 2-3 lần lên cổ và cổ tay trước khi ra ngoài 15 phút.', 'Tránh để trong cốp xe hoặc nơi có ánh sáng mạnh.'),

(4, 'Jo Malone English Pear & Freesia', 'jo-malone-english-pear-freesia', 3550000, 'JM-PEAR-100', 22, 1, 1480, 'hien', '/images/products/jm-english-pear.jpg',
 2, 3, 'Nước hoa hương lê chín mọng và hoa lan Nam Phi thanh khiết.', 'Hương thơm tinh tế gợi nhớ mùa thu nước Anh với vị ngọt dịu của quả lê King William hòa quyện cùng bó hoa lan Nam Phi trắng.',
 'Hương Síp trái cây (Chypre Fruity)', 'EDC', 100, 'nu', 'Quả lê chín, Dưa lưới', 'Hoa lan Nam Phi, Hoa hồng', 'Xạ hương, Hoắc hương, Đại hoàng, Hổ phách',
 '4 - 6 giờ', 'gan', 'thanh_lich,nhe_nhang,tinh_te', 'di_lam,hang_ngay,hen_ho', 'xuan,ha,thu', 'Anh',
 'Có thể xịt trực tiếp lên da hoặc layer cùng dòng Wood Sage & Sea Salt.', 'Bảo quản ở nhiệt độ phòng, tránh nơi ẩm ướt.'),

(5, 'Diptyque Philosykos EDP', 'diptyque-philosykos-edp', 4650000, 'DP-PHILO-75', 16, 1, 1120, 'hien', '/images/products/diptyque-philosykos.jpg',
 4, 4, 'Nước hoa niche tôn vinh trọn vẹn hương lá sung và gỗ sung Hy Lạp.', 'Philosykos tái hiện khu vườn sung mùa hè đầy nắng với hương lá xanh tươi, nhựa quả sung béo nhẹ và vỏ cây tuyết tùng khô ấm.',
 'Hương gỗ thơm (Woody Aromatic)', 'EDP', 75, 'unisex', 'Lá sung, Quả sung xanh', 'Hương xanh tự nhiên, Dừa nhẹ', 'Cây sung, Gỗ tuyết tùng, Tiêu đen',
 '6 - 8 giờ', 'vua', 'tu_nhien,nghe_thuat,thanh_thoat', 'di_lam,hang_ngay,dao_pho', 'xuan,ha', 'Pháp',
 'Xịt lên cổ tay và ngực để cảm nhận rõ sự chuyển biến từ lá xanh sang gỗ.', 'Giữ trong hộp giấy hoặc nơi tránh ánh nắng trực tiếp.'),

(6, 'Tom Ford Oud Wood EDP', 'tom-ford-oud-wood-edp', 6200000, 'TF-OUDWOOD-50', 14, 1, 1690, 'hien', '/images/products/tf-oud-wood.jpg',
 4, 5, 'Nước hoa niche trầm hương sang trọng, ấm áp và đầy bí ẩn.', 'Oud Wood là kiệt tác trầm hương dễ tiếp cận bậc nhất, kết hợp trầm hương quý hiếm cùng gỗ cẩm lai, bạch đậu khấu và đậu tonka.',
 'Gỗ phương Đông (Amber Woody)', 'EDP', 50, 'unisex', 'Gỗ cẩm lai, Bạch đậu khấu, Tiêu Tứ Xuyên', 'Trầm hương (Oud), Gỗ đàn hương, Cỏ hương bài', 'Đậu tonka, Vani, Hổ phách',
 '8 - 10 giờ', 'vua', 'sang_trong,bi_an,dang_cap', 'du_tiec,hen_ho,gap_doi_tac', 'thu,dong', 'Mỹ',
 'Xịt nhẹ 2 lần vào vùng cổ và cổ tay vào buổi tối hoặc thời tiết mát mẻ.', 'Bảo quản nơi tối, mát để giữ trọn vẹn cấu trúc tinh dầu gỗ.');

-- ============================================================================
-- 5. BẢNG gio_hang
-- ============================================================================
CREATE TABLE gio_hang (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_user BIGINT UNSIGNED NOT NULL,
    id_san_pham BIGINT UNSIGNED NOT NULL,
    so_luong INT UNSIGNED NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_gio_hang_user FOREIGN KEY (id_user) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_gio_hang_san_pham FOREIGN KEY (id_san_pham) REFERENCES san_pham(id) ON DELETE CASCADE,
    CONSTRAINT uq_gio_hang UNIQUE (id_user, id_san_pham),
    CONSTRAINT chk_gio_hang_so_luong CHECK (so_luong > 0)
) ENGINE = InnoDB;

INSERT INTO gio_hang (id, id_user, id_san_pham, so_luong) VALUES
(1, 2, 3, 1),
(2, 2, 5, 2),
(3, 3, 1, 1),
(4, 4, 5, 2),
(5, 5, 2, 1),
(6, 6, 4, 2);

-- ============================================================================
-- 6. BẢNG banner
-- ============================================================================
CREATE TABLE banner (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    url VARCHAR(500) NOT NULL,
    link VARCHAR(500),
    vi_tri VARCHAR(100),
    thu_tu_hien_thi INT UNSIGNED NOT NULL DEFAULT 0,
    trang_thai TINYINT(1) NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE = InnoDB;

INSERT INTO banner (id, url, link, vi_tri, thu_tu_hien_thi, trang_thai) VALUES
(1, '/images/banner/banner-bleu-chanel.jpg', '/san-pham/chanel-bleu-de-chanel-edp', 'home_top', 1, 1),
(2, '/images/banner/banner-coco-mademoiselle.jpg', '/san-pham/chanel-coco-mademoiselle-edp', 'home_top', 2, 1),
(3, '/images/banner/banner-niche-collection.jpg', '/danh-muc/nuoc-hoa-niche', 'home_middle', 1, 1),
(4, '/images/banner/banner-gift-set.jpg', '/danh-muc/bo-qua-tang-nuoc-hoa', 'home_middle', 2, 1),
(5, '/images/banner/banner-summer-scents.jpg', '/khuyen-mai', 'home_bottom', 1, 1),
(6, '/images/banner/banner-tom-ford.jpg', '/thuong-hieu/tom-ford', 'home_bottom', 2, 1);

-- ============================================================================
-- 7. BẢNG danh_muc_bai_viet
-- ============================================================================
CREATE TABLE danh_muc_bai_viet (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    ten VARCHAR(200) NOT NULL UNIQUE,
    slug VARCHAR(220) NOT NULL UNIQUE,
    thu_tu_hien_thi INT UNSIGNED NOT NULL DEFAULT 0,
    trang_thai TINYINT(1) NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE = InnoDB;

INSERT INTO danh_muc_bai_viet (id, ten, slug, thu_tu_hien_thi, trang_thai) VALUES
(1, 'Kiến thức nước hoa', 'kien-thuc-nuoc-hoa', 1, 1),
(2, 'Hướng dẫn sử dụng', 'huong-dan-su-dung', 2, 1),
(3, 'Cách chọn mùi hương', 'cach-chon-mui-huong', 3, 1),
(4, 'Review nước hoa', 'review-nuoc-hoa', 4, 1),
(5, 'Quà tặng', 'qua-tang', 5, 1),
(6, 'Tin khuyến mãi', 'tin-khuyen-mai', 6, 1);

-- ============================================================================
-- 8. BẢNG bai_viet
-- ============================================================================
CREATE TABLE bai_viet (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    tieu_de VARCHAR(255) NOT NULL,
    slug VARCHAR(280) NOT NULL UNIQUE,
    mo_ta_ngan VARCHAR(1000),
    noi_dung LONGTEXT,
    hinh VARCHAR(500),
    id_danh_muc BIGINT UNSIGNED NOT NULL,
    trang_thai ENUM('an', 'nhap', 'hien') NOT NULL DEFAULT 'nhap',
    is_featured TINYINT(1) NOT NULL DEFAULT 0,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_bai_viet_danh_muc FOREIGN KEY (id_danh_muc) REFERENCES danh_muc_bai_viet(id)
) ENGINE = InnoDB;

INSERT INTO bai_viet (id, tieu_de, slug, mo_ta_ngan, noi_dung, hinh, id_danh_muc, trang_thai, is_featured) VALUES
(1, 'Phân biệt nồng độ EDC, EDT, EDP và Extrait de Parfum', 'phan-biet-nong-do-edc-edt-edp-extrait', 'Tìm hiểu tỷ lệ tinh dầu và độ lưu hương của từng dòng nước hoa.', 'Nội dung chi tiết giải thích sự khác biệt giữa Eau de Cologne, Eau de Toilette, Eau de Parfum và Extrait de Parfum...', '/images/posts/nong-do-nuoc-hoa.jpg', 1, 'hien', 1),
(2, 'Cách xịt nước hoa lưu hương lâu suốt cả ngày', 'cach-xit-nuoc-hoa-luu-huong-lau', 'Hướng dẫn các vị trí mạch đập và mẹo dưỡng ẩm giúp nước hoa bám mùi tốt hơn.', 'Nội dung hướng dẫn chi tiết cách xịt nước hoa chuẩn, tránh chà xát cổ tay và cách bảo quản chai...', '/images/posts/cach-xit-nuoc-hoa.jpg', 2, 'hien', 1),
(3, 'Nên chọn mùi hương nước hoa nào cho mùa hè nóng ẩm?', 'chon-mui-huong-nuoc-hoa-cho-mua-he', 'Gợi ý các nhóm hương cam chanh, biển cả và trà xanh tươi mát cho ngày hè.', 'Nội dung phân tích các nhóm hương citrus, aquatic, green phù hợp thời tiết Việt Nam...', '/images/posts/nuoc-hoa-mua-he.jpg', 3, 'hien', 1),
(4, 'Review chi tiết Chanel Bleu de Chanel EDP vs Dior Sauvage EDP', 'review-bleu-de-chanel-vs-dior-sauvage', 'So sánh hai biểu tượng nước hoa nam bán chạy nhất mọi thời đại.', 'Nội dung so sánh mùi hương, độ lưu hương, độ tỏa hương và hoàn cảnh sử dụng của hai dòng nước hoa...', '/images/posts/review-bleu-sauvage.jpg', 4, 'hien', 0),
(5, 'Gợi ý bộ quà tặng nước hoa sang trọng cho dịp sinh nhật', 'goi-y-qua-tang-nuoc-hoa-sinh-nhat', 'Cách chọn nước hoa làm quà tặng tinh tế theo tính cách người nhận.', 'Nội dung gợi ý các set nước hoa và dòng hương an toàn dễ tặng cho nam và nữ...', '/images/posts/qua-tang-nuoc-hoa.jpg', 5, 'hien', 1),
(6, 'Ưu đãi mùa lễ hội - Giảm đến 20% nước hoa Niche cao cấp', 'uu-dai-mua-le-hoi-nuoc-hoa-niche', 'Chương trình khuyến mãi đặc biệt dành cho thành viên trong tháng này.', 'Nội dung chi tiết thể lệ áp dụng mã giảm giá và quà tặng kèm khi mua hàng...', '/images/posts/khuyen-mai-niche.jpg', 6, 'hien', 1);

-- ============================================================================
-- 9. BẢNG phieu_giam_gia
-- ============================================================================
CREATE TABLE phieu_giam_gia (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    ma_phieu VARCHAR(50) NOT NULL UNIQUE,
    discount_type ENUM('percent', 'amount') NOT NULL,
    discount_value DECIMAL(15,2) UNSIGNED NOT NULL,
    max_discount_amount DECIMAL(15,2) UNSIGNED NULL,
    min_order_amount DECIMAL(15,2) UNSIGNED NULL,
    usage_limit_total INT UNSIGNED NULL,
    usage_limit_per_user INT UNSIGNED NULL,
    starts_at DATETIME NOT NULL,
    ends_at DATETIME NOT NULL,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT chk_discount_percent CHECK (discount_type <> 'percent' OR discount_value <= 100),
    CONSTRAINT chk_discount_date CHECK (ends_at > starts_at)
) ENGINE = InnoDB;

INSERT INTO phieu_giam_gia (id, ma_phieu, discount_type, discount_value, max_discount_amount, min_order_amount, usage_limit_total, usage_limit_per_user, starts_at, ends_at, is_active) VALUES
(1, 'WELCOME100', 'amount', 100000, NULL, 500000, 5000, 1, '2026-01-01 00:00:00', '2026-12-31 23:59:59', 1),
(2, 'PERFUME10', 'percent', 10, 350000, 1500000, 2000, 2, '2026-06-01 00:00:00', '2026-12-31 23:59:59', 1),
(3, 'SCENT15', 'percent', 15, 500000, 3000000, 1000, 2, '2026-07-01 00:00:00', '2026-09-30 23:59:59', 1),
(4, 'FREESHIP50', 'amount', 50000, NULL, 500000, 5000, 3, '2026-01-01 00:00:00', '2026-12-31 23:59:59', 1),
(5, 'WEEKEND20', 'percent', 20, 600000, 4000000, 500, 1, '2026-08-01 00:00:00', '2026-08-31 23:59:59', 1),
(6, 'GIFT200', 'amount', 200000, NULL, 2500000, 500, 1, '2026-08-01 00:00:00', '2026-12-31 23:59:59', 1);

-- ============================================================================
-- 10. BẢNG don_hang
-- ============================================================================
CREATE TABLE don_hang (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    ma_don_hang VARCHAR(50) NOT NULL UNIQUE,
    id_user BIGINT UNSIGNED NOT NULL,
    trang_thai ENUM('pending', 'confirmed', 'shipping', 'delivered', 'cancelled', 'refunded') NOT NULL DEFAULT 'pending',
    thoi_diem_dat_hang DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    phuong_thuc_thanh_toan ENUM('cod', 'vnpay', 'momo', 'stripe') NOT NULL,
    trang_thai_thanh_toan ENUM('unpaid', 'paid', 'failed', 'refunded', 'partial_refund') NOT NULL DEFAULT 'unpaid',
    thoi_diem_thanh_toan DATETIME NULL,
    so_tien_thanh_toan DECIMAL(15,2) UNSIGNED NULL,
    ma_giao_dich VARCHAR(255) NULL,
    ten_nguoi_nhan VARCHAR(150) NOT NULL,
    dien_thoai_nguoi_nhan VARCHAR(20) NOT NULL,
    dia_chi_nguoi_nhan VARCHAR(500) NOT NULL,
    phi_giao_hang DECIMAL(15,2) UNSIGNED NOT NULL DEFAULT 0,
    id_phieu_giam_gia BIGINT UNSIGNED NULL,
    ma_giam_gia VARCHAR(50) NULL,
    tong_tien_cuoi_cung DECIMAL(15,2) UNSIGNED NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT fk_don_hang_user FOREIGN KEY (id_user) REFERENCES users(id),
    CONSTRAINT fk_don_hang_phieu FOREIGN KEY (id_phieu_giam_gia) REFERENCES phieu_giam_gia(id) ON DELETE SET NULL
) ENGINE = InnoDB;

INSERT INTO don_hang (id, ma_don_hang, id_user, trang_thai, thoi_diem_dat_hang, phuong_thuc_thanh_toan, trang_thai_thanh_toan, thoi_diem_thanh_toan, so_tien_thanh_toan, ma_giao_dich, ten_nguoi_nhan, dien_thoai_nguoi_nhan, dia_chi_nguoi_nhan, phi_giao_hang, id_phieu_giam_gia, ma_giam_gia, tong_tien_cuoi_cung) VALUES
(1, 'DH20260801-0001', 2, 'delivered', '2026-08-01 09:15:00', 'cod', 'paid', '2026-08-03 14:20:00', 3780000, NULL, 'Nguyễn Minh Anh', '0901000002', 'Thủ Đức, TP.HCM', 30000, 1, 'WELCOME100', 3780000),
(2, 'DH20260802-0002', 3, 'delivered', '2026-08-02 10:30:00', 'vnpay', 'paid', '2026-08-02 10:32:00', 7980000, 'VNP202608020001', 'Trần Quang Huy', '0901000003', 'Bình Thạnh, TP.HCM', 30000, 2, 'PERFUME10', 7980000),
(3, 'DH20260805-0003', 4, 'shipping', '2026-08-05 16:00:00', 'momo', 'paid', '2026-08-05 16:02:00', 6700000, 'MOMO20260805003', 'Lê Thanh Hà', '0901000004', 'Quận 7, TP.HCM', 0, 3, 'SCENT15', 6700000),
(4, 'DH20260810-0004', 5, 'confirmed', '2026-08-10 08:50:00', 'cod', 'unpaid', NULL, 0, NULL, 'Phạm Hoàng Nam', '0901000005', 'Gò Vấp, TP.HCM', 30000, NULL, NULL, 4680000),
(5, 'DH20260812-0005', 6, 'delivered', '2026-08-12 13:25:00', 'vnpay', 'paid', '2026-08-12 13:27:00', 9780000, 'VNP202608120005', 'Võ Ngọc Mai', '0901000006', 'Quận 3, TP.HCM', 30000, 5, 'WEEKEND20', 9780000),
(6, 'DH20260817-0006', 2, 'pending', '2026-08-17 10:40:00', 'cod', 'unpaid', NULL, 0, NULL, 'Nguyễn Minh Anh', '0901000002', 'Thủ Đức, TP.HCM', 30000, 6, 'GIFT200', 6930000);

-- ============================================================================
-- 11. BẢNG chi_tiet_don_hang
-- ============================================================================
CREATE TABLE chi_tiet_don_hang (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_don_hang BIGINT UNSIGNED NOT NULL,
    id_san_pham BIGINT UNSIGNED NOT NULL,
    gia DECIMAL(15,2) UNSIGNED NOT NULL,
    so_luong INT UNSIGNED NOT NULL DEFAULT 1,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_chi_tiet_don_hang FOREIGN KEY (id_don_hang) REFERENCES don_hang(id) ON DELETE CASCADE,
    CONSTRAINT fk_chi_tiet_san_pham FOREIGN KEY (id_san_pham) REFERENCES san_pham(id),
    CONSTRAINT uq_chi_tiet_don_hang UNIQUE (id_don_hang, id_san_pham),
    CONSTRAINT chk_chi_tiet_so_luong CHECK (so_luong > 0)
) ENGINE = InnoDB;

INSERT INTO chi_tiet_don_hang (id, id_don_hang, id_san_pham, gia, so_luong) VALUES
(1, 1, 1, 3850000, 1),
(2, 2, 2, 4150000, 2),
(3, 3, 3, 3650000, 1),
(4, 3, 4, 3550000, 1),
(5, 4, 5, 4650000, 1),
(6, 5, 6, 6200000, 1),
(7, 5, 2, 4150000, 1),
(8, 6, 4, 3550000, 2);

-- ============================================================================
-- THÊM 60 SẢN PHẨM NƯỚC HOA MẪU (ID 7 -> 66)
-- ============================================================================

-- Đợt 1: Thêm 20 sản phẩm (ID 7 -> 26)
INSERT INTO san_pham (
    id, ten_san_pham, slug, gia, sku, so_luong_ton_kho, noi_bat, so_lan_xem, trang_thai, hinh_chinh,
    id_danh_muc, id_thuong_hieu, mo_ta_ngan, mo_ta_dai,
    nhom_huong, nong_do, dung_tich_ml, gioi_tinh, huong_dau, huong_giua, huong_cuoi,
    do_luu_huong, do_toa_huong, phong_cach, dip_su_dung, mua_phu_hop, xuat_xu,
    huong_dan_su_dung, ghi_chu_bao_quan
) VALUES
(7, 'Chanel Allure Homme Sport EDT', 'chanel-allure-homme-sport-edt', 3450000, 'CH-ALLURE-100', 28, 1, 1340, 'hien', '/images/products/allure-homme-sport.jpg',
 1, 1, 'Nước hoa nam thể thao năng động, tươi mát với hương cam biển.', 'Allure Homme Sport kết hợp vị mặn mà của gió biển cùng cam quýt sảng khoái và đậu tonka nam tính.',
 'Gỗ cay nồng (Woody Spicy)', 'EDT', 100, 'nam', 'Cam, Hương biển, Aldehydes, Quýt đỏ', 'Tiêu đen, Hoa cam Neroli, Gỗ tuyết tùng', 'Đậu tonka, Vani, Xạ hương trắng, Hổ phách',
 '6 - 8 giờ', 'vua', 'nang_dong,tre_trung,nam_tinh', 'di_lam,the_thao,di_choi', 'xuan,ha', 'Pháp',
 'Xịt lên cổ, cổ tay và vùng ngực trước khi vận động hoặc đi làm.', 'Bảo quản nơi thoáng mát, tránh ánh nắng.'),

(8, 'Chanel No.5 EDP', 'chanel-no-5-edp', 4350000, 'CH-NO5-100', 20, 1, 1780, 'hien', '/images/products/chanel-no5-edp.jpg',
 2, 1, 'Huyền thoại nước hoa nữ hương hoa cỏ Aldehyde cổ điển.', 'Chanel No.5 là biểu tượng vượt thời gian của sự quý phái với bó hoa hồng tháng Năm, hoa nhài Grasse và hương phấn mịn.',
 'Hoa cỏ Aldehyde (Floral Aldehyde)', 'EDP', 100, 'nu', 'Aldehydes, Hoa ngọc lan tây, Hoa cam Neroli', 'Hoa nhài, Hoa hồng tháng Năm, Hoa diên vĩ', 'Gỗ đàn hương, Vani, Cỏ hương bài, Hổ phách',
 '8 - 12 giờ', 'xa', 'co_dien,quy_phai,sang_trong', 'du_tiec,su_kien,hen_ho', 'thu,dong', 'Pháp',
 'Xịt nhẹ một làn sương mỏng lên cổ và sau tai.', 'Tránh để gần nguồn nhiệt cao.'),

(9, 'Chanel Chance Eau Tendre EDP', 'chanel-chance-eau-tendre-edp', 4050000, 'CH-TENDRE-100', 24, 1, 1560, 'hien', '/images/products/chance-eau-tendre.jpg',
 2, 1, 'Nước hoa nữ ngọt dịu, trong trẻo với hương mộc qua và hoa hồng.', 'Chance Eau Tendre EDP mang vẻ đẹp dịu dàng, lãng mạn và nữ tính, cực kỳ dễ dùng hàng ngày.',
 'Hoa cỏ trái cây (Floral Fruity)', 'EDP', 100, 'nu', 'Quả mộc qua, Quả bưởi', 'Hoa hồng, Hoa nhài', 'Xạ hương trắng',
 '6 - 8 giờ', 'vua', 'diu_dang,nu_tinh,thanh_lich', 'di_lam,hang_ngay,hen_ho', 'xuan,ha,thu', 'Pháp',
 'Xịt lên cổ tay và hai bên cổ sau khi dưỡng ẩm da.', 'Đậy nắp kín sau mỗi lần dùng.'),

(10, 'Chanel Gabrielle Essence EDP', 'chanel-gabrielle-essence-edp', 4200000, 'CH-GABRIELLE-100', 18, 0, 890, 'hien', '/images/products/chanel-gabrielle.jpg',
 2, 1, 'Hương hoa trắng rực rỡ tôn vinh vẻ đẹp tự do của người phụ nữ.', 'Sự hòa quyện lấp lánh của hoa huệ Grasse, hoa nhài, ngọc lan tây và hoa cam trên nền gỗ đàn hương ấm.',
 'Hoa cỏ gỗ xạ hương (Floral Woody Musk)', 'EDP', 100, 'nu', 'Cam chanh, Quả đào, Quả lý chua đen', 'Hoa trắng, Hoa huệ, Ngọc lan tây, Hoa nhài', 'Xạ hương, Gỗ đàn hương, Vani',
 '7 - 9 giờ', 'vua', 'rang_ro,sang_trong,tu_tin', 'di_lam,du_tiec,hen_ho', 'xuan,thu', 'Pháp',
 'Xịt cách cơ thể 15-20cm để hương hoa lan tỏa đều.', 'Bảo quản nơi khô ráo, tránh ẩm.'),

(11, 'Dior Homme Intense EDP', 'dior-homme-intense-edp', 3750000, 'DI-HOMME-INT-100', 19, 1, 1620, 'hien', '/images/products/dior-homme-intense.jpg',
 1, 2, 'Nước hoa nam hương hoa diên vĩ sang trọng, trầm ấm và tinh tế.', 'Một kiệt tác hương gỗ phấn với hoa diên vĩ Tuscany, hạt vông vang và gỗ tuyết tùng Virginia đầy chiều sâu.',
 'Hương gỗ hoa cỏ xạ hương (Woody Floral Musk)', 'EDP', 100, 'nam', 'Hoa oải hương', 'Hoa diên vĩ (Iris), Hạt vông vang, Quả lê', 'Gỗ tuyết tùng Virginia, Cỏ hương bài',
 '8 - 12 giờ', 'vua', 'lich_lam,trung_thanh,quyen_ru', 'hen_ho,du_tiec,su_kien', 'thu,dong', 'Pháp',
 'Xịt lên vùng cổ và sau gáy trong những buổi tối se lạnh.', 'Bảo quản nơi mát, tránh ánh sáng trực tiếp.'),

(12, 'Dior J''adore EDP', 'dior-jadore-edp', 3950000, 'DI-JADORE-100', 26, 1, 1490, 'hien', '/images/products/dior-jadore-edp.jpg',
 2, 2, 'Bó hoa vàng lộng lẫy mang đậm nét nữ tính và kiêu sa.', 'J''adore kết hợp hài hòa giữa quả lê mọng nước, hoa nhài Sambac, hoa hồng Damask và ngọc lan tây quý giá.',
 'Hoa cỏ trái cây (Floral Fruity)', 'EDP', 100, 'nu', 'Quả lê, Dưa gang, Hoa mộc lan, Quả đào', 'Hoa nhài, Hoa linh lan, Hoa huệ, Hoa hồng', 'Xạ hương, Vani, Quả mâm xôi đen, Gỗ tuyết tùng',
 '7 - 10 giờ', 'vua', 'kieu_sa,nu_tinh,sang_trong', 'di_lam,du_tiec,hen_ho', 'xuan,thu', 'Pháp',
 'Xịt lên điểm mạch đập hoặc nhẹ lên vạt áo lụa.', 'Tránh đặt gần cửa sổ có nắng gắt.'),

(13, 'Dior Miss Dior Blooming Bouquet EDT', 'dior-miss-dior-blooming-bouquet-edt', 3350000, 'DI-MISS-BLOOM-100', 32, 1, 1710, 'hien', '/images/products/miss-dior-blooming.jpg',
 2, 2, 'Hương hoa mẫu đơn và hoa hồng tươi trẻ như khu vườn mùa xuân.', 'Miss Dior Blooming Bouquet mang lại cảm giác ngọt ngào, nhẹ nhàng và trong veo dành cho những cô gái yêu sự tinh khôi.',
 'Hoa cỏ (Floral)', 'EDT', 100, 'nu', 'Quýt Sicily', 'Hoa mẫu đơn hồng, Hoa hồng Damask, Quả mơ', 'Xạ hương trắng',
 '4 - 6 giờ', 'gan', 'ngot_ngao,tre_trung,trong_treo', 'di_hoc,di_lam,hen_ho', 'xuan,ha', 'Pháp',
 'Xịt 3-4 lần lên cổ tay, sau tai và tóc.', 'Bảo quản nơi thoáng mát, đậy kín nắp.'),

(14, 'Dior Fahrenheit EDT', 'dior-fahrenheit-edt', 3250000, 'DI-FAHRENHEIT-100', 15, 0, 940, 'hien', '/images/products/dior-fahrenheit.jpg',
 1, 2, 'Hương da thuộc và lá hoa tím kinh điển, mạnh mẽ và đầy bản lĩnh.', 'Fahrenheit nổi bật với cấu trúc tương phản giữa sự mát lạnh của lá tím và nét nóng bỏng của da thuộc, nhục đậu khấu.',
 'Hương da thuộc gỗ (Woody Floral Musk)', 'EDT', 100, 'nam', 'Hoa nhục đậu khấu, Oải hương, Gỗ tuyết tùng, Quýt', 'Lá hoa tím, Nhục đậu khấu, Gỗ đàn hương', 'Da thuộc, Cỏ hương bài, Xạ hương, Hổ phách',
 '7 - 10 giờ', 'xa', 'ban_linh,co_dien,manh_me', 'di_choi,du_tiec,gap_doi_tac', 'thu,dong', 'Pháp',
 'Xịt 2 lần lên vùng cổ và ngực.', 'Giữ ở nơi khô ráo, tránh nhiệt độ cao.'),

(15, 'Jo Malone Wood Sage & Sea Salt', 'jo-malone-wood-sage-sea-salt', 3550000, 'JM-WOODSAGE-100', 27, 1, 1650, 'hien', '/images/products/jm-wood-sage.jpg',
 3, 3, 'Hương muối biển khoáng đạt và cây xô thơm đầy phóng khoáng.', 'Gợi nhớ những cơn gió ven biển nước Anh, Wood Sage & Sea Salt đem lại cảm giác tự do, thanh sạch và cực kỳ dễ chịu.',
 'Hương thảo mộc biển (Aromatic)', 'EDC', 100, 'unisex', 'Hạt vông vang', 'Muối biển, Tảo đỏ', 'Cây xô thơm, Bưởi nhẹ',
 '4 - 6 giờ', 'gan', 'phong_khoang,tu_nhien,tinh_te', 'di_lam,hang_ngay,du_lich', 'xuan,ha,thu', 'Anh',
 'Xịt đều lên cổ tay và quần áo; có thể phối cùng English Pear.', 'Bảo quản nơi mát mẻ, tránh ánh nắng.'),

(16, 'Jo Malone Peony & Blush Suede', 'jo-malone-peony-blush-suede', 3550000, 'JM-PEONY-100', 21, 0, 1080, 'hien', '/images/products/jm-peony-suede.jpg',
 2, 3, 'Hương hoa mẫu đơn nở rộ quyện táo đỏ và da lộn mềm mại.', 'Sự duyên dáng quyến rũ của hoa mẫu đơn kết hợp nét ngọt giòn của táo đỏ và lớp nền da lộn sang trọng.',
 'Hoa cỏ (Floral)', 'EDC', 100, 'nu', 'Táo đỏ', 'Hoa mẫu đơn, Hoa nhài, Hoa cẩm chướng, Hoa hồng', 'Da lộn mềm',
 '5 - 7 giờ', 'vua', 'duyen_dang,nu_tinh,lang_man', 'hen_ho,di_lam,du_tiec', 'xuan,thu', 'Anh',
 'Xịt lên cổ tay và sau gáy.', 'Đậy nắp kín, bảo quản nơi khô ráo.'),

(17, 'Jo Malone Lime Basil & Mandarin', 'jo-malone-lime-basil-mandarin', 3490000, 'JM-LIME-100', 19, 0, 870, 'hien', '/images/products/jm-lime-basil.jpg',
 3, 3, 'Mùi hương đặc trưng của Jo Malone với chanh xanh, húng quế và quýt.', 'Hương citrus hiện đại, sảng khoái và sắc nét với vị cay nhẹ của húng quế tiêu và cỏ xạ hương trắng.',
 'Cam chanh thảo mộc (Citrus Aromatic)', 'EDC', 100, 'unisex', 'Chanh xanh, Quýt hồng, Cam bergamot', 'Húng quế, Cỏ xạ hương, Hoa tử đinh hương', 'Cỏ hương bài, Hoắc hương',
 '4 - 6 giờ', 'vua', 'tuoi_mat,hien_dai,tinh_tao', 'di_lam,hang_ngay,du_lich', 'xuan,ha', 'Anh',
 'Xịt lên cổ tay và cổ vào buổi sáng.', 'Tránh ánh nắng trực tiếp.'),

(18, 'Jo Malone Myrrh & Tonka Intense', 'jo-malone-myrrh-tonka-intense', 4850000, 'JM-MYRRH-100', 14, 1, 1190, 'hien', '/images/products/jm-myrrh-tonka.jpg',
 4, 3, 'Dòng Cologne Intense đậm đà với nhựa thơm một dược và đậu tonka.', 'Hương thơm phương Đông ấm áp, béo ngậy và sâu lắng lấy cảm hứng từ cát vàng sa mạc Namibia.',
 'Hương phương Đông (Amber)', 'EDP', 100, 'unisex', 'Hoa oải hương', 'Nhựa thơm một dược (Myrrh)', 'Đậu tonka, Vani, Hạnh nhân',
 '8 - 10 giờ', 'xa', 'am_ap,quyen_ru,sang_trong', 'hen_ho,du_tiec,buoi_toi', 'thu,dong', 'Anh',
 'Xịt 2-3 lần vào các điểm mạch đập khi trời mát.', 'Bảo quản nơi tối và khô thoáng.'),

(19, 'Diptyque Tam Dao EDP', 'diptyque-tam-dao-edp', 4750000, 'DP-TAMDAO-75', 22, 1, 1740, 'hien', '/images/products/diptyque-tam-dao.jpg',
 4, 4, 'Hương gỗ đàn hương thiền định lấy cảm hứng từ rừng núi Tam Đảo.', 'Tam Dao EDP mang lại sự bình yên, tĩnh tại với gỗ đàn hương Mysore kem mịn, gỗ tuyết tùng và chanh xanh dịu nhẹ.',
 'Hương gỗ (Woody)', 'EDP', 75, 'unisex', 'Gỗ hồng, Cây bách, Hoa sim, Chanh xanh', 'Gỗ đàn hương, Gỗ tuyết tùng', 'Xạ hương trắng, Hổ phách, Gia vị nhẹ',
 '7 - 9 giờ', 'vua', 'tinh_tai,thanh_lich,nghe_thuat', 'di_lam,doc_sach,hang_ngay', 'xuan,thu,dong', 'Pháp',
 'Xịt lên cổ tay và ngực để thư giãn tinh thần.', 'Bảo quản nơi thoáng mát, tránh ánh nắng.'),

(20, 'Diptyque Do Son EDP', 'diptyque-do-son-edp', 4750000, 'DP-DOSON-75', 20, 1, 1590, 'hien', '/images/products/diptyque-do-son.jpg',
 4, 4, 'Hương hoa huệ trắng quyến rũ gợi nhớ vùng biển Đồ Sơn Việt Nam.', 'Do Son EDP tái hiện mùi hoa huệ trắng ướp gió biển mát lành, vừa nồng nàn sang trọng vừa thanh thoát tự nhiên.',
 'Hoa cỏ (Floral)', 'EDP', 75, 'nu', 'Hoa cam Châu Phi, Hoa hồng, Hoa diên vĩ', 'Hoa huệ trắng, Tiêu hồng', 'An tức hương, Xạ hương',
 '7 - 10 giờ', 'xa', 'quyen_ru,thanh_lich,nu_tinh', 'hen_ho,du_tiec,di_lam', 'xuan,ha,thu', 'Pháp',
 'Xịt nhẹ lên sau tai và cổ tay.', 'Đậy nắp sau khi sử dụng, tránh nhiệt cao.'),

(21, 'Diptyque Fleur de Peau EDP', 'diptyque-fleur-de-peau-edp', 4850000, 'DP-FLEURPEAU-75', 18, 1, 1460, 'hien', '/images/products/diptyque-fleur-de-peau.jpg',
 4, 4, 'Mùi hương da thịt xạ hương và hoa diên vĩ mềm mại, gần gũi.', 'Fleur de Peau là bản tình ca xạ hương sạch sẽ, tinh tế như mùi da thịt tự nhiên pha chút tiêu hồng và hạt vông vang.',
 'Hoa cỏ Aldehyde xạ hương (Floral Aldehyde)', 'EDP', 75, 'unisex', 'Aldehydes, Tiêu hồng, Bạch chỉ, Cam bergamot', 'Hoa diên vĩ, Hoa hồng Thổ Nhĩ Kỳ', 'Xạ hương, Hạt vông vang, Gỗ hổ phách, Da thuộc nhẹ',
 '8 - 10 giờ', 'gan', 'tinh_te,sach_se,goi_cam', 'di_lam,hang_ngay,hen_ho', 'xuan,thu,dong', 'Pháp',
 'Xịt trực tiếp lên da ấm sau khi tắm để mùi hương tệp vào da.', 'Bảo quản ở nhiệt độ phòng.'),

(22, 'Diptyque Orpheon EDP', 'diptyque-orpheon-edp', 4900000, 'DP-ORPHEON-75', 15, 1, 1320, 'hien', '/images/products/diptyque-orpheon.jpg',
 4, 4, 'Tái hiện không gian câu lạc bộ jazz Paris với quả bách xù và đậu tonka.', 'Orpheon mang hơi thở cổ điển sang trọng của gỗ tuyết tùng, khói phấn nhẹ, hoa nhài và đậu tonka ngọt ấm.',
 'Hương gỗ Síp (Woody Chypre)', 'EDP', 75, 'unisex', 'Quả bách xù', 'Hoa nhài', 'Hương phấn, Gỗ tuyết tùng, Đậu tonka',
 '8 - 10 giờ', 'vua', 'sang_trong,co_dien,ca_tinh', 'di_lam,hen_ho,du_tiec', 'xuan,thu,dong', 'Pháp',
 'Xịt 2-3 lần vào cổ và cổ tay.', 'Tránh ánh nắng mặt trời trực tiếp.'),

(23, 'Tom Ford Black Orchid EDP', 'tom-ford-black-orchid-edp', 4600000, 'TF-BLACKORCHID-100', 17, 1, 1410, 'hien', '/images/products/tf-black-orchid.jpg',
 3, 5, 'Hương hoa lan đen, nấm truffle và sô cô la đen đầy ma mị.', 'Black Orchid là biểu tượng của sự táo bạo và bí ẩn, cực kỳ nổi bật trong các buổi tiệc đêm sang trọng.',
 'Hoa cỏ phương Đông (Amber Floral)', 'EDP', 100, 'unisex', 'Nấm Truffle, Hoa sơn chi, Lý chua đen, Ngọc lan tây', 'Hoa lan đen, Gia vị, Hoa sen, Trái cây', 'Sô cô la Mexico, Hoắc hương, Vani, Nhang trầm',
 '10 - 12 giờ', 'xa', 'bi_an,tao_bao,quyen_ru', 'du_tiec,buoi_toi,su_kien', 'thu,dong', 'Mỹ',
 'Chỉ cần xịt 1-2 lần vì độ đậm đặc và tỏa hương rất cao.', 'Bảo quản nơi tối, mát.'),

(24, 'Tom Ford Tobacco Vanille EDP', 'tom-ford-tobacco-vanille-edp', 6450000, 'TF-TOBACCO-50', 12, 1, 1580, 'hien', '/images/products/tf-tobacco-vanille.jpg',
 4, 5, 'Sự kết hợp xa xỉ giữa lá thuốc lá ấm áp và vani ngọt ngào.', 'Lấy cảm hứng từ những câu lạc bộ quý ông London, Tobacco Vanille nồng nàn hương gia vị, ca cao và trái cây khô.',
 'Phương Đông cay nồng (Amber Spicy)', 'EDP', 50, 'unisex', 'Lá thuốc lá, Gia vị cay', 'Vani, Ca cao, Đậu tonka, Hoa thuốc lá', 'Trái cây sấy khô, Hương gỗ',
 'Trên 12 giờ', 'xa', 'xa_hoa,am_ap,dang_cap', 'du_tiec,hen_ho,mua_dong', 'thu,dong', 'Mỹ',
 'Xịt nhẹ lên cổ áo khoác hoặc cổ tay vào mùa lạnh.', 'Đậy nắp chắc chắn, tránh nơi có nhiệt độ cao.'),

(25, 'Maison Francis Kurkdjian Baccarat Rouge 540 EDP', 'mfk-baccarat-rouge-540-edp', 7950000, 'MFK-BR540-70', 15, 1, 2450, 'hien', '/images/products/mfk-br540-edp.jpg',
 4, 6, 'Siêu phẩm nước hoa niche hương nghệ tây, long diên hương và gỗ tuyết tùng.', 'Baccarat Rouge 540 gây nghiện toàn cầu với hiệu ứng mùi kẹo bông sang trọng, khoáng đạt và độ bám tỏa xuất sắc.',
 'Hoa cỏ phương Đông (Amber Floral)', 'EDP', 70, 'unisex', 'Nghệ tây (Saffron), Hoa nhài', 'Gỗ hổ phách (Amberwood), Long diên hương', 'Nhựa linh sam, Gỗ tuyết tùng',
 'Trên 12 giờ', 'xa', 'xa_hoa,dang_cap,thu_hut', 'du_tiec,su_kien,hen_ho', 'xuan,thu,dong', 'Pháp',
 'Xịt 2 lần lên cổ và gáy, tránh xịt quá gần mũi để không bị mất cảm giác mùi.', 'Bảo quản nơi khô ráo, tránh ánh sáng.'),

(26, 'Maison Francis Kurkdjian Aqua Universalis EDT', 'mfk-aqua-universalis-edt', 5250000, 'MFK-AQUAUNI-70', 16, 0, 960, 'hien', '/images/products/mfk-aqua-universalis.jpg',
 3, 6, 'Hương cam chanh và hoa trắng tinh khôi như áo sơ mi mới giặt.', 'Aqua Universalis là định nghĩa của sự sạch sẽ, thanh lịch và sáng sủa cho cả nam và nữ.',
 'Cam chanh thơm mát (Citrus Aromatic)', 'EDT', 70, 'unisex', 'Chanh vàng Amalfi, Cam bergamot, Cam ngọt', 'Hoa linh lan, Hoa cam trắng', 'Xạ hương gỗ sáng',
 '5 - 7 giờ', 'vua', 'sach_se,tinh_khoi,thanh_lich', 'di_lam,hang_ngay,mua_he', 'xuan,ha', 'Pháp',
 'Xịt đều lên da và áo sơ mi để tăng độ tươi mát.', 'Bảo quản nơi thoáng mát.');

-- Đợt 2: Thêm 20 sản phẩm tiếp theo (ID 27 -> 46)
INSERT INTO san_pham (
    id, ten_san_pham, slug, gia, sku, so_luong_ton_kho, noi_bat, so_lan_xem, trang_thai, hinh_chinh,
    id_danh_muc, id_thuong_hieu, mo_ta_ngan, mo_ta_dai,
    nhom_huong, nong_do, dung_tich_ml, gioi_tinh, huong_dau, huong_giua, huong_cuoi,
    do_luu_huong, do_toa_huong, phong_cach, dip_su_dung, mua_phu_hop, xuat_xu,
    huong_dan_su_dung, ghi_chu_bao_quan
) VALUES
(27, 'Chanel Bleu de Chanel Parfum', 'chanel-bleu-de-chanel-parfum', 4550000, 'CH-BLEU-PARFUM-100', 18, 1, 1420, 'hien', '/images/products/bleu-de-chanel-parfum.jpg',
 1, 1, 'Phiên bản đậm đặc nhất của Bleu de Chanel với gỗ đàn hương mượt mà.', 'Bleu de Chanel Parfum mang chiều sâu trầm tĩnh, chín chắn và sang trọng hơn với nồng độ tinh dầu cao.',
 'Gỗ thơm (Woody Aromatic)', 'Extrait', 100, 'nam', 'Vỏ chanh vàng, Cam bergamot, Bạc hà', 'Hoa oải hương, Hoa phong lữ, Hương xanh, Dứa', 'Gỗ đàn hương New Caledonia, Gỗ tuyết tùng, Đậu tonka',
 '9 - 12 giờ', 'vua', 'chin_chan,dang_cap,nam_tinh', 'du_tiec,gap_doi_tac,hen_ho', 'thu,dong', 'Pháp',
 'Xịt 2-3 lần vào cổ tay và hai bên cổ.', 'Bảo quản nơi khô thoáng, tránh nắng.'),

(28, 'Chanel Platinum Egoiste EDT', 'chanel-platinum-egoiste-edt', 3350000, 'CH-PLATINUM-100', 15, 0, 810, 'hien', '/images/products/chanel-platinum-egoiste.jpg',
 1, 1, 'Hương thảo mộc cổ điển sắc bén dành cho quý ông lịch lãm.', 'Platinum Egoiste nổi bật với hương oải hương, hương thảo và rêu sồi mang phong thái chỉn chu, chuyên nghiệp.',
 'Hương gỗ hoa cỏ xạ hương (Woody Floral Musk)', 'EDT', 100, 'nam', 'Oải hương, Hương thảo, Hoa cam Neroli', 'Phong lữ, Xô thơm, Hoa nhài', 'Rêu sồi, Cỏ hương bài, Gỗ tuyết tùng, Đàn hương',
 '7 - 9 giờ', 'vua', 'chi_chu,co_dien,nam_tinh', 'di_lam,cong_so,gap_doi_tac', 'xuan,ha,thu', 'Pháp',
 'Xịt lên cổ và cổ tay vào buổi sáng đi làm.', 'Tránh để trong phòng tắm ẩm ướt.'),

(29, 'Chanel Coco Noir EDP', 'chanel-coco-noir-edp', 4300000, 'CH-COCONOIR-100', 14, 0, 920, 'hien', '/images/products/chanel-coco-noir.jpg',
 2, 1, 'Vẻ đẹp huyền bí của đêm Venice với bưởi, hoa hồng và hoắc hương.', 'Coco Noir là phiên bản trầm lắng và bí ẩn hơn của dòng Coco, tôn lên nét quyền lực và quyến rũ của phái đẹp.',
 'Hoa cỏ gỗ xạ hương (Amber Woody)', 'EDP', 100, 'nu', 'Bưởi, Cam bergamot, Cam ngọt', 'Hoa hồng, Hoa phong lữ, Hoa nhài, Hoa thủy tiên', 'Hoắc hương, Đàn hương, Nhũ hương, Đậu tonka, Vani',
 '8 - 10 giờ', 'vua', 'bi_an,quyen_luc,sang_trong', 'du_tiec,buoi_toi,hen_ho', 'thu,dong', 'Pháp',
 'Xịt lên điểm mạch đập vào buổi tối.', 'Bảo quản trong hộp hoặc nơi tránh ánh sáng.'),

(30, 'Chanel Chance Eau Fraiche EDT', 'chanel-chance-eau-fraiche-edt', 3650000, 'CH-FRAICHE-100', 22, 0, 1050, 'hien', '/images/products/chance-eau-fraiche.jpg',
 2, 1, 'Làn gió mùa hè tươi mát từ thanh yên, hoa nhài và gỗ tếch.', 'Chance Eau Fraiche mang năng lượng tích cực, sắc sảo nhưng vẫn đầy nữ tính cho những ngày nắng ấm.',
 'Hương hoa cỏ Síp (Chypre Floral)', 'EDT', 100, 'nu', 'Chanh vàng, Gỗ tuyết tùng, Thanh yên', 'Lục bình, Tiêu hồng, Hoa nhài', 'Gỗ tếch, Hoa diên vĩ, Hổ phách, Hoắc hương, Xạ hương trắng',
 '6 - 8 giờ', 'vua', 'tuoi_mat,nang_dong,thanh_lich', 'di_lam,hang_ngay,du_lich', 'xuan,ha', 'Pháp',
 'Xịt lên cổ tay và gáy trước khi ra ngoài.', 'Đậy nắp sau khi sử dụng.'),

(31, 'Dior Sauvage Elixir', 'dior-sauvage-elixir', 4950000, 'DI-SAUVAGE-ELIXIR-60', 16, 1, 1890, 'hien', '/images/products/dior-sauvage-elixir.jpg',
 1, 2, 'Tinh chất đậm đặc đầy uy lực với quế, bạch đậu khấu và oải hương.', 'Sauvage Elixir mang sức mạnh lưu tỏa đáng kinh ngạc, kết hợp gia vị cay ấm cùng gỗ đàn hương và cam thảo.',
 'Hương thơm thảo mộc (Aromatic)', 'Extrait', 60, 'nam', 'Quế, Nhục đậu khấu, Bạch đậu khấu, Bưởi', 'Hoa oải hương', 'Cam thảo, Gỗ đàn hương, Hổ phách, Hoắc hương, Cỏ hương bài',
 'Trên 12 giờ', 'xa', 'uy_luc,nam_tinh,cuon_hut', 'du_tiec,buoi_toi,mua_dong', 'thu,dong', 'Pháp',
 'Chỉ cần 1-2 nhát xịt lên cổ vì độ đậm đặc cực cao.', 'Bảo quản nơi khô ráo, thoáng mát.'),

(32, 'Dior Hypnotic Poison EDT', 'dior-hypnotic-poison-edt', 3450000, 'DI-HYPNOTIC-100', 18, 1, 1210, 'hien', '/images/products/dior-hypnotic-poison.jpg',
 2, 2, 'Hương vani hạnh nhân ngọt ngào, quyến rũ đầy mê hoặc.', 'Hypnotic Poison mang nét ngọt béo ấm áp của hạnh nhân đắng, hoa nhài Sambac và vani phương Đông khó cưỡng.',
 'Vani phương Đông (Amber Vanilla)', 'EDT', 100, 'nu', 'Quả dừa, Quả mận, Quả mơ', 'Gỗ cẩm lai, Hoa nhài, Thì là Ba Tư, Hoa huệ', 'Vani, Hạnh nhân, Gỗ đàn hương, Xạ hương',
 '8 - 10 giờ', 'xa', 'me_hoac,ngot_ngao,quyen_ru', 'hen_ho,du_tiec,buoi_toi', 'thu,dong', 'Pháp',
 'Xịt lên cổ tay và sau tai khi đi tiệc hoặc hẹn hò buổi tối.', 'Tránh nơi có ánh nắng trực tiếp.'),

(33, 'Dior Gris Dior EDP', 'dior-gris-dior-edp', 7200000, 'DI-GRISDIOR-125', 10, 1, 1150, 'hien', '/images/products/dior-gris-dior.jpg',
 4, 2, 'Kiệt tác dòng La Collection Privee hương hoa hồng rêu sồi sang trọng.', 'Gris Dior tái hiện sắc xám biểu tượng của nhà Dior qua sự cân bằng hoàn hảo giữa hoa hồng, cam bergamot và rêu sồi.',
 'Hương Síp hoa cỏ (Chypre Floral)', 'EDP', 125, 'unisex', 'Cam bergamot, Bưởi', 'Hoa hồng, Hoa nhài, Hoa cam, Dâu tây nhẹ', 'Rêu sồi, Hoắc hương, Gỗ tuyết tùng, Đàn hương, Hổ phách',
 '8 - 10 giờ', 'vua', 'sang_trong,nghe_thuat,thanh_lich', 'di_lam,su_kien,hen_ho', 'xuan,thu,dong', 'Pháp',
 'Xịt 2-3 lần lên cổ và cổ tay.', 'Giữ trong hộp gốc để bảo vệ tinh dầu.'),

(34, 'Dior Oud Ispahan EDP', 'dior-oud-ispahan-edp', 7500000, 'DI-OUDISPAHAN-125', 9, 0, 880, 'hien', '/images/products/dior-oud-ispahan.jpg',
 4, 2, 'Hương trầm hương và hoa hồng Damask nồng nàn phong cách Trung Đông.', 'Oud Ispahan mở ra cánh cửa cung điện phương Đông với nhựa labdanum, trầm hương khói và cánh hồng nhung sâu thẳm.',
 'Hoa cỏ phương Đông (Amber Floral)', 'EDP', 125, 'unisex', 'Nhựa Labdanum', 'Hoa hồng Damask, Hoắc hương, Nghệ tây', 'Trầm hương (Oud), Gỗ đàn hương, Gỗ tuyết tùng',
 'Trên 12 giờ', 'xa', 'quyen_luc,sang_trong,bi_an', 'du_tiec,su_kien,buoi_toi', 'thu,dong', 'Pháp',
 'Xịt nhẹ 1-2 lần vào cổ áo hoặc cổ tay.', 'Bảo quản nơi tối và mát.'),

(35, 'Jo Malone Wild Bluebell', 'jo-malone-wild-bluebell', 3490000, 'JM-BLUEBELL-100', 23, 0, 990, 'hien', '/images/products/jm-wild-bluebell.jpg',
 2, 3, 'Hương hoa chuông xanh ngậm sương mai dịu nhẹ và mộng mơ.', 'Wild Bluebell gợi cảm giác khu rừng cổ tích mát lành với hoa chuông xanh, quả hồng và xạ hương trắng tinh khôi.',
 'Hoa cỏ xanh (Floral Green)', 'EDC', 100, 'nu', 'Hoa chuông xanh, Giọt sương, Lá xanh, Đinh hương', 'Quả hồng, Quả đào', 'Xạ hương trắng, Hương phấn nhẹ',
 '4 - 6 giờ', 'gan', 'mong_mo,trong_treo,diu_dang', 'di_hoc,di_lam,hang_ngay', 'xuan,ha', 'Anh',
 'Xịt trực tiếp lên da và tóc để hương lan tỏa nhẹ nhàng.', 'Bảo quản nơi khô ráo.'),

(36, 'Jo Malone Nectarine Blossom & Honey', 'jo-malone-nectarine-blossom-honey', 3550000, 'JM-NECTARINE-100', 20, 0, 930, 'hien', '/images/products/jm-nectarine.jpg',
 2, 3, 'Hương quả xuân đào mọng nước quyện mật ong ngọt thanh.', 'Mùi hương tươi vui lấy cảm hứng từ khu chợ hoa Covent Garden buổi sáng với đào chín, lý chua đen và mật ong hoa keo.',
 'Hoa cỏ trái cây thực phẩm (Floral Fruity Gourmand)', 'EDC', 100, 'nu', 'Hương xanh, Lý chua đen, Tinh dầu lá cam', 'Quả xuân đào, Hoa keo đen', 'Quả đào, Quả mận, Cỏ hương bài',
 '4 - 6 giờ', 'vua', 'tuoi_vui,ngot_thanh,tre_trung', 'hang_ngay,di_choi,hen_ho', 'xuan,ha', 'Anh',
 'Xịt lên cổ tay và gáy vào ban ngày.', 'Tránh ánh nắng trực tiếp.'),

(37, 'Jo Malone Oud & Bergamot Intense', 'jo-malone-oud-bergamot-intense', 4850000, 'JM-OUDBERG-100', 13, 0, 840, 'hien', '/images/products/jm-oud-bergamot.jpg',
 4, 3, 'Sự giao thoa tinh tế giữa trầm hương khói và cam bergamot tươi sáng.', 'Một chai trầm hương cực kỳ dễ dùng ngay cả trong môi trường công sở nhờ nét citrus thanh mát cân bằng.',
 'Hương gỗ phương Đông (Amber)', 'EDP', 100, 'unisex', 'Cam bergamot, Chanh vàng Amalfi, Cam ngọt', 'Gỗ tuyết tùng Virginia', 'Trầm hương (Oud)',
 '7 - 9 giờ', 'vua', 'thanh_lich,hien_dai,sang_trong', 'di_lam,gap_doi_tac,buoi_toi', 'thu,dong', 'Anh',
 'Xịt 2-3 lần lên cổ và cổ tay.', 'Bảo quản ở nhiệt độ phòng.'),

(38, 'Jo Malone Velvet Rose & Oud Intense', 'jo-malone-velvet-rose-oud-intense', 4950000, 'JM-VELVETROSE-100', 14, 1, 1280, 'hien', '/images/products/jm-velvet-rose-oud.jpg',
 4, 3, 'Hoa hồng Damask nhung lụa ôm ấp bởi trầm hương và kẹo nhân hạt.', 'Mùi hương lãng mạn, sâu sắc và lôi cuốn với nét ngọt dịu của praline hòa quyện cánh hồng đen và gỗ oud.',
 'Hoa cỏ phương Đông (Amber Floral)', 'EDP', 100, 'unisex', 'Đinh hương', 'Hoa hồng Damask', 'Trầm hương (Oud), Kẹo Praline',
 '8 - 10 giờ', 'xa', 'lang_man,quyen_ru,sang_trong', 'hen_ho,du_tiec,buoi_toi', 'thu,dong', 'Anh',
 'Xịt lên điểm mạch đập vào buổi tối.', 'Tránh nơi ẩm ướt và ánh nắng gắt.'),

(39, 'Diptyque Eau Capitale EDP', 'diptyque-eau-capitale-edp', 4850000, 'DP-EAUCAPITALE-75', 15, 0, 910, 'hien', '/images/products/diptyque-eau-capitale.jpg',
 4, 4, 'Bản giao hưởng hương Síp hoa hồng và hoắc hương tôn vinh Paris.', 'Eau Capitale mang vẻ đẹp kiêu kỳ của thủ đô ánh sáng với tiêu hồng, hoa hồng tươi và lớp nền hoắc hương sâu sắc.',
 'Hương hoa cỏ Síp (Chypre Floral)', 'EDP', 75, 'unisex', 'Tiêu hồng, Cam bergamot', 'Hoa hồng', 'Hoắc hương',
 '8 - 10 giờ', 'vua', 'kieu_ky,thanh_lich,nghe_thuat', 'di_lam,hen_ho,du_tiec', 'xuan,thu,dong', 'Pháp',
 'Xịt lên cổ và cổ tay.', 'Bảo quản nơi khô thoáng.'),

(40, 'Diptyque Eau Rose EDP', 'diptyque-eau-rose-edp', 4750000, 'DP-EAUROSE-75', 19, 1, 1240, 'hien', '/images/products/diptyque-eau-rose.jpg',
 2, 4, 'Hương hoa hồng tự nhiên sống động kết hợp vải thiều và atiso xanh.', 'Eau Rose EDP mang đến một đóa hồng chân thực từ cánh hoa đến cuống lá, tươi mới và đầy chất thơ.',
 'Hoa cỏ (Floral)', 'EDP', 75, 'nu', 'Quả vải, Lý chua đen', 'Hoa hồng Damask, Hoa hồng Centifolia, Hoa cúc La Mã, Atiso', 'Xạ hương, Hương gỗ nhẹ',
 '7 - 9 giờ', 'vua', 'lang_man,tu_nhien,nu_tinh', 'di_lam,hen_ho,hang_ngay', 'xuan,ha,thu', 'Pháp',
 'Xịt cách da 15cm lên cổ tay và sau tai.', 'Tránh tiếp xúc ánh nắng trực tiếp.'),

(41, 'Diptyque Eau Duelle EDP', 'diptyque-eau-duelle-edp', 4800000, 'DP-EAUDUELLE-75', 14, 0, 970, 'hien', '/images/products/diptyque-eau-duelle.jpg',
 4, 4, 'Hương vani bourbon hun khói tinh tế, không ngọt gắt.', 'Eau Duelle EDP là lựa chọn hoàn hảo cho người yêu vani trưởng thành nhờ sự cân bằng với nhũ hương, tiêu hồng và trà đen.',
 'Vani phương Đông (Amber)', 'EDP', 75, 'unisex', 'Tiêu hồng, Bạch đậu khấu, Quả bách xù', 'Nhũ hương (Olibanum), Trà đen, Cỏ hương bài', 'Vani Bourbon, Hương gỗ ấm',
 '8 - 10 giờ', 'vua', 'am_ap,tinh_te,lang_man', 'hen_ho,doc_sach,mua_dong', 'thu,dong', 'Pháp',
 'Xịt lên cổ và áo len vào những ngày se lạnh.', 'Bảo quản nơi mát mẻ.'),

(42, 'Tom Ford Ombre Leather EDP', 'tom-ford-ombre-leather-edp', 4450000, 'TF-OMBRE-100', 21, 1, 1680, 'hien', '/images/products/tf-ombre-leather.jpg',
 3, 5, 'Hương da thuộc mềm mại kết hợp bạch đậu khấu và hoa nhài Sambac.', 'Ombre Leather mang phong thái tự do, bụi bặm nhưng vô cùng sang trọng, phù hợp cho cả nam và nữ cá tính.',
 'Hương da thuộc (Leather)', 'EDP', 100, 'unisex', 'Bạch đậu khấu', 'Da thuộc, Hoa nhài Sambac', 'Hổ phách, Rêu sồi, Hoắc hương',
 '9 - 12 giờ', 'xa', 'ca_tinh,manh_me,sang_trong', 'di_choi,du_tiec,hen_ho', 'thu,dong', 'Mỹ',
 'Xịt 2 lần lên cổ hoặc áo khoác da.', 'Đậy nắp kỹ, tránh ánh sáng mạnh.'),

(43, 'Tom Ford Lost Cherry EDP', 'tom-ford-lost-cherry-edp', 6800000, 'TF-LOSTCHERRY-50', 13, 1, 1790, 'hien', '/images/products/tf-lost-cherry.jpg',
 4, 5, 'Hương anh đào đen ngâm rượu quyến rũ cùng hạnh nhân đắng và tonka.', 'Lost Cherry là viên kẹo ngọt ngào đầy cám dỗ, mở đầu mọng nước và kết thúc ấm áp với gỗ đàn hương, quế.',
 'Hoa cỏ phương Đông (Amber Floral)', 'EDP', 50, 'unisex', 'Anh đào đen, Rượu mùi anh đào, Hạnh nhân đắng', 'Quả anh đào chua, Mận, Hoa hồng Thổ Nhĩ Kỳ, Hoa nhài', 'Đậu tonka, Vani, Nhựa Peru, Quế, Gỗ đàn hương',
 '7 - 9 giờ', 'vua', 'goi_cam,ngot_ngao,tao_bao', 'hen_ho,du_tiec,buoi_toi', 'thu,dong', 'Mỹ',
 'Xịt lên cổ tay và vùng cổ.', 'Bảo quản nơi tối và khô ráo.'),

(44, 'Tom Ford Neroli Portofino EDP', 'tom-ford-neroli-portofino-edp', 6100000, 'TF-NEROLI-50', 14, 0, 1020, 'hien', '/images/products/tf-neroli-portofino.jpg',
 3, 5, 'Hương hoa cam Neroli tươi sáng gợi nhớ vùng biển Ý Portofino.', 'Sự sảng khoái đẳng cấp của tinh dầu cam chanh Địa Trung Hải, hoa cam trắng và hổ phách nhẹ.',
 'Cam chanh thơm mát (Citrus Aromatic)', 'EDP', 50, 'unisex', 'Cam bergamot, Quýt hồng, Chanh vàng, Oải hương, Hương thảo', 'Hoa cam Châu Phi, Hoa cam Neroli, Hoa nhài', 'Hổ phách, Cây bạch chỉ, Hạt vông vang',
 '5 - 7 giờ', 'vua', 'tuoi_mat,sang_trong,nang_dong', 'du_lich,di_lam,mua_he', 'xuan,ha', 'Mỹ',
 'Xịt lên cổ và ngực trong những ngày hè.', 'Tránh nhiệt độ cao và ánh nắng.'),

(45, 'Maison Francis Kurkdjian Gentle Fluidity Gold EDP', 'mfk-gentle-fluidity-gold-edp', 5950000, 'MFK-GFGOLD-70', 17, 1, 1520, 'hien', '/images/products/mfk-gentle-fluidity-gold.jpg',
 4, 6, 'Hương vani xạ hương và hổ phách mềm mại, sang trọng bậc nhất.', 'Gentle Fluidity Gold tỏa ra ánh hào quang dịu dàng của quả bách xù, hạt rau mùi, vani mịn và gỗ hổ phách.',
 'Vani phương Đông (Amber Vanilla)', 'EDP', 70, 'unisex', 'Quả bách xù, Nhục đậu khấu', 'Hạt rau mùi', 'Vani, Gỗ hổ phách, Xạ hương, Caramel nhẹ',
 '8 - 10 giờ', 'vua', 'sang_trong,diu_dang,quyen_ru', 'di_lam,hen_ho,du_tiec', 'xuan,thu,dong', 'Pháp',
 'Xịt 2-3 lần lên các điểm mạch đập.', 'Bảo quản nơi khô ráo, thoáng mát.'),

(46, 'Maison Francis Kurkdjian Grand Soir EDP', 'mfk-grand-soir-edp', 6250000, 'MFK-GRANDSOIR-70', 14, 1, 1640, 'hien', '/images/products/mfk-grand-soir.jpg',
 4, 6, 'Hương hổ phách và vani lộng lẫy dành cho những đêm tiệc xa hoa.', 'Grand Soir là kiệt tác hổ phách tinh khiết với nhựa labdanum Tây Ban Nha, an tức hương Siam và đậu tonka Brazil.',
 'Hương phương Đông (Amber)', 'EDP', 70, 'unisex', 'Nhựa Labdanum Tây Ban Nha', 'An tức hương Siam, Oải hương nhẹ', 'Hổ phách, Vani, Đậu tonka',
 'Trên 12 giờ', 'xa', 'xa_hoa,am_ap,dang_cap', 'du_tiec,su_kien,buoi_toi', 'thu,dong', 'Pháp',
 'Xịt 2 lần vào cổ và cổ tay khi trời mát hoặc buổi tối.', 'Tránh ánh sáng trực tiếp.');

-- Đợt 3: Thêm 20 sản phẩm cuối (ID 47 -> 66, gồm nhiều dòng Mini & Bộ quà tặng)
INSERT INTO san_pham (
    id, ten_san_pham, slug, gia, sku, so_luong_ton_kho, noi_bat, so_lan_xem, trang_thai, hinh_chinh,
    id_danh_muc, id_thuong_hieu, mo_ta_ngan, mo_ta_dai,
    nhom_huong, nong_do, dung_tich_ml, gioi_tinh, huong_dau, huong_giua, huong_cuoi,
    do_luu_huong, do_toa_huong, phong_cach, dip_su_dung, mua_phu_hop, xuat_xu,
    huong_dan_su_dung, ghi_chu_bao_quan
) VALUES
(47, 'Maison Francis Kurkdjian Oud Satin Mood EDP', 'mfk-oud-satin-mood-edp', 7850000, 'MFK-OUDSATIN-70', 11, 1, 1510, 'hien', '/images/products/mfk-oud-satin-mood.jpg',
 4, 6, 'Trầm hương Lào hòa quyện hoa hồng Thổ Nhĩ Kỳ và vani mượt như lụa.', 'Oud Satin Mood mang cảm giác sang trọng choáng ngợp như tấm vải satin mềm mại phủ lên làn da trong đêm tiệc.',
 'Gỗ phương Đông (Amber Woody)', 'EDP', 70, 'unisex', 'Hoa hồng Bulgaria, Hoa tím', 'Hoa hồng Thổ Nhĩ Kỳ, An tức hương', 'Trầm hương Lào (Oud), Vani, Hổ phách',
 'Trên 12 giờ', 'xa', 'xa_hoa,quyen_ru,long_lay', 'du_tiec,su_kien,hen_ho', 'thu,dong', 'Pháp',
 'Chỉ cần xịt 1-2 lần để hương lan tỏa trọn vẹn.', 'Bảo quản trong hộp ở nơi mát.'),

(48, 'Maison Francis Kurkdjian Amyris Femme EDP', 'mfk-amyris-femme-edp', 5650000, 'MFK-AMYRIS-70', 15, 0, 860, 'hien', '/images/products/mfk-amyris-femme.jpg',
 2, 6, 'Hương hoa chanh, gỗ amyris và hoa diên vĩ thanh thoát, hiện đại.', 'Amyris Femme mang nét đẹp tự nhiên, rạng rỡ của người phụ nữ Paris yêu đời và thanh lịch.',
 'Hoa cỏ trái cây (Floral)', 'EDP', 70, 'nu', 'Hoa chanh vàng, Cam California', 'Gỗ Amyris, Hoa diên vĩ', 'Cỏ hương bài, Xạ hương, Hổ phách',
 '6 - 8 giờ', 'vua', 'thanh_lich,rang_ro,nu_tinh', 'di_lam,hang_ngay,hen_ho', 'xuan,ha,thu', 'Pháp',
 'Xịt lên cổ tay và gáy mỗi sáng.', 'Tránh nơi ẩm ướt và nắng gắt.'),

(49, 'Tom Ford Soleil Blanc EDP', 'tom-ford-soleil-blanc-edp', 6350000, 'TF-SOLEILBLANC-50', 13, 0, 1090, 'hien', '/images/products/tf-soleil-blanc.jpg',
 3, 5, 'Hương dừa, hoa trắng và hồ trăn gợi nhớ kỳ nghỉ biển xa hoa.', 'Soleil Blanc tái hiện ánh nắng rực rỡ trên làn da mịn màng với hoa ngọc lan tây, hoa huệ và dừa béo nhẹ.',
 'Hoa cỏ phương Đông (Amber Floral)', 'EDP', 50, 'unisex', 'Hạt hồ trăn, Cam bergamot, Bạch đậu khấu, Tiêu hồng', 'Hoa huệ, Ngọc lan tây, Hoa nhài', 'Dừa, Hổ phách, Đậu tonka, An tức hương',
 '7 - 9 giờ', 'vua', 'goi_cam,rang_ro,xa_hoa', 'du_lich,di_choi,mua_he', 'xuan,ha', 'Mỹ',
 'Xịt lên cổ và vai trước khi ra biển hoặc đi chơi.', 'Bảo quản ở nhiệt độ phòng.'),

(50, 'Tom Ford Noir Extreme EDP', 'tom-ford-noir-extreme-edp', 4350000, 'TF-NOIREXTREME-100', 17, 1, 1310, 'hien', '/images/products/tf-noir-extreme.jpg',
 1, 5, 'Nước hoa nam hương kem Kulfi, bạch đậu khấu và gỗ ấm đầy lôi cuốn.', 'Noir Extreme là chai nước hoa hẹn hò hoàn hảo cho phái mạnh với nét ngọt cay tinh tế và nam tính.',
 'Gỗ phương Đông (Amber Woody)', 'EDP', 100, 'nam', 'Bạch đậu khấu, Nhục đậu khấu, Nghệ tây, Quýt hồng', 'Kem Kulfi, Hoa hồng, Nhũ hương, Hoa cam', 'Vani, Hổ phách, Hương gỗ, Gỗ đàn hương',
 '8 - 10 giờ', 'vua', 'lich_lam,quyen_ru,am_ap', 'hen_ho,du_tiec,buoi_toi', 'thu,dong', 'Mỹ',
 'Xịt 2-3 lần lên cổ và cổ tay vào buổi tối.', 'Đậy nắp sau khi dùng, tránh nắng.'),

(51, 'Chanel Bleu de Chanel EDP Mini 10ml', 'chanel-bleu-de-chanel-edp-mini-10ml', 490000, 'CH-BLEU-MINI-10', 45, 0, 1120, 'hien', '/images/products/mini-bleu-chanel.jpg',
 5, 1, 'Phiên bản chiết/mini 10ml tiện lợi mang theo du lịch của Bleu de Chanel.', 'Thiết kế ống xịt nhỏ gọn dễ bỏ túi áo vest hoặc túi xách, giúp bạn luôn giữ phong độ lịch lãm mọi lúc.',
 'Gỗ thơm (Woody Aromatic)', 'EDP', 10, 'nam', 'Bưởi, Chanh vàng, Bạc hà', 'Gừng, Nhục đậu khấu, Hoa nhài', 'Nhang trầm, Gỗ đàn hương, Tuyết tùng',
 '7 - 10 giờ', 'vua', 'nam_tinh,lich_lam,tien_loi', 'di_lam,du_lich,hen_ho', 'xuan,ha,thu,dong', 'Pháp',
 'Xịt trực tiếp lên cổ tay và gáy khi cần làm mới mùi hương.', 'Đậy kín nắp, để đứng nơi thoáng mát.'),

(52, 'Chanel Coco Mademoiselle EDP Mini 10ml', 'chanel-coco-mademoiselle-edp-mini-10ml', 520000, 'CH-COCO-MINI-10', 42, 0, 1080, 'hien', '/images/products/mini-coco-mademoiselle.jpg',
 5, 1, 'Phiên bản mini 10ml sang trọng dễ mang theo bên mình.', 'Lựa chọn lý tưởng để trải nghiệm mùi hương huyền thoại của Chanel trước khi mua chai fullsize.',
 'Hoa cỏ phương Đông (Amber Floral)', 'EDP', 10, 'nu', 'Cam ngọt, Cam bergamot', 'Hoa hồng Thổ Nhĩ Kỳ, Hoa nhài', 'Hoắc hương, Vani, Xạ hương trắng',
 '8 - 12 giờ', 'xa', 'sang_trong,quyen_ru,tien_loi', 'di_lam,du_lich,hen_ho', 'xuan,thu,dong', 'Pháp',
 'Xịt 1-2 lần lên cổ tay và sau tai.', 'Tránh để trong cốp xe nóng.'),

(53, 'Dior Sauvage EDP Mini 10ml', 'dior-sauvage-edp-mini-10ml', 460000, 'DI-SAUVAGE-MINI-10', 50, 0, 1290, 'hien', '/images/products/mini-dior-sauvage.jpg',
 5, 2, 'Chai mini 10ml chính hãng của dòng nước hoa nam bán chạy nhất nhà Dior.', 'Nhỏ gọn, nam tính, sẵn sàng đồng hành trong mọi chuyến công tác hay buổi hẹn bất ngờ.',
 'Hương dương xỉ phương Đông (Amber Fougere)', 'EDP', 10, 'nam', 'Cam bergamot Calabria', 'Oải hương, Tiêu Tứ Xuyên, Đại hồi', 'Ambroxan, Vani',
 '8 - 12 giờ', 'xa', 'manh_me,nam_tinh,tien_loi', 'du_lich,di_lam,di_choi', 'xuan,thu,dong', 'Pháp',
 'Xịt 2 lần lên cổ và cổ tay.', 'Bảo quản nơi khô thoáng.'),

(54, 'Dior Miss Dior Blooming Bouquet Mini 10ml', 'dior-miss-dior-mini-10ml', 450000, 'DI-MISS-MINI-10', 48, 0, 1150, 'hien', '/images/products/mini-miss-dior.jpg',
 5, 2, 'Chai mini 10ml xinh xắn mang hương hoa mẫu đơn ngọt ngào.', 'Phiên bản bỏ túi hoàn hảo cho các bạn nữ dặm lại hương thơm giữa ngày làm việc.',
 'Hoa cỏ (Floral)', 'EDT', 10, 'nu', 'Quýt Sicily', 'Hoa mẫu đơn hồng, Hoa hồng Damask', 'Xạ hương trắng',
 '4 - 6 giờ', 'gan', 'ngot_ngao,nu_tinh,tien_loi', 'di_hoc,di_lam,du_lich', 'xuan,ha', 'Pháp',
 'Xịt nhẹ lên cổ tay và tóc.', 'Đậy nắp kín sau khi sử dụng.'),

(55, 'Jo Malone English Pear & Freesia Mini 9ml', 'jo-malone-english-pear-mini-9ml', 540000, 'JM-PEAR-MINI-09', 36, 0, 890, 'hien', '/images/products/mini-jm-pear.jpg',
 5, 3, 'Chai travel size 9ml chuẩn hãng Jo Malone hương lê và lan Nam Phi.', 'Dễ dàng kết hợp layer với các chai mini khác của Jo Malone để tạo dấu ấn mùi hương riêng.',
 'Hương Síp trái cây (Chypre Fruity)', 'EDC', 9, 'nu', 'Quả lê chín, Dưa lưới', 'Hoa lan Nam Phi, Hoa hồng', 'Xạ hương, Hoắc hương',
 '4 - 6 giờ', 'gan', 'thanh_lich,tinh_te,tien_loi', 'di_lam,du_lich,hang_ngay', 'xuan,ha,thu', 'Anh',
 'Xịt lên cổ tay, có thể phối lớp cùng Wood Sage & Sea Salt.', 'Bảo quản nơi khô ráo.'),

(56, 'Jo Malone Wood Sage & Sea Salt Mini 9ml', 'jo-malone-wood-sage-mini-9ml', 540000, 'JM-WOODSAGE-MINI-09', 38, 0, 920, 'hien', '/images/products/mini-jm-wood-sage.jpg',
 5, 3, 'Chai travel size 9ml hương muối biển và xô thơm unisex.', 'Kích thước nhỏ gọn chuẩn hành lý xách tay, mang hơi thở biển cả đi khắp mọi nơi.',
 'Hương thảo mộc biển (Aromatic)', 'EDC', 9, 'unisex', 'Hạt vông vang', 'Muối biển', 'Cây xô thơm',
 '4 - 6 giờ', 'gan', 'phong_khoang,tu_nhien,tien_loi', 'du_lich,di_lam,hang_ngay', 'xuan,ha,thu', 'Anh',
 'Xịt lên da và quần áo.', 'Tránh ánh nắng trực tiếp.'),

(57, 'Diptyque Tam Dao EDP Mini 10ml', 'diptyque-tam-dao-mini-10ml', 650000, 'DP-TAMDAO-MINI-10', 30, 0, 840, 'hien', '/images/products/mini-diptyque-tamdao.jpg',
 5, 4, 'Phiên bản mini 10ml hương gỗ đàn hương thiền định của Diptyque.', 'Giúp bạn dễ dàng trải nghiệm dòng nước hoa niche cao cấp của Pháp với chi phí hợp lý.',
 'Hương gỗ (Woody)', 'EDP', 10, 'unisex', 'Gỗ hồng, Cây bách', 'Gỗ đàn hương, Gỗ tuyết tùng', 'Xạ hương trắng, Hổ phách',
 '7 - 9 giờ', 'vua', 'tinh_tai,nghe_thuat,tien_loi', 'di_lam,du_lich,doc_sach', 'xuan,thu,dong', 'Pháp',
 'Xịt lên cổ tay và ngực.', 'Bảo quản nơi mát mẻ.'),

(58, 'Tom Ford Oud Wood EDP Mini 10ml', 'tom-ford-oud-wood-mini-10ml', 1150000, 'TF-OUDWOOD-MINI-10', 25, 1, 1340, 'hien', '/images/products/mini-tf-oud-wood.jpg',
 5, 5, 'Ống xịt du lịch 10ml chính hãng của siêu phẩm Tom Ford Oud Wood.', 'Thiết kế vỏ đen sang trọng, tiện mang theo trong những chuyến công tác quan trọng.',
 'Gỗ phương Đông (Amber Woody)', 'EDP', 10, 'unisex', 'Gỗ cẩm lai, Bạch đậu khấu', 'Trầm hương (Oud), Gỗ đàn hương', 'Đậu tonka, Vani, Hổ phách',
 '8 - 10 giờ', 'vua', 'sang_trong,dang_cap,tien_loi', 'du_lich,gap_doi_tac,du_tiec', 'thu,dong', 'Mỹ',
 'Xịt 1-2 lần vào cổ tay và cổ.', 'Đậy nắp kín, tránh nhiệt độ cao.'),

(59, 'MFK Baccarat Rouge 540 EDP Mini 11ml', 'mfk-br540-mini-11ml', 1450000, 'MFK-BR540-MINI-11', 24, 1, 1620, 'hien', '/images/products/mini-mfk-br540.jpg',
 5, 6, 'Ống refill du lịch 11ml chính hãng của Baccarat Rouge 540 EDP.', 'Giải pháp hoàn hảo để trải nghiệm siêu phẩm nước hoa xa xỉ nhà MFK.',
 'Hoa cỏ phương Đông (Amber Floral)', 'EDP', 11, 'unisex', 'Nghệ tây, Hoa nhài', 'Gỗ hổ phách, Long diên hương', 'Nhựa linh sam, Gỗ tuyết tùng',
 'Trên 12 giờ', 'xa', 'xa_hoa,dang_cap,tien_loi', 'du_tiec,du_lich,hen_ho', 'xuan,thu,dong', 'Pháp',
 'Xịt 1-2 lần lên cổ và gáy.', 'Bảo quản nơi tối, mát.'),

(60, 'Tom Ford Lost Cherry EDP Mini 10ml', 'tom-ford-lost-cherry-mini-10ml', 1250000, 'TF-CHERRY-MINI-10', 22, 0, 1040, 'hien', '/images/products/mini-tf-lost-cherry.jpg',
 5, 5, 'Phiên bản travel spray 10ml quyến rũ hương anh đào đen.', 'Vỏ đỏ bóng bẩy đẳng cấp, tiện lợi mang theo trong túi tiệc buổi tối.',
 'Hoa cỏ phương Đông (Amber Floral)', 'EDP', 10, 'unisex', 'Anh đào đen, Hạnh nhân đắng', 'Hoa hồng Thổ Nhĩ Kỳ, Hoa nhài', 'Đậu tonka, Vani, Gỗ đàn hương',
 '7 - 9 giờ', 'vua', 'goi_cam,ngot_ngao,tien_loi', 'hen_ho,du_tiec,du_lich', 'thu,dong', 'Mỹ',
 'Xịt lên cổ tay và sau tai.', 'Bảo quản nơi khô thoáng.'),

(61, 'Bộ quà tặng Chanel Bleu de Chanel Gift Set', 'bo-qua-tang-chanel-bleu-gift-set', 5250000, 'CH-GIFT-BLEU-01', 12, 1, 1380, 'hien', '/images/products/gift-bleu-chanel.jpg',
 6, 1, 'Hộp quà cao cấp gồm Bleu de Chanel EDP 100ml + Travel Spray 20ml.', 'Thiết kế hộp quà sang trọng chuẩn boutique Chanel, lý tưởng làm quà tặng sinh nhật, kỷ niệm hoặc đối tác nam.',
 'Gỗ thơm (Woody Aromatic)', 'EDP', 120, 'nam', 'Bưởi, Chanh vàng, Bạc hà', 'Gừng, Nhục đậu khấu, Hoa nhài', 'Nhang trầm, Gỗ đàn hương, Tuyết tùng',
 '7 - 10 giờ', 'vua', 'sang_trong,nam_tinh,dang_cap', 'qua_tang,sinh_nhat,ky_niem', 'xuan,ha,thu,dong', 'Pháp',
 'Dùng chai 100ml tại nhà và mang theo ống 20ml khi đi công tác.', 'Bảo quản hộp quà nơi khô ráo, thoáng mát.'),

(62, 'Bộ quà tặng Dior Sauvage Luxury Gift Box', 'bo-qua-tang-dior-sauvage-gift-box', 4850000, 'DI-GIFT-SAUVAGE-01', 14, 1, 1450, 'hien', '/images/products/gift-dior-sauvage.jpg',
 6, 2, 'Hộp quà họa tiết hoàng gia Dior gồm Sauvage EDP 100ml + Mini 10ml + Sữa tắm.', 'Bộ sản phẩm chăm sóc toàn diện giúp hương thơm Sauvage bám tỏa bền bỉ suốt ngày dài.',
 'Hương dương xỉ phương Đông (Amber Fougere)', 'EDP', 110, 'nam', 'Cam bergamot Calabria', 'Oải hương, Tiêu Tứ Xuyên', 'Ambroxan, Vani',
 '8 - 12 giờ', 'xa', 'manh_me,sang_trong,nam_tinh', 'qua_tang,sinh_nhat,le_tet', 'xuan,thu,dong', 'Pháp',
 'Sử dụng sữa tắm cùng dòng trước khi xịt nước hoa để tăng độ lưu hương.', 'Để nơi thoáng mát, tránh ánh nắng.'),

(63, 'Bộ quà tặng Dior Miss Dior Blooming Gift Set', 'bo-qua-tang-miss-dior-gift-set', 4550000, 'DI-GIFT-MISSDIOR-01', 15, 1, 1520, 'hien', '/images/products/gift-miss-dior.jpg',
 6, 2, 'Hộp quà ngọt ngào gồm Miss Dior 100ml + Dưỡng thể + Mini 10ml.', 'Món quà mơ ước dành tặng phái đẹp trong các dịp Valentine, 8/3, 20/10 và sinh nhật.',
 'Hoa cỏ (Floral)', 'EDT', 110, 'nu', 'Quýt Sicily', 'Hoa mẫu đơn hồng, Hoa hồng Damask', 'Xạ hương trắng',
 '5 - 7 giờ', 'vua', 'lang_man,nu_tinh,sang_trong', 'qua_tang,valentine,sinh_nhat', 'xuan,ha', 'Pháp',
 'Thoa kem dưỡng thể Miss Dior sau khi tắm rồi xịt nước hoa.', 'Bảo quản trong hộp nơi khô mát.'),

(64, 'Bộ quà tặng Jo Malone Cologne Discovery Set (5x9ml)', 'bo-qua-tang-jo-malone-discovery-set', 2950000, 'JM-GIFT-DISC-45', 20, 1, 1390, 'hien', '/images/products/gift-jm-discovery.jpg',
 6, 3, 'Bộ 5 mùi hương bán chạy nhất của Jo Malone trong hộp kem ruy băng đen.', 'Gồm English Pear, Wood Sage, Peony & Blush Suede, Wild Bluebell và Lime Basil, hoàn hảo để trải nghiệm nghệ thuật phối hương.',
 'Đa nhóm hương (Floral, Citrus, Aromatic)', 'EDC', 45, 'unisex', 'Lê chín, Chanh xanh, Táo đỏ, Muối biển', 'Lan Nam Phi, Mẫu đơn, Xô thơm, Hoa chuông xanh', 'Xạ hương, Hoắc hương, Da lộn',
 '4 - 6 giờ', 'vua', 'tinh_te,thanh_lich,da_phong_cach', 'qua_tang,du_lich,sinh_nhat', 'xuan,ha,thu', 'Anh',
 'Có thể dùng riêng từng chai hoặc xịt kết hợp 2 mùi để tạo hương độc bản.', 'Bảo quản trong hộp gốc ở nơi mát.'),

(65, 'Bộ quà tặng Diptyque Discovery Set (5x7.5ml)', 'bo-qua-tang-diptyque-discovery-set', 3450000, 'DP-GIFT-DISC-37', 16, 1, 1270, 'hien', '/images/products/gift-diptyque-discovery.jpg',
 6, 4, 'Bộ 5 biểu tượng nước hoa niche của Diptyque kèm túi vải canvas.', 'Gồm Fleur de Peau, Do Son, Eau Rose, Orpheon và Tam Dao — món quà nghệ thuật tinh tế đến từ Paris.',
 'Đa nhóm hương (Woody, Floral, Musky)', 'EDP', 38, 'unisex', 'Tiêu hồng, Lý chua đen, Quả bách xù', 'Hoa huệ, Hoa hồng, Gỗ đàn hương, Hoa diên vĩ', 'Xạ hương, Đậu tonka, Gỗ tuyết tùng',
 '7 - 10 giờ', 'vua', 'nghe_thuat,sang_trong,tinh_te', 'qua_tang,ky_niem,du_lich', 'xuan,ha,thu,dong', 'Pháp',
 'Thay đổi mùi hương theo tâm trạng và thời tiết trong tuần.', 'Tránh ánh nắng trực tiếp.'),

(66, 'Bộ quà tặng MFK Fragrance Wardrobe Discovery Set (8x11ml)', 'bo-qua-tang-mfk-wardrobe-set', 6950000, 'MFK-GIFT-WARDROBE-88', 10, 1, 1760, 'hien', '/images/products/gift-mfk-wardrobe.jpg',
 6, 6, 'Tủ hương xa xỉ gồm 8 chai 11ml tinh hoa nhất của Maison Francis Kurkdjian.', 'Quy tụ Baccarat Rouge 540, Grand Soir, Oud Satin Mood, Gentle Fluidity Gold, Aqua Universalis... trong hộp quà cao cấp.',
 'Đa nhóm hương (Amber, Woody, Floral, Citrus)', 'EDP', 88, 'unisex', 'Nghệ tây, Cam bergamot, Quả bách xù', 'Hoa nhài, Hoa hồng, Nhựa Labdanum', 'Long diên hương, Trầm hương, Vani, Hổ phách',
 '8 - 12 giờ', 'xa', 'xa_hoa,dang_cap,thuong_luu', 'qua_tang,sinh_nhat,le_tet', 'xuan,ha,thu,dong', 'Pháp',
 'Lựa chọn mùi hương phù hợp từ đi làm ban ngày đến dự tiệc tối.', 'Bảo quản trong hộp ở nơi khô ráo, mát mẻ.');
