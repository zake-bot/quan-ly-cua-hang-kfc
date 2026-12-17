-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1
-- Thời gian đã tạo: Th12 17, 2026 lúc 08:00 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `ql_kfc_nangcap`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chi_tiet_hoa_don`
--

CREATE TABLE `chi_tiet_hoa_don` (
  `MaHD` int(11) NOT NULL,
  `MaMon` varchar(20) NOT NULL,
  `TenMon` varchar(100) DEFAULT NULL,
  `SoLuong` int(11) NOT NULL,
  `DonGia` decimal(12,2) NOT NULL,
  `ThanhTien` decimal(14,2) GENERATED ALWAYS AS (`SoLuong` * `DonGia`) STORED
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `chi_tiet_hoa_don`
--

INSERT INTO `chi_tiet_hoa_don` (`MaHD`, `MaMon`, `TenMon`, `SoLuong`, `DonGia`) VALUES
(1, 'M005', 'Khoai tây chiên', 1, 25000.00),
(2, 'M002', 'Gà giòn cay', 1, 39000.00),
(2, 'M007', 'Combo gà 2 miếng', 1, 89000.00),
(4, 'M001', 'Gà rán truyền thống', 4, 35000.00),
(4, 'M004', 'Burger tôm', 1, 49000.00),
(4, 'M005', 'Khoai tây chiên', 1, 25000.00);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chi_tiet_nguyen_lieu_hoa_don`
--

CREATE TABLE `chi_tiet_nguyen_lieu_hoa_don` (
  `MaHD` int(11) NOT NULL,
  `MaNL` varchar(20) NOT NULL,
  `SoLuong` decimal(16,3) NOT NULL CHECK (`SoLuong` > 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `chi_tiet_phieu_nhap`
--

CREATE TABLE `chi_tiet_phieu_nhap` (
  `MaPN` int(11) NOT NULL,
  `MaNL` varchar(20) NOT NULL,
  `SoLuong` decimal(16,3) NOT NULL CHECK (`SoLuong` > 0),
  `DonGia` decimal(12,2) NOT NULL CHECK (`DonGia` >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `cong_thuc_mon`
--

CREATE TABLE `cong_thuc_mon` (
  `MaMon` varchar(20) NOT NULL,
  `MaNL` varchar(20) NOT NULL,
  `DinhLuong` decimal(14,3) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `cong_thuc_mon`
--

INSERT INTO `cong_thuc_mon` (`MaMon`, `MaNL`, `DinhLuong`) VALUES
('M001', 'NL001', 1.000),
('M001', 'NL002', 0.080),
('M001', 'NL003', 0.030),
('M002', 'NL001', 1.000),
('M002', 'NL002', 0.090),
('M002', 'NL003', 0.035),
('M003', 'NL001', 1.000),
('M003', 'NL004', 1.000),
('M003', 'NL010', 0.050),
('M004', 'NL004', 1.000),
('M004', 'NL005', 0.150),
('M004', 'NL010', 0.050),
('M005', 'NL003', 0.025),
('M005', 'NL006', 0.200),
('M006', 'NL007', 1.000),
('M007', 'NL001', 2.000),
('M007', 'NL002', 0.160),
('M007', 'NL003', 0.060),
('M007', 'NL007', 1.000),
('M008', 'NL001', 4.000),
('M008', 'NL002', 0.320),
('M008', 'NL003', 0.120),
('M008', 'NL006', 0.400),
('M008', 'NL007', 2.000),
('M009', 'NL008', 0.150),
('M010', 'NL001', 1.000),
('M010', 'NL002', 0.080),
('M010', 'NL003', 0.030),
('M010', 'NL009', 0.050);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `danh_muc`
--

CREATE TABLE `danh_muc` (
  `TenDM` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `danh_muc`
--

INSERT INTO `danh_muc` (`TenDM`) VALUES
('Burger'),
('Combo'),
('Gà rán'),
('Món kèm'),
('Nước uống');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `hoa_don`
--

CREATE TABLE `hoa_don` (
  `MaHD` int(11) NOT NULL,
  `NgayLap` datetime NOT NULL DEFAULT current_timestamp(),
  `TongTien` decimal(14,2) NOT NULL DEFAULT 0.00,
  `PhuongThuc` varchar(30) NOT NULL DEFAULT 'TIEN_MAT',
  `MaKH` int(11) DEFAULT NULL,
  `HinhThuc` varchar(20) NOT NULL DEFAULT 'TAI_CHO',
  `TrangThai` varchar(30) NOT NULL DEFAULT 'CHO_CHE_BIEN',
  `TrangThaiTT` varchar(30) NOT NULL DEFAULT 'CHUA_THANH_TOAN',
  `TienNhan` decimal(14,2) DEFAULT NULL,
  `TienThua` decimal(14,2) DEFAULT NULL,
  `MaGiaoDich` varchar(100) DEFAULT NULL,
  `NgayThanhToan` datetime DEFAULT NULL,
  `NguoiThu` varchar(80) DEFAULT NULL,
  `LyDoHuy` varchar(255) DEFAULT NULL,
  `NgayHuy` datetime DEFAULT NULL,
  `NguoiHuy` varchar(80) DEFAULT NULL,
  `HoanKho` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `hoa_don`
--

INSERT INTO `hoa_don` (`MaHD`, `NgayLap`, `TongTien`, `PhuongThuc`, `MaKH`, `HinhThuc`, `TrangThai`, `TrangThaiTT`, `TienNhan`, `TienThua`, `MaGiaoDich`, `NgayThanhToan`, `NguoiThu`, `LyDoHuy`, `NgayHuy`, `NguoiHuy`, `HoanKho`) VALUES
(1, '2026-11-08 11:17:16', 25000.00, 'TIEN_MAT', NULL, 'TAI_CHO', 'CHO_CHE_BIEN', 'CHUA_THANH_TOAN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(2, '2026-11-12 10:23:20', 128000.00, 'TIEN_MAT', NULL, 'TAI_CHO', 'CHO_CHE_BIEN', 'CHUA_THANH_TOAN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0),
(4, '2026-11-19 13:42:32', 214000.00, 'TIEN_MAT', NULL, 'TAI_CHO', 'CHO_CHE_BIEN', 'CHUA_THANH_TOAN', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 0);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `khach_hang`
--

CREATE TABLE `khach_hang` (
  `MaKH` int(11) NOT NULL,
  `TenKH` varchar(120) NOT NULL,
  `SDT` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lich_su_don`
--

CREATE TABLE `lich_su_don` (
  `ID` bigint(20) NOT NULL,
  `MaHD` int(11) NOT NULL,
  `ThoiGian` datetime DEFAULT current_timestamp(),
  `HanhDong` varchar(120) NOT NULL,
  `NguoiThucHien` varchar(80) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lich_su_kho`
--

CREATE TABLE `lich_su_kho` (
  `ID` bigint(20) NOT NULL,
  `MaNL` varchar(20) NOT NULL,
  `ThoiGian` datetime NOT NULL DEFAULT current_timestamp(),
  `Truoc` decimal(16,3) NOT NULL,
  `Sau` decimal(16,3) NOT NULL,
  `NguoiThucHien` varchar(80) DEFAULT NULL,
  `LyDo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `monan`
--

CREATE TABLE `monan` (
  `MaMon` varchar(20) NOT NULL,
  `TenMon` varchar(100) NOT NULL,
  `Gia` decimal(12,2) NOT NULL,
  `TrangThai` tinyint(1) NOT NULL DEFAULT 1,
  `ChoPhepBan` tinyint(1) NOT NULL DEFAULT 1,
  `DanhMuc` varchar(80) DEFAULT NULL,
  `HinhAnh` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `monan`
--

INSERT INTO `monan` (`MaMon`, `TenMon`, `Gia`, `TrangThai`, `ChoPhepBan`, `DanhMuc`, `HinhAnh`) VALUES
('M001', 'Gà rán truyền thống', 35000.00, 1, 1, NULL, NULL),
('M002', 'Gà giòn cay', 39000.00, 1, 1, NULL, NULL),
('M003', 'Burger Zinger', 55000.00, 0, 0, NULL, NULL),
('M004', 'Burger tôm', 49000.00, 1, 1, NULL, NULL),
('M005', 'Khoai tây chiên', 25000.00, 1, 1, NULL, NULL),
('M006', 'Pepsi', 15000.00, 1, 1, NULL, NULL),
('M007', 'Combo gà 2 miếng', 89000.00, 1, 1, NULL, NULL),
('M008', 'Combo gia đình', 199000.00, 1, 1, NULL, NULL),
('M009', 'Kem Sundae', 22000.00, 1, 1, NULL, NULL),
('M010', 'Gà sốt BBQ', 45000.00, 1, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `nha_cung_cap`
--

CREATE TABLE `nha_cung_cap` (
  `MaNCC` varchar(20) NOT NULL,
  `TenNCC` varchar(120) NOT NULL,
  `SDT` varchar(20) DEFAULT NULL,
  `DiaChi` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `phieu_nhap`
--

CREATE TABLE `phieu_nhap` (
  `MaPN` int(11) NOT NULL,
  `MaNCC` varchar(20) NOT NULL,
  `NgayNhap` datetime NOT NULL DEFAULT current_timestamp(),
  `NguoiNhap` varchar(80) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `ql_kho`
--

CREATE TABLE `ql_kho` (
  `MaNL` varchar(20) NOT NULL,
  `TenNL` varchar(100) NOT NULL,
  `DonVi` varchar(20) NOT NULL,
  `SoLuongTon` decimal(14,3) NOT NULL DEFAULT 0.000,
  `TonToiThieu` decimal(14,3) NOT NULL DEFAULT 5.000
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `ql_kho`
--

INSERT INTO `ql_kho` (`MaNL`, `TenNL`, `DonVi`, `SoLuongTon`, `TonToiThieu`) VALUES
('NL001', 'Ga mieng', 'mieng', 93.000, 5.000),
('NL002', 'Bot chien', 'kg', 14.430, 5.000),
('NL003', 'Dau chien', 'lit', 24.735, 5.000),
('NL004', 'Banh burger', 'cai', 59.000, 5.000),
('NL005', 'Nhan tom', 'kg', 11.850, 5.000),
('NL006', 'Khoai tay', 'kg', 29.600, 5.000),
('NL007', 'Pepsi', 'lon', 99.000, 5.000),
('NL008', 'Kem', 'kg', 15.000, 5.000),
('NL009', 'Sot BBQ', 'kg', 5.000, 5.000),
('NL010', 'Rau an kem', 'kg', 5.950, 5.000);

--
-- Bẫy `ql_kho`
--
DELIMITER $$
CREATE TRIGGER `trg_ql_kho_lich_su` AFTER UPDATE ON `ql_kho` FOR EACH ROW BEGIN
    IF OLD.SoLuongTon <> NEW.SoLuongTon THEN
        INSERT INTO `lich_su_kho`(`MaNL`, `Truoc`, `Sau`, `NguoiThucHien`, `LyDo`)
        VALUES (
            NEW.MaNL,
            OLD.SoLuongTon,
            NEW.SoLuongTon,
            COALESCE(@kfc_actor, CURRENT_USER()),
            COALESCE(@kfc_reason, 'Cập nhật kho')
        );
    END IF;
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `user`
--

CREATE TABLE `user` (
  `hoten` varchar(50) NOT NULL,
  `mk` varchar(255) NOT NULL,
  `TenNV` varchar(100) DEFAULT NULL,
  `SDT` varchar(15) DEFAULT NULL,
  `VaiTro` varchar(20) NOT NULL DEFAULT 'THU_NGAN',
  `HoatDong` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Đang đổ dữ liệu cho bảng `user`
--

INSERT INTO `user` (`hoten`, `mk`, `TenNV`, `SDT`, `VaiTro`, `HoatDong`) VALUES
('admin', 'pbkdf2$600000$IgSX6d1Q4azLHCUmVhdyvQ==$OESYirln+dxfkAcJZhbOb0zpqbAYMHiBYmJPzNXnqcE=', 'Quản trị viên', NULL, 'ADMIN', 1),
('Dang', 'pbkdf2$180000$1e0go5Rc3xTK0xarHarisA==$aNdlH9zAGFsCXkkNyv93gyr/lSYRuFu/Y1rJy9XyVcQ=', NULL, NULL, 'THU_NGAN', 1),
('Huy', 'pbkdf2$180000$ptuC40lIqReA9GXWaujs4g==$RReRg+j2ci1znNKyoQIhGUgfBJ6pNGj4ibXB2t3nPB4=', NULL, NULL, 'THU_NGAN', 1);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `chi_tiet_hoa_don`
--
ALTER TABLE `chi_tiet_hoa_don`
  ADD PRIMARY KEY (`MaHD`,`MaMon`),
  ADD KEY `MaMon` (`MaMon`);

--
-- Chỉ mục cho bảng `chi_tiet_nguyen_lieu_hoa_don`
--
ALTER TABLE `chi_tiet_nguyen_lieu_hoa_don`
  ADD PRIMARY KEY (`MaHD`,`MaNL`),
  ADD KEY `MaNL` (`MaNL`);

--
-- Chỉ mục cho bảng `chi_tiet_phieu_nhap`
--
ALTER TABLE `chi_tiet_phieu_nhap`
  ADD PRIMARY KEY (`MaPN`,`MaNL`),
  ADD KEY `MaNL` (`MaNL`);

--
-- Chỉ mục cho bảng `cong_thuc_mon`
--
ALTER TABLE `cong_thuc_mon`
  ADD PRIMARY KEY (`MaMon`,`MaNL`),
  ADD KEY `idx_ct_nl` (`MaNL`);

--
-- Chỉ mục cho bảng `danh_muc`
--
ALTER TABLE `danh_muc`
  ADD PRIMARY KEY (`TenDM`);

--
-- Chỉ mục cho bảng `hoa_don`
--
ALTER TABLE `hoa_don`
  ADD PRIMARY KEY (`MaHD`),
  ADD KEY `idx_hoadon_ngaylap` (`NgayLap`);

--
-- Chỉ mục cho bảng `khach_hang`
--
ALTER TABLE `khach_hang`
  ADD PRIMARY KEY (`MaKH`),
  ADD UNIQUE KEY `SDT` (`SDT`);

--
-- Chỉ mục cho bảng `lich_su_don`
--
ALTER TABLE `lich_su_don`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `MaHD` (`MaHD`);

--
-- Chỉ mục cho bảng `lich_su_kho`
--
ALTER TABLE `lich_su_kho`
  ADD PRIMARY KEY (`ID`),
  ADD KEY `MaNL` (`MaNL`,`ThoiGian`);

--
-- Chỉ mục cho bảng `monan`
--
ALTER TABLE `monan`
  ADD PRIMARY KEY (`MaMon`);

--
-- Chỉ mục cho bảng `nha_cung_cap`
--
ALTER TABLE `nha_cung_cap`
  ADD PRIMARY KEY (`MaNCC`);

--
-- Chỉ mục cho bảng `phieu_nhap`
--
ALTER TABLE `phieu_nhap`
  ADD PRIMARY KEY (`MaPN`),
  ADD KEY `MaNCC` (`MaNCC`);

--
-- Chỉ mục cho bảng `ql_kho`
--
ALTER TABLE `ql_kho`
  ADD PRIMARY KEY (`MaNL`);

--
-- Chỉ mục cho bảng `user`
--
ALTER TABLE `user`
  ADD UNIQUE KEY `uq_user_hoten` (`hoten`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `hoa_don`
--
ALTER TABLE `hoa_don`
  MODIFY `MaHD` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT cho bảng `khach_hang`
--
ALTER TABLE `khach_hang`
  MODIFY `MaKH` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `lich_su_don`
--
ALTER TABLE `lich_su_don`
  MODIFY `ID` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `lich_su_kho`
--
ALTER TABLE `lich_su_kho`
  MODIFY `ID` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `phieu_nhap`
--
ALTER TABLE `phieu_nhap`
  MODIFY `MaPN` int(11) NOT NULL AUTO_INCREMENT;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `chi_tiet_hoa_don`
--
ALTER TABLE `chi_tiet_hoa_don`
  ADD CONSTRAINT `chi_tiet_hoa_don_ibfk_1` FOREIGN KEY (`MaHD`) REFERENCES `hoa_don` (`MaHD`) ON DELETE CASCADE,
  ADD CONSTRAINT `chi_tiet_hoa_don_ibfk_2` FOREIGN KEY (`MaMon`) REFERENCES `monan` (`MaMon`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
