CREATE TABLE NhaCungCap
(
  MaNCC CHAR(5) NOT NULL,
  Ten NVARCHAR(100) NOT NULL,
  DiaChi NVARCHAR(255) NOT NULL,
  SoDienThoai CHAR(10) NOT NULL,
  Email VARCHAR(255) NOT NULL,
  PRIMARY KEY (MaNCC)
);

CREATE TABLE NhanVien
(
  MaNV CHAR(5) NOT NULL,
  HoTen NVARCHAR(50) NOT NULL,
  Email VARCHAR(255) NOT NULL,
  SoDienThoai CHAR(10) NOT NULL,
  NgayVaoLam DATE NOT NULL,
  NgaySinh DATE NOT NULL,
  DiaChi NVARCHAR(255) NOT NULL,
  PRIMARY KEY (MaNV)
);

CREATE TABLE KhoHang
(
  MaKho CHAR(5) NOT NULL,
  TenKho NVARCHAR(100) NOT NULL,
  DiaChi NVARCHAR(255) NOT NULL,
  SoLuongTon INT NOT NULL,
  MaNCC CHAR(5) NOT NULL,
  MaNV CHAR(5) NOT NULL,
  PRIMARY KEY (MaKho),
  FOREIGN KEY (MaNCC) REFERENCES NhaCungCap(MaNCC),
  FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);

CREATE TABLE LoaiKh
(
  MaLoaiKH CHAR(5) NOT NULL,
  TenLoaiKH NVARCHAR(100) NOT NULL,
  QuyenLoi NVARCHAR(255) NOT NULL,
  PRIMARY KEY (MaLoaiKH)
);

CREATE TABLE LoaiSanPham
(
  MaLSP CHAR(5) NOT NULL,
  TenLoaiSP NVARCHAR(100) NOT NULL,
  Mota NVARCHAR(255) NOT NULL,
  MaKho CHAR(5) NOT NULL,
  PRIMARY KEY (MaLSP),
  FOREIGN KEY (MaKho) REFERENCES KhoHang(MaKho)
);

CREATE TABLE ChucVu
(
  MaCV CHAR(5) NOT NULL,
  TenChucVu NVARCHAR(100) NOT NULL,
  Luong decimal(18,3) NOT NULL,
  MaNV CHAR(5) NOT NULL,
  PRIMARY KEY (MaCV),
  FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)
);

CREATE TABLE SanPham
(
  MaSanPham CHAR(5) NOT NULL,
  TenSanPham NVARCHAR(100)  NULL,
  DonGia DECIMAL(18, 2) NOT NULL,
  SoLuongTon INT NOT NULL,
  MoTa NVARCHAR(255) NOT NULL,
  MaLSP CHAR(5) NOT NULL,
  PRIMARY KEY (MaSanPham),
  FOREIGN KEY (MaLSP) REFERENCES LoaiSanPham(MaLSP)
);

CREATE TABLE KhachHang
(
  MaKH CHAR(5) NOT NULL,
  HoTen NVARCHAR(100) NOT NULL,
  SoDienThoai CHAR(10) NOT NULL,
  DiaChi NVARCHAR(255) NOT NULL,
  Email VARCHAR(255) NOT NULL,
  MaLoaiKH CHAR(5) NOT NULL,
  PRIMARY KEY (MaKH),
  FOREIGN KEY (MaLoaiKH) REFERENCES LoaiKh(MaLoaiKH)
);

CREATE TABLE HoaDon
(
  MaHD CHAR(5) NOT NULL,
  NgayBan DATE NOT NULL,
  TongSL INT DEFAULT 0 ,
  TongTien DECIMAL (18,3) DEFAULT 0.0  NULL,
  MaKH CHAR(5) NOT NULL,
  MaNV CHAR(5) NOT NULL,
  PRIMARY KEY (MaHD),
  FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH),
  FOREIGN KEY (MaNV) REFERENCES NhanVien(MaNV)

);

CREATE TABLE ChiTietHoaDon
(
  MaHD CHAR(5) NOT NULL,
  SoLuong INT NOT NULL,
  ThanhTien DECIMAL(18,3) NOT NULL,
  MaSP CHAR(5) NOT NULL,
  PRIMARY KEY (MaHD, MaSP),
  FOREIGN KEY (MaHD) REFERENCES HoaDon(MaHD),
  FOREIGN KEY (MaSP) REFERENCES SanPham(MaSanPham)
);

CREATE TABLE BaoCaoDoanhThu
(
  MaSP CHAR(5) NOT NULL,
  TenSanPham NVARCHAR(100)  NULL,
  SoLuongBanRa INT NOT NULL,
  TongGiaTriBanRa DECIMAL(18, 2) NOT NULL,
  PRIMARY KEY (MaSP)
);


-- Bảng NhaCungCap
INSERT INTO NhaCungCap (MaNCC, Ten, DiaChi, SoDienThoai, Email) VALUES
('NCC01', N'Nhà cung cấp A', N'123 Đường A', 1234567890, 'nccA@example.com'),
('NCC02', N'Nhà cung cấp B', N'456 Đường B', 2345678901, 'nccB@example.com');

-- Bảng NhanVien
INSERT INTO NhanVien (MaNV, HoTen, Email, SoDienThoai, NgayVaoLam, NgaySinh, DiaChi) VALUES
('NV001', N'Nguyễn Văn A', 'nva@example.com', 9876543210, '2023-01-01', '1990-01-01', N'789 Đường C'),
('NV002', N'Trần Thị B', 'ttb@example.com', 8765432109, '2023-02-01', '1991-02-01', N'321 Đường D');

-- Bảng KhoHang
INSERT INTO KhoHang (MaKho, TenKho, DiaChi, SoLuongTon, MaNCC, MaNV) VALUES
('K001', N'Kho Hàng 1', N'987 Đường E', 100, 'NCC01', 'NV001'),
('K002', N'Kho Hàng 2', N'654 Đường F', 200, 'NCC02', 'NV002');

-- Bảng LoaiKh
INSERT INTO LoaiKh (MaLoaiKH, TenLoaiKH, QuyenLoi) VALUES
('LKH01', N'Loại KH A', N'Quyền lợi A'),
('LKH02', N'Loại KH B', N'Quyền lợi B');

-- Bảng LoaiSanPham
INSERT INTO LoaiSanPham (MaLSP, TenLoaiSP, Mota, MaKho) VALUES
('LSP01', N'Loại SP 1', N'Mô tả SP 1', 'K001'),
('LSP02', N'Loại SP 2', N'Mô tả SP 2', 'K002');

-- Bảng ChucVu
INSERT INTO ChucVu (MaCV, TenChucVu, Luong, MaNV) VALUES
('CV01', N'Chức vụ 1', 10000.000, 'NV001'),
('CV02', N'Chức vụ 2', 15000.000, 'NV002');

-- Bảng SanPham
INSERT INTO SanPham (MaSanPham, TenSanPham, DonGia, SoLuongTon, MoTa, MaLSP) VALUES
('SP001', N'Sản phẩm 1', 50.000, 50, N'Mô tả SP 1', 'LSP01'),
('SP002', N'Sản phẩm 2', 100.000, 100, N'Mô tả SP 2', 'LSP02');

-- Bảng KhachHang
INSERT INTO KhachHang (MaKH, HoTen, SoDienThoai, DiaChi, Email, MaLoaiKH) VALUES
('KH001', N'Khách hàng 1', 5678901234, N'111 Đường G', 'kh1@example.com', 'LKH01'),
('KH002', N'Khách hàng 2', 6789012345, N'222 Đường H', 'kh2@example.com', 'LKH02');

-- Bảng HoaDon
INSERT INTO HoaDon (MaHD, NgayBan, TongSL, TongTien, MaKH, MaNV) VALUES 
('HD001', '2023-07-01', 0, 0.0, 'KH001', 'NV001'),
('HD002', '2023-07-02', 0, 0.0, 'KH002', 'NV002');

-- Bảng ChiTietHoaDon
INSERT INTO ChiTietHoaDon (MaHD, SoLuong, ThanhTien, MaSP) VALUES
('HD001', 5, 900.000, 'SP002'),
('HD002', 10, 900.000, 'SP002');




-- Bảng BaoCaoDoanhThu
INSERT INTO BaoCaoDoanhThu (MaSP, TenSanPham, SoLuongBanRa, TongGiaTriBanRa)
SELECT 
    sp.MaSanPham,
    sp.TenSanPham,
    SUM(cthd.SoLuong) AS SoLuongBanRa,
    SUM(cthd.ThanhTien*cthd.SoLuong) AS TongGiaTriBanRa
FROM 
    ChiTietHoaDon cthd
JOIN 
    SanPham sp ON cthd.MaSP = sp.MaSanPham
GROUP BY 
    sp.MaSanPham, sp.TenSanPham;




	-- Thêm trigger tính toán mỗi lần có sản phẩm được bán ra --
CREATE TRIGGER trg_BaoCaoDoanhThu
ON ChiTietHoaDon
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    -- Xóa dữ liệu cũ trong bảng BaoCaoDoanhThu
    DELETE FROM BaoCaoDoanhThu;

    -- Thêm dữ liệu mới vào bảng BaoCaoDoanhThu
    INSERT INTO BaoCaoDoanhThu (MaSP, TenSanPham, SoLuongBanRa, TongGiaTriBanRa)
    SELECT 
        CH.MaSP,
        SP.TenSanPham,
        SUM(CH.SoLuong) AS SoLuongBanRa,
        SUM(CH.ThanhTien) AS TongGiaTriBanRa
    FROM ChiTietHoaDon CH
    INNER JOIN SanPham SP ON CH.MaSP = SP.MaSanPham
    GROUP BY CH.MaSP, SP.TenSanPham;
END;

drop trigger trg_BaoCaoDoanhThu



INSERT INTO ChiTietHoaDon (MaHD, SoLuong, ThanhTien, MaSP)
VALUES('HD003', 10, 49.000, 'SP002');



--Trigger khi thêm sản phẩm vào chi tiết hóa đơn

CREATE TRIGGER trg_UpdateChiTietHoaDon
ON ChiTietHoaDon
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    -- Cập nhật thành tiền sau khi INSERT hoặc UPDATE
    IF EXISTS (SELECT * FROM inserted)
    BEGIN
        -- Cập nhật giá trị ThanhTien trong ChiTietHoaDon
        UPDATE ChiTietHoaDon
        SET ThanhTien = sp.DonGia * i.SoLuong
        FROM ChiTietHoaDon c
        INNER JOIN inserted i ON c.MaHD = i.MaHD AND c.MaSP = i.MaSP
        INNER JOIN SanPham sp ON c.MaSP = sp.MaSanPham;

        -- Cập nhật tổng số lượng và tổng tiền trong HoaDon
        UPDATE HoaDon
        SET 
            TongSL = (SELECT SUM(SoLuong) FROM ChiTietHoaDon WHERE ChiTietHoaDon.MaHD = HoaDon.MaHD),
            TongTien = (SELECT SUM(ThanhTien) FROM ChiTietHoaDon WHERE ChiTietHoaDon.MaHD = HoaDon.MaHD)
        FROM HoaDon
        WHERE HoaDon.MaHD IN (SELECT DISTINCT MaHD FROM inserted);
    END

    -- Cập nhật tổng số lượng và tổng tiền sau khi DELETE
    IF EXISTS (SELECT * FROM deleted)
    BEGIN
        -- Cập nhật tổng số lượng và tổng tiền trong HoaDon
        UPDATE HoaDon
        SET 
            TongSL = (SELECT SUM(SoLuong) FROM ChiTietHoaDon WHERE ChiTietHoaDon.MaHD = HoaDon.MaHD),
            TongTien = (SELECT SUM(ThanhTien) FROM ChiTietHoaDon WHERE ChiTietHoaDon.MaHD = HoaDon.MaHD)
        FROM HoaDon
        WHERE HoaDon.MaHD IN (SELECT DISTINCT MaHD FROM deleted);
    END
END;








-- Xóa các bảng con trước
DROP TABLE IF EXISTS ChiTietHoaDon;
DROP TABLE IF EXISTS BaoCaoDoanhThu;
DROP TABLE IF EXISTS HoaDon;
DROP TABLE IF EXISTS SanPham;
DROP TABLE IF EXISTS ChucVu;
DROP TABLE IF EXISTS LoaiSanPham;
DROP TABLE IF EXISTS KhoHang;
DROP TABLE IF EXISTS KhachHang;
DROP TABLE IF EXISTS LoaiKh;
DROP TABLE IF EXISTS NhanVien;
DROP TABLE IF EXISTS NhaCungCap;



Select * from ChiTietHoaDon
select * from BaoCaoDoanhThu
select * from hoadon
select * from sanpham
select*from nhanvien
select*from khachhang

insert into Hoadon values ( 'HD001' , '2024-01-01' , 0, 0, 'KH001', 'NV001')
insert into ChiTietHoaDon values ('HD001', 5,0,'SP001')


insert into Hoadon values ( 'HD002' , '2024-01-02' , 0, 0, 'KH002', 'NV001')
insert into ChiTietHoaDon values ('HD002', 3,0,'SP002')



delete from ChiTietHoaDon
delete from Hoadon
delete from BaoCaodoanhThu