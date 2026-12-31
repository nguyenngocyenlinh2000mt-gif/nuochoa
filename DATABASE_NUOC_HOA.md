# DATABASE DEMO WEBSITE BÁN NƯỚC HOA

> File SQL hoàn chỉnh sẵn sàng import vào MySQL / phpMyAdmin: [perfume_shop_db.sql](file:///d:/NuocHoa/perfume_shop_db.sql)

---

## 0. Khởi tạo database

```sql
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
```

---

## 1. Bảng `users`

### a. Ý nghĩa
Lưu thông tin tài khoản của người sử dụng website, bao gồm khách hàng và quản trị viên.

### b. Các field cần tạo

| Field | Kiểu dữ liệu | Ý nghĩa | Thuộc tính |
| :--- | :--- | :--- | :--- |
| `id` | `BIGINT UNSIGNED` | ID người dùng | PK, AUTO_INCREMENT |
| `email` | `VARCHAR(255)` | Email đăng nhập | NOT NULL, UNIQUE |
| `dien_thoai` | `VARCHAR(20)` | Số điện thoại | NULL |
| `mat_khau` | `VARCHAR(255)` | Mật khẩu đã mã hóa | NOT NULL |
| `ho_ten` | `VARCHAR(150)` | Họ tên | NOT NULL |
| `trang_thai` | `ENUM` | Trạng thái tài khoản | `active`, `blocked` |
| `vai_tro` | `TINYINT` | Quyền người dùng | `0 = user`, `1 = admin` |
| `last_login_at` | `DATETIME` | Lần đăng nhập gần nhất | NULL |
| `email_verified_at` | `DATETIME` | Thời điểm xác thực email | NULL |
| `gioi_tinh` | `ENUM` | Giới tính | `nam`, `nu`, `khac` |
| `dia_chi` | `VARCHAR(500)` | Địa chỉ | NULL |
| `created_at` | `DATETIME` | Ngày tạo | DEFAULT CURRENT_TIMESTAMP |
| `updated_at` | `DATETIME` | Ngày cập nhật | Tự động cập nhật |

### c. Dữ liệu mẫu sau khi thêm (password là `123` đã bcrypt)

| id | email | ho_ten | dien_thoai | trang_thai | vai_tro |
| :---: | :--- | :--- | :--- | :---: | :---: |
| 1 | admin@perfumeshop.vn | Nguyễn Hoàng Admin | 0901000001 | active | 1 |
| 2 | minhanh@gmail.com | Nguyễn Minh Anh | 0901000002 | active | 0 |
| 3 | quanghuy@gmail.com | Trần Quang Huy | 0901000003 | active | 0 |
| 4 | thanhha@gmail.com | Lê Thanh Hà | 0901000004 | active | 0 |
| 5 | hoangnam@gmail.com | Phạm Hoàng Nam | 0901000005 | active | 0 |
| 6 | ngocmai@gmail.com | Võ Ngọc Mai | 0901000006 | active | 0 |

---

## 2. Bảng `danh_muc_san_pham`

### a. Ý nghĩa
Quản lý các nhóm sản phẩm nước hoa được bán trên website (ví dụ: Nước hoa Nam, Nước hoa Nữ, Nước hoa Unisex, Nước hoa Niche, Nước hoa Mini, Bộ quà tặng).

### b. Các field cần tạo

| Field | Kiểu dữ liệu | Ý nghĩa | Thuộc tính |
| :--- | :--- | :--- | :--- |
| `id` | `BIGINT UNSIGNED` | ID danh mục | PK |
| `ten` | `VARCHAR(150)` | Tên danh mục | UNIQUE |
| `slug` | `VARCHAR(180)` | URL danh mục | UNIQUE |
| `trang_thai` | `TINYINT(1)` | Có hiển thị hay không | DEFAULT 1 |
| `thu_tu_hien_thi` | `INT UNSIGNED` | Thứ tự | DEFAULT 0 |
| `image_url` | `VARCHAR(500)` | Hình danh mục | NULL |
| `created_at` | `DATETIME` | Ngày tạo | DEFAULT |
| `updated_at` | `DATETIME` | Ngày cập nhật | Auto update |

### c. Dữ liệu mẫu sau khi thêm

| id | ten | slug | trang_thai | thu_tu_hien_thi |
| :---: | :--- | :--- | :---: | :---: |
| 1 | Nước hoa Nam | nuoc-hoa-nam | 1 | 1 |
| 2 | Nước hoa Nữ | nuoc-hoa-nu | 1 | 2 |
| 3 | Nước hoa Unisex | nuoc-hoa-unisex | 1 | 3 |
| 4 | Nước hoa Niche | nuoc-hoa-niche | 1 | 4 |
| 5 | Nước hoa Mini | nuoc-hoa-mini | 1 | 5 |
| 6 | Bộ quà tặng nước hoa | bo-qua-tang-nuoc-hoa | 1 | 6 |

---

## 3. Bảng `thuong_hieu`

### a. Ý nghĩa
Lưu thông tin các thương hiệu nước hoa được phân phối trên website.

### b. Các field cần tạo

| Field | Kiểu dữ liệu | Ý nghĩa |
| :--- | :--- | :--- |
| `id` | `BIGINT UNSIGNED` | ID thương hiệu |
| `ten` | `VARCHAR(150)` | Tên thương hiệu |
| `thu_tu_hien_thi` | `INT UNSIGNED` | Thứ tự hiển thị |
| `mo_ta` | `TEXT` | Mô tả |
| `logo_url` | `VARCHAR(500)` | Logo |
| `trang_thai` | `TINYINT(1)` | Trạng thái |
| `created_at` | `DATETIME` | Ngày tạo |
| `updated_at` | `DATETIME` | Ngày cập nhật |

### c. Dữ liệu mẫu sau khi thêm

| id | ten | thu_tu_hien_thi | trang_thai |
| :---: | :--- | :---: | :---: |
| 1 | Chanel | 1 | 1 |
| 2 | Dior | 2 | 1 |
| 3 | Jo Malone | 3 | 1 |
| 4 | Diptyque | 4 | 1 |
| 5 | Tom Ford | 5 | 1 |
| 6 | Maison Francis Kurkdjian | 6 | 1 |

---

## 4. Bảng `san_pham`

### a. Ý nghĩa
Lưu toàn bộ thông tin sản phẩm nước hoa được bán trên website, gồm **2 nhóm thuộc tính**:

- **Nhóm thuộc tính chung**: `ten_san_pham`, `slug`, `gia`, `sku`, `so_luong_ton_kho`, `noi_bat`, `so_lan_xem`, `trang_thai`, `hinh_chinh`, `id_danh_muc`, `id_thuong_hieu`, `mo_ta_ngan`, `mo_ta_dai`.
- **Nhóm thuộc tính đặc thù của nước hoa**: `nhom_huong`, `nong_do`, `dung_tich_ml`, `gioi_tinh`, `huong_dau`, `huong_giua`, `huong_cuoi`, `do_luu_huong`, `do_toa_huong`, `phong_cach`, `dip_su_dung`, `mua_phu_hop`, `xuat_xu`, `huong_dan_su_dung`, `ghi_chu_bao_quan`.

### b. Các field đặc thù nước hoa

| Field | Kiểu dữ liệu | Ý nghĩa |
| :--- | :--- | :--- |
| `nhom_huong` | `VARCHAR(255)` | Nhóm hương chính (Gỗ, Hoa cỏ, Cam chanh...) |
| `nong_do` | `ENUM('EDC','EDT','EDP','Extrait')` | Nồng độ tinh dầu |
| `dung_tich_ml` | `INT UNSIGNED` | Dung tích chai (ml) |
| `gioi_tinh` | `ENUM('nam','nu','unisex')` | Giới tính phù hợp |
| `huong_dau` | `VARCHAR(500)` | Tầng hương đầu (Top notes) |
| `huong_giua` | `VARCHAR(500)` | Tầng hương giữa (Heart notes) |
| `huong_cuoi` | `VARCHAR(500)` | Tầng hương cuối (Base notes) |
| `do_luu_huong` | `VARCHAR(100)` | Thời gian lưu hương (VD: `8 - 12 giờ`) |
| `do_toa_huong` | `ENUM('gan','vua','xa')` | Độ tỏa hương (`gan` / `vua` / `xa`) |
| `phong_cach` | `VARCHAR(500)` | Phong cách mùi hương |
| `dip_su_dung` | `VARCHAR(500)` | Dịp sử dụng phù hợp |
| `mua_phu_hop` | `VARCHAR(255)` | Mùa phù hợp (`xuan`, `ha`, `thu`, `dong`) |
| `xuat_xu` | `VARCHAR(100)` | Xuất xứ (Pháp, Anh, Mỹ...) |
| `huong_dan_su_dung` | `TEXT` | Hướng dẫn xịt nước hoa |
| `ghi_chu_bao_quan` | `TEXT` | Ghi chú bảo quản chai nước hoa |

### c. Dữ liệu 6 sản phẩm đầu tiên (tổng cộng có 66 sản phẩm trong file SQL)

**Thông tin chung:**

| id | ten_san_pham | gia | sku | tồn kho | danh mục | thương hiệu |
| :---: | :--- | ---: | :--- | :---: | :---: | :---: |
| 1 | Chanel Bleu de Chanel EDP | 3.850.000 | CH-BLEU-100 | 30 | 1 | 1 |
| 2 | Chanel Coco Mademoiselle EDP | 4.150.000 | CH-COCO-100 | 25 | 2 | 1 |
| 3 | Dior Sauvage EDP | 3.650.000 | DI-SAUVAGE-100 | 35 | 1 | 2 |
| 4 | Jo Malone English Pear & Freesia | 3.550.000 | JM-PEAR-100 | 22 | 2 | 3 |
| 5 | Diptyque Philosykos EDP | 4.650.000 | DP-PHILO-75 | 16 | 4 | 4 |
| 6 | Tom Ford Oud Wood EDP | 6.200.000 | TF-OUDWOOD-50 | 14 | 4 | 5 |

**Thuộc tính đặc thù nước hoa:**

| id | nhom_huong | nong_do | dung_tich | gioi_tinh | do_luu_huong | do_toa_huong | mua_phu_hop |
| :---: | :--- | :---: | :---: | :---: | :---: | :---: | :--- |
| 1 | Gỗ thơm | EDP | 100ml | nam | 7 - 10 giờ | vua | xuan, ha, thu, dong |
| 2 | Hoa cỏ phương Đông | EDP | 100ml | nu | 8 - 12 giờ | xa | xuan, thu, dong |
| 3 | Dương xỉ phương Đông | EDP | 100ml | nam | 8 - 12 giờ | xa | xuan, thu, dong |
| 4 | Síp trái cây | EDC | 100ml | nu | 4 - 6 giờ | gan | xuan, ha, thu |
| 5 | Gỗ thơm | EDP | 75ml | unisex | 6 - 8 giờ | vua | xuan, ha |
| 6 | Gỗ phương Đông | EDP | 50ml | unisex | 8 - 10 giờ | vua | thu, dong |

> Ngoài 6 sản phẩm trên, file [perfume_shop_db.sql](file:///d:/NuocHoa/perfume_shop_db.sql) còn chứa sẵn **60 sản phẩm nước hoa bổ sung** (ID `7` đến `66`), phủ đều cả 6 danh mục và 6 thương hiệu.

---

## 5. Bảng `gio_hang`

Lưu các sản phẩm khách hàng đã thêm vào giỏ nhưng chưa đặt hàng.

| id | id_user | id_san_pham | Sản phẩm | so_luong |
| :---: | :---: | :---: | :--- | :---: |
| 1 | 2 | 3 | Dior Sauvage EDP | 1 |
| 2 | 2 | 5 | Diptyque Philosykos EDP | 2 |
| 3 | 3 | 1 | Chanel Bleu de Chanel EDP | 1 |
| 4 | 4 | 5 | Diptyque Philosykos EDP | 2 |
| 5 | 5 | 2 | Chanel Coco Mademoiselle EDP | 1 |
| 6 | 6 | 4 | Jo Malone English Pear & Freesia | 2 |

---

## 6. Bảng `banner`

Quản lý các banner quảng cáo xuất hiện trên website.

| id | url | vi_tri | thu_tu |
| :---: | :--- | :--- | :---: |
| 1 | /images/banner/banner-bleu-chanel.jpg | home_top | 1 |
| 2 | /images/banner/banner-coco-mademoiselle.jpg | home_top | 2 |
| 3 | /images/banner/banner-niche-collection.jpg | home_middle | 1 |
| 4 | /images/banner/banner-gift-set.jpg | home_middle | 2 |
| 5 | /images/banner/banner-summer-scents.jpg | home_bottom | 1 |
| 6 | /images/banner/banner-tom-ford.jpg | home_bottom | 2 |

---

## 7. Bảng `danh_muc_bai_viet`

Phân loại các nội dung bài viết trên website.

| id | ten | slug |
| :---: | :--- | :--- |
| 1 | Kiến thức nước hoa | kien-thuc-nuoc-hoa |
| 2 | Hướng dẫn sử dụng | huong-dan-su-dung |
| 3 | Cách chọn mùi hương | cach-chon-mui-huong |
| 4 | Review nước hoa | review-nuoc-hoa |
| 5 | Quà tặng | qua-tang |
| 6 | Tin khuyến mãi | tin-khuyen-mai |

---

## 8. Bảng `bai_viet`

Lưu các bài viết kiến thức, hướng dẫn, review và tin tức khuyến mãi.

| id | tieu_de | id_danh_muc | trang_thai | is_featured |
| :---: | :--- | :---: | :---: | :---: |
| 1 | Phân biệt nồng độ EDC, EDT, EDP và Extrait de Parfum | 1 | hien | 1 |
| 2 | Cách xịt nước hoa lưu hương lâu suốt cả ngày | 2 | hien | 1 |
| 3 | Nên chọn mùi hương nước hoa nào cho mùa hè nóng ẩm? | 3 | hien | 1 |
| 4 | Review chi tiết Chanel Bleu de Chanel EDP vs Dior Sauvage EDP | 4 | hien | 0 |
| 5 | Gợi ý bộ quà tặng nước hoa sang trọng cho dịp sinh nhật | 5 | hien | 1 |
| 6 | Ưu đãi mùa lễ hội - Giảm đến 20% nước hoa Niche cao cấp | 6 | hien | 1 |

---

## 9. Bảng `phieu_giam_gia`

Quản lý mã giảm giá (voucher) áp dụng khi khách đặt hàng.

| id | ma_phieu | discount_type | discount_value | max_discount_amount | min_order_amount |
| :---: | :--- | :---: | ---: | ---: | ---: |
| 1 | WELCOME100 | amount | 100.000 | NULL | 500.000 |
| 2 | PERFUME10 | percent | 10% | 350.000 | 1.500.000 |
| 3 | SCENT15 | percent | 15% | 500.000 | 3.000.000 |
| 4 | FREESHIP50 | amount | 50.000 | NULL | 500.000 |
| 5 | WEEKEND20 | percent | 20% | 600.000 | 4.000.000 |
| 6 | GIFT200 | amount | 200.000 | NULL | 2.500.000 |

---

## 10. Bảng `don_hang`

Lưu thông tin chung của từng đơn hàng và snapshot thông tin người nhận tại thời điểm mua.

| id | ma_don_hang | user | trang_thai | thanh_toan | ma_giam_gia | tong_tien_cuoi_cung |
| :---: | :--- | :---: | :---: | :---: | :--- | ---: |
| 1 | DH20260801-0001 | 2 | delivered | paid | WELCOME100 | 3.780.000 |
| 2 | DH20260802-0002 | 3 | delivered | paid | PERFUME10 | 7.980.000 |
| 3 | DH20260805-0003 | 4 | shipping | paid | SCENT15 | 6.700.000 |
| 4 | DH20260810-0004 | 5 | confirmed | unpaid | NULL | 4.680.000 |
| 5 | DH20260812-0005 | 6 | delivered | paid | WEEKEND20 | 9.780.000 |
| 6 | DH20260817-0006 | 2 | pending | unpaid | GIFT200 | 6.930.000 |

---

## 11. Bảng `chi_tiet_don_hang`

Lưu các sản phẩm thuộc từng đơn hàng kèm đơn giá tại thời điểm mua.

| id | id_don_hang | Sản phẩm | gia | so_luong | thanh_tien |
| :---: | :---: | :--- | ---: | :---: | ---: |
| 1 | 1 | Chanel Bleu de Chanel EDP | 3.850.000 | 1 | 3.850.000 |
| 2 | 2 | Chanel Coco Mademoiselle EDP | 4.150.000 | 2 | 8.300.000 |
| 3 | 3 | Dior Sauvage EDP | 3.650.000 | 1 | 3.650.000 |
| 4 | 3 | Jo Malone English Pear & Freesia | 3.550.000 | 1 | 3.550.000 |
| 5 | 4 | Diptyque Philosykos EDP | 4.650.000 | 1 | 4.650.000 |
| 6 | 5 | Tom Ford Oud Wood EDP | 6.200.000 | 1 | 6.200.000 |
| 7 | 5 | Chanel Coco Mademoiselle EDP | 4.150.000 | 1 | 4.150.000 |
| 8 | 6 | Jo Malone English Pear & Freesia | 3.550.000 | 2 | 7.100.000 |

---

## Tổng hợp các bảng trong database

| STT | Bảng | Chức năng chính |
| :---: | :--- | :--- |
| 1 | `users` | Người dùng, admin |
| 2 | `danh_muc_san_pham` | Danh mục sản phẩm nước hoa |
| 3 | `thuong_hieu` | Thương hiệu nước hoa |
| 4 | `san_pham` | Sản phẩm nước hoa (kèm thuộc tính đặc thù) |
| 5 | `gio_hang` | Giỏ hàng |
| 6 | `banner` | Banner website |
| 7 | `danh_muc_bai_viet` | Danh mục bài viết |
| 8 | `bai_viet` | Bài viết |
| 9 | `phieu_giam_gia` | Voucher giảm giá |
| 10 | `don_hang` | Đơn hàng |
| 11 | `chi_tiet_don_hang` | Chi tiết sản phẩm trong đơn |
