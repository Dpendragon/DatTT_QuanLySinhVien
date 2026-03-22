CREATE DATABASE QuanLySinhVienDB;
GO
USE QuanLySinhVienDB;
GO

-- Bảng Tài Khoản (Đăng nhập)
CREATE TABLE TaiKhoan (
	ID INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(50) NOT NULL,
	Email VARCHAR(50) UNIQUE NOT NULL,
    [Password] VARCHAR(50) NOT NULL
);
GO

-- Bảng Lớp Học
CREATE TABLE LopHoc (
    MaLop VARCHAR(20) PRIMARY KEY,
    TenLop NVARCHAR(20) NOT NULL,
    GhiChu NVARCHAR(100)
);
GO

-- Bảng Sinh Viên
CREATE TABLE SinhVien (
    MaSV VARCHAR(20) PRIMARY KEY,
    TenSV NVARCHAR(100) NOT NULL,
	GioiTinh NVARCHAR(10),
    NgaySinh DATE,
    Lop VARCHAR(20),
    FOREIGN KEY (Lop) REFERENCES LopHoc(MaLop)
);
GO

-- Dữ liệu
INSERT INTO TaiKhoan (Username, Email, Password) 
VALUES 
('DatTT', 'dat@gmail.com', '4000568'),
('admin1', 'admin1@gmail.com', '246810');
GO

INSERT INTO LopHoc (MaLop, TenLop)
VALUES 
('CNTT01', '68PM1'),
('CNTT02', '68PM1'),
('MMT01', '69MH1'),
('MMT02', '69MH2'),
('CNTT03', '67PM3');
GO

INSERT INTO SinhVien (MaSV, TenSV, GioiTinh, NgaySinh, Lop)
VALUES 
	('112233', N'Nguyễn Thanh Tùng', N'Nam', '2004-10-12', 'CNTT01'),
	('445566', N'Lý Thu Thảo', N'Nữ', '2004-03-25', 'CNTT01'),
	('778899', N'Bùi Quốc Khánh', N'Nam', '2003-12-05', 'CNTT01'),
	('102030', N'Phạm Quỳnh Anh', N'Nữ', '2004-01-18', 'CNTT01'),
	('405060', N'Đinh Văn Thái', N'Nam', '2003-11-20', 'CNTT01'),
	('708090', N'Trương Tố Uyên', N'Nữ', '2004-07-07', 'CNTT01'),
	('213141', N'Vũ Đức Toàn', N'Nam', '2003-02-14', 'CNTT02'),
	('516171', N'Đoàn Hải Yến', N'Nữ', '2004-05-30', 'CNTT02'),
	('819101', N'Ngô Tiến Đạt', N'Nam', '2004-08-19', 'CNTT02'),
	('324252', N'Châu Mỹ Hạnh', N'Nữ', '2003-09-21', 'CNTT02'),
	('627282', N'Đặng Quang Vinh', N'Nam', '2004-11-11', 'CNTT02'),
	('920212', N'Tạ Bích Diệp', N'Nữ', '2004-12-25', 'CNTT02'),
	('135791', N'Lương Thế Vỹ', N'Nam', '2003-06-08', 'MMT01'),
	('246802', N'Dương Quỳnh Chi', N'Nữ', '2004-02-15', 'MMT01'),
	('369123', N'Hồ Nhật Minh', N'Nam', '2003-10-22', 'MMT01'),
	('481216', N'Cao Thanh Mai', N'Nữ', '2004-04-04', 'MMT01'),
	('501520', N'Đỗ Phương Nam', N'Nam', '2003-03-17', 'MMT01'),
	('602430', N'Phan Thị Huệ', N'Nữ', '2004-09-02', 'MMT01'),
	('703540', N'Khổng Minh Tuấn', N'Nam', '2003-01-28', 'MMT02'),
	('804650', N'Tống Kim Ngân', N'Nữ', '2004-08-08', 'MMT02'),
	('905760', N'Chu Đại Cương', N'Nam', '2003-04-12', 'MMT02'),
	('016870', N'Phí Minh Ngọc', N'Nữ', '2004-10-31', 'MMT02'),
	('127980', N'Vương Tuấn Dũng', N'Nam', '2003-07-26', 'MMT02'),
	('238090', N'Trần Cẩm Tú', N'Nữ', '2004-06-16', 'MMT02'),
	('349101', N'Nguyễn Hoàng Long', N'Nam', '2003-12-12', 'CNTT03'),
	('450212', N'Lê Phương Thúy', N'Nữ', '2004-01-05', 'CNTT03'),
	('561323', N'Hoàng Nhật Vượng', N'Nam', '2003-05-01', 'CNTT03'),
	('672434', N'Đặng Thùy Trâm', N'Nữ', '2004-02-29', 'CNTT03'),
	('783545', N'Võ Trung Kiên', N'Nam', '2003-09-15', 'CNTT03'),
	('894656', N'Nguyễn Thị Thanh', N'Nữ', '2004-11-22', 'CNTT03');
GO