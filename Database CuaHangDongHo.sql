CREATE DATABASE DongHoCuaHang
USE DongHoCuaHang
GO
/****** Object:  Table [dbo].[NSXDongHo] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[NSXDongHo](
	[MaNhaSX] [varchar](10) NOT NULL,
	[TenNhaSX] [nvarchar](255) NULL,
	[DiaChiNhaSX] [nvarchar](250) NULL,
	[EmailNhaSX] [nvarchar](50) NULL,
	[SDTNhaSX] [varchar](15) NOT NULL,
 CONSTRAINT [pk_NSXDongHo] PRIMARY KEY CLUSTERED 
(
	[MaNhaSX] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Dong_DongHo] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DongDongHo](
	[MaDong] [char](4) NOT NULL,
	[TenDong] [nvarchar](25) NOT NULL,
	[GiaDong] [real] NOT NULL,
	[SoLuongTon] [int] NOT NULL,
	[ThoiHanBH] [int] NOT NULL,
	[MaNhaSX] [varchar](10) NOT NULL,
 CONSTRAINT [pk_DongDongHo] PRIMARY KEY CLUSTERED 
(
	[MaDong] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],
 CONSTRAINT [fk_DongDongHo_NSXDongHo] FOREIGN KEY ([MaNhaSX]) REFERENCES [dbo].[NSXDongHo]([MaNhaSX])
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[NhanVien] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[NhanVien](
	[MaNV] [char](4) NOT NULL,
	[HoTenNV] [nvarchar](255) NOT NULL,
	[GioiTinhNV] [nvarchar](3) NULL,
	[NgaySinhNV] [date] NOT NULL,
	[SDTNV] [varchar](15) NOT NULL,
	[DiaChiNV] [nvarchar](255) ,
	[EmailNV] [nvarchar](55) NOT NULL,
	[MucLuong] [real] NOT NULL,
	[MaNVquanly] [int] ,
 CONSTRAINT [pk_NhanVien] PRIMARY KEY CLUSTERED 
(
	[MaNV] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[KhachHang] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[KhachHang](
	[MaKH] [char](4) NOT NULL,
	[HoTenKH] [nvarchar](255) NOT NULL,
	[GioiTinhKH] [nvarchar](3) NULL,
	[NgaySinhKH] [date] NOT NULL,
	[SDTKH] [varchar](15) NOT NULL,
	[DiaChiKH] [nvarchar](255) ,
	[EmailKH] [nvarchar](55) NOT NULL,
 CONSTRAINT [pk_KhachHang] PRIMARY KEY CLUSTERED 
(
	[MaKH] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PhieuNhap] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PhieuNhap](
	[MaPN] [char](4) NOT NULL,
	[NgayPhieuNhap] [date] NOT NULL,
	[MaNhaSX] [varchar](10) NOT NULL,
	[MaNV] [char](4) NOT NULL,
 CONSTRAINT [pk_PhieuNhap] PRIMARY KEY CLUSTERED 
(
	[MaPN] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],

 CONSTRAINT [fk_PhieuNhap_NSXDongHo] 
 FOREIGN KEY ([MaNhaSX]) REFERENCES [dbo].[NSXDongHo]([MaNhaSX]),

 CONSTRAINT [fk_PhieuNhap_NhanVien] 
 FOREIGN KEY ([MaNV]) REFERENCES [dbo].[NhanVien]([MaNV])

) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ChiTietPhieuNhap] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ChiTietPhieuNhap](
	[MaPN] [char](4) NOT NULL,
	[MaDong] [char](4) NOT NULL,
	[SoLuongSP] [int] NOT NULL,
	[GiaNhap] [real] NOT NULL,
 CONSTRAINT [pk_ChiTietPhieuNhap] PRIMARY KEY CLUSTERED 
(
	[MaPN] ASC,
	[MaDong] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],

 CONSTRAINT [fk_ChiTietPhieuNhap_PhieuNhap] 
 FOREIGN KEY ([MaPN]) REFERENCES [dbo].[PhieuNhap]([MaPN]),

 CONSTRAINT [fk_ChiTietPhieuNhap_DongDongHo] 
 FOREIGN KEY ([MaDong]) REFERENCES [dbo].[DongDongHo]([MaDong])

) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PhieuDatHang] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PhieuDatHang](
	[MaPDH] [char](4) NOT NULL,
	[NgayDatHang] [date] NOT NULL,
	[NgayCoTheLay] [date] NOT NULL,
	[TrangThaiDatHang] [nvarchar](50) NOT NULL,
	[MaKH] [char](4) NOT NULL,
	[MaNV] [char](4) NOT NULL,
 CONSTRAINT [pk_PhieuDatHang] PRIMARY KEY CLUSTERED 
(
	[MaPDH] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],

 CONSTRAINT [fk_PhieuDatHang_KhachHang] 
 FOREIGN KEY ([MaKH]) REFERENCES [dbo].[KhachHang]([MaKH]),

 CONSTRAINT [fk_PhieuDatHang_NhanVien] 
 FOREIGN KEY ([MaNV]) REFERENCES [dbo].[NhanVien]([MaNV])

) ON [PRIMARY]
GO
ALTER TABLE [dbo].[PhieuDatHang]
ADD CONSTRAINT CK_NgayDat_NgayLay
CHECK (NgayCoTheLay > NgayDatHang);
/****** Object:  Table [dbo].[ChiTietPhieuDatHang] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ChiTietPhieuDatHang](
	[MaPDH] [char](4) NOT NULL,
	[MaDong] [char](4) NOT NULL,
	[SoLuongSP] [int] NOT NULL,
	[Giamgia_phantram] [int] NOT NULL,
	[GiaNhap] [real] NOT NULL,
 CONSTRAINT [pk_ChiTietPhieuDatHang] PRIMARY KEY CLUSTERED 
(
	[MaPDH] ASC,
	[MaDong] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],

 CONSTRAINT [fk_ChiTietPhieuDatHang_PhieuDatHang] 
 FOREIGN KEY ([MaPDH]) REFERENCES [dbo].[PhieuDatHang]([MaPDH]),

 CONSTRAINT [fk_ChiTietPhieuDatHang_DongDongHo] 
 FOREIGN KEY ([MaDong]) REFERENCES [dbo].[DongDongHo]([MaDong])

) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[HoaDon] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[HoaDon](
	[MaHoaDon] [char](4) NOT NULL,
	[NgayHoaDon] [date] NOT NULL,
	[MaPDH] [char](4) NOT NULL,
	[MaNV] [char](4) NOT NULL,
 CONSTRAINT [pk_HoaDon] PRIMARY KEY CLUSTERED 
(
	[MaHoaDon] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],

 CONSTRAINT [fk_HoaDon_PhieuDatHang] 
 FOREIGN KEY ([MaPDH]) REFERENCES [dbo].[PhieuDatHang]([MaPDH]),

 CONSTRAINT [fk_HoaDon_NhanVien] 
 FOREIGN KEY ([MaNV]) REFERENCES [dbo].[NhanVien]([MaNV])

) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[PhieuTra] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[PhieuTra](
    [MaPhieuTra] [char](4) NOT NULL,
	[MaHoaDon] [char](4) NOT NULL,
	[MaNV] [char](4) NOT NULL,
 CONSTRAINT [pk_PhieuTra] PRIMARY KEY CLUSTERED 
(
	[MaPhieuTra] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],

 CONSTRAINT [fk_PhieuTra_HoaDon] 
 FOREIGN KEY ([MaHoaDon]) REFERENCES [dbo].[HoaDon]([MaHoaDon]),

 CONSTRAINT [fk_PhieuTra_NhanVien] 
 FOREIGN KEY ([MaNV]) REFERENCES [dbo].[NhanVien]([MaNV])

) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[ChiTietPhieuTra] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[ChiTietPhieuTra](
	[MaPhieuTra] [char](4) NOT NULL,
	[MaDong] [char](4) NOT NULL,
	[SoLuongTra] [int] NOT NULL,
	[ThoiGianTra] [date] NOT NULL,
 CONSTRAINT [pk_ChiTietPhieuTra] PRIMARY KEY CLUSTERED 
(
	[MaPhieuTra] ASC,
	[MaDong] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],

 CONSTRAINT [fk_ChiTietPhieuTra_PhieuTra] 
 FOREIGN KEY ([MaPhieuTra]) REFERENCES [dbo].[PhieuTra]([MaPhieuTra]),

 CONSTRAINT [fk_ChiTietPhieuTra_DongDongHo] 
 FOREIGN KEY ([MaDong]) REFERENCES [dbo].[DongDongHo]([MaDong])

) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[DongHo1] ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[DongHo1](
    [Seri] [varchar](6) NOT NULL,
	[Size] [nvarchar](20) NOT NULL,
	[Color] [nvarchar](20) NOT NULL,
	[MaDong] [char](4) NOT NULL,
	[MaHoaDon] [char](4) NOT NULL,
 CONSTRAINT [pk_DongHo1] PRIMARY KEY CLUSTERED 
(
	[Seri] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY],

 CONSTRAINT [fk_PhieuNhap_DongDongHo] 
 FOREIGN KEY ([MaDong]) REFERENCES [dbo].[DongDongHo]([MaDong]),

 CONSTRAINT [fk_PhieuNhap_HoaDon] 
 FOREIGN KEY ([MaHoaDon]) REFERENCES [dbo].[HoaDon]([MaHoaDon])

) ON [PRIMARY]
GO
INSERT [dbo].[NSXDongHo] ([MaNhaSX], [TenNhaSX], [DiaChiNhaSX], [EmailNhaSX], [SDTNhaSX]) 
VALUES (N'NS01', N'CÔNG TY CASIO', N'TOKYO, JAPAN', N'casio@gmail.com', N'0901234567')

GO
INSERT [dbo].[NSXDongHo] ([MaNhaSX], [TenNhaSX], [DiaChiNhaSX], [EmailNhaSX], [SDTNhaSX]) 
VALUES (N'NS02', N'CÔNG TY SEIKO', N'OSAKA, JAPAN', N'seiko@gmail.com', N'0912345678')

GO
INSERT [dbo].[NSXDongHo] ([MaNhaSX], [TenNhaSX], [DiaChiNhaSX], [EmailNhaSX], [SDTNhaSX]) 
VALUES (N'NS03', N'CÔNG TY ROLEX', N'GENEVA, SWITZERLAND', N'rolex@gmail.com', N'0923456789')
GO
INSERT [dbo].[DongDongHo] ([MaDong], [TenDong], [GiaDong], [SoLuongTon], [ThoiHanBH], [MaNhaSX]) VALUES ('D001', N'CASIO G-SHOCK', 2500000, 10, 24, 'NS01')
GO
INSERT [dbo].[DongDongHo] ([MaDong], [TenDong], [GiaDong], [SoLuongTon], [ThoiHanBH], [MaNhaSX]) VALUES ('D002', N'SEIKO SPORT', 3500000, 8, 24, 'NS02')
GO
INSERT [dbo].[DongDongHo] ([MaDong], [TenDong], [GiaDong], [SoLuongTon], [ThoiHanBH], [MaNhaSX]) VALUES ('D003', N'ROLEX SUB', 15000000, 5, 36, 'NS03')
GO
INSERT [dbo].[DongDongHo] ([MaDong], [TenDong], [GiaDong], [SoLuongTon], [ThoiHanBH], [MaNhaSX]) VALUES ('D004', N'CITIZEN ECO', 4500000, 12, 24, 'NS01')
GO
INSERT [dbo].[DongDongHo] ([MaDong], [TenDong], [GiaDong], [SoLuongTon], [ThoiHanBH], [MaNhaSX]) VALUES ('D005', N'TISSOT 1853', 7000000, 6, 24, 'NS02')
GO
INSERT [dbo].[NhanVien] ([MaNV], [HoTenNV], [GioiTinhNV], [NgaySinhNV], [SDTNV], [DiaChiNV], [EmailNV], [MucLuong], [MaNVquanly]) 
VALUES ('0011', N'Nguyễn Văn A', N'Nam', '2000-01-01', '0901111111', N'Hà Nội', 'a@gmail.com', 8000000, NULL)
GO
INSERT [dbo].[NhanVien] VALUES ('0101', N'Trần Thị B', N'Nữ', '1999-02-02', '0902222222', N'Hà Nội', 'b@gmail.com', 9000000, '0011')
GO
INSERT [dbo].[NhanVien] VALUES ('0102', N'Lê Văn C', N'Nam', '1998-03-03', '0903333333', N'Hà Nội', 'c@gmail.com', 8500000, '0011')
GO
INSERT [dbo].[NhanVien] VALUES ('1102', N'Phạm Thị D', N'Nữ', '2001-04-04', '0904444444', N'Hà Nội', 'd@gmail.com', 7500000, '0101')
GO
INSERT [dbo].[NhanVien] VALUES ('2202', N'Hoàng Văn E', N'Nam', '1997-05-05', '0905555555', N'Hà Nội', 'e@gmail.com', 9500000, '0101')
GO
INSERT [dbo].[KhachHang] ([MaKH], [HoTenKH], [GioiTinhKH], [NgaySinhKH], [SDTKH], [DiaChiKH], [EmailKH]) VALUES ('KH01', N'Nguyễn Văn H', N'Nam', '2002-01-01', '0911111111', N'Hà Nội', 'h@gmail.com')
GO
INSERT [dbo].[KhachHang] ([MaKH], [HoTenKH], [GioiTinhKH], [NgaySinhKH], [SDTKH], [DiaChiKH], [EmailKH]) VALUES ('KH02', N'Trần Thị I', N'Nữ', '2003-02-02', '0912222222', N'Hà Nội', 'i@gmail.com')
GO
INSERT [dbo].[KhachHang] ([MaKH], [HoTenKH], [GioiTinhKH], [NgaySinhKH], [SDTKH], [DiaChiKH], [EmailKH]) VALUES ('KH03', N'Lê Văn K', N'Nam', '2001-03-03', '0913333333', N'Hà Nội', 'k@gmail.com')
GO
INSERT [dbo].[KhachHang] ([MaKH], [HoTenKH], [GioiTinhKH], [NgaySinhKH], [SDTKH], [DiaChiKH], [EmailKH]) VALUES ('KH04', N'Phạm Thị L', N'Nữ', '2000-04-04', '0914444444', N'Hà Nội', 'l@gmail.com')
GO
INSERT [dbo].[KhachHang] ([MaKH], [HoTenKH], [GioiTinhKH], [NgaySinhKH], [SDTKH], [DiaChiKH], [EmailKH]) VALUES ('KH05', N'Hoàng Văn M', N'Nam', '1999-05-05', '0915555555', N'Hà Nội', 'm@gmail.com')
GO
INSERT [dbo].[PhieuNhap] ([MaPN], [NgayPhieuNhap], [MaNhaSX], [MaNV]) VALUES ('PN01', '2025-01-01', 'NS01', '0011')
GO
INSERT [dbo].[PhieuNhap] ([MaPN], [NgayPhieuNhap], [MaNhaSX], [MaNV]) VALUES ('PN02', '2025-01-05', 'NS02', '0101')
GO
INSERT [dbo].[PhieuNhap] ([MaPN], [NgayPhieuNhap], [MaNhaSX], [MaNV]) VALUES ('PN03', '2025-01-10', 'NS03', '0102')
GO
INSERT [dbo].[PhieuNhap] ([MaPN], [NgayPhieuNhap], [MaNhaSX], [MaNV]) VALUES ('PN04', '2025-01-15', 'NS01', '1102')
GO
INSERT [dbo].[PhieuNhap] ([MaPN], [NgayPhieuNhap], [MaNhaSX], [MaNV]) VALUES ('PN05', '2025-01-20', 'NS02', '2202')
GO
INSERT [dbo].[ChiTietPhieuNhap] ([MaPN], [MaDong], [SoLuongSP], [GiaNhap]) VALUES ('PN01', 'D001', 5, 2000000)
GO
INSERT [dbo].[ChiTietPhieuNhap] ([MaPN], [MaDong], [SoLuongSP], [GiaNhap]) VALUES ('PN01', 'D004', 2, 4000000)
GO
INSERT [dbo].[ChiTietPhieuNhap] ([MaPN], [MaDong], [SoLuongSP], [GiaNhap]) VALUES ('PN02', 'D002', 3, 3000000)
GO
INSERT [dbo].[ChiTietPhieuNhap] ([MaPN], [MaDong], [SoLuongSP], [GiaNhap]) VALUES ('PN03', 'D003', 2, 12000000)
GO
INSERT [dbo].[ChiTietPhieuNhap] ([MaPN], [MaDong], [SoLuongSP], [GiaNhap]) VALUES ('PN04', 'D004', 6, 4000000)
GO
INSERT [dbo].[ChiTietPhieuNhap] ([MaPN], [MaDong], [SoLuongSP], [GiaNhap]) VALUES ('PN05', 'D005', 4, 6000000)
GO
INSERT [dbo].[PhieuDatHang] ([MaPDH], [NgayDatHang],[NgayCoTheLay], [TrangThaiDatHang], [MaKH], [MaNV]) VALUES ('PD01', '2025-02-01', '2025-02-03', N'Đã đặt', 'KH01', '0011')
GO
INSERT [dbo].[PhieuDatHang] ([MaPDH], [NgayDatHang],[NgayCoTheLay], [TrangThaiDatHang], [MaKH], [MaNV]) VALUES ('PD02', '2025-02-03','2025-02-05', N'Đang xử lý', 'KH02', '0101')
GO
INSERT [dbo].[PhieuDatHang] ([MaPDH], [NgayDatHang],[NgayCoTheLay], [TrangThaiDatHang], [MaKH], [MaNV]) VALUES ('PD03', '2025-02-05','2025-02-07', N'Đã giao', 'KH03', '0102')
GO
INSERT [dbo].[PhieuDatHang] ([MaPDH], [NgayDatHang],[NgayCoTheLay], [TrangThaiDatHang], [MaKH], [MaNV]) VALUES ('PD04', '2025-02-07','2025-02-09', N'Đã hủy', 'KH04', '1102')
GO
INSERT [dbo].[PhieuDatHang] ([MaPDH], [NgayDatHang],[NgayCoTheLay], [TrangThaiDatHang], [MaKH], [MaNV]) VALUES ('PD05', '2025-02-10','2025-02-11', N'Đã đặt', 'KH05', '2202')
GO
INSERT [dbo].[ChiTietPhieuDatHang] ([MaPDH], [MaDong], [SoLuongSP], [Giamgia_phantram], [GiaNhap]) VALUES ('PD01', 'D001', 2, 10, 2500000)
GO
INSERT [dbo].[ChiTietPhieuDatHang] ([MaPDH], [MaDong], [SoLuongSP], [Giamgia_phantram], [GiaNhap]) VALUES ('PD01', 'D004', 1, 5, 4500000)
GO
INSERT [dbo].[ChiTietPhieuDatHang] ([MaPDH], [MaDong], [SoLuongSP], [Giamgia_phantram], [GiaNhap]) VALUES ('PD02', 'D002', 1, 5, 3500000)
GO
INSERT [dbo].[ChiTietPhieuDatHang] ([MaPDH], [MaDong], [SoLuongSP], [Giamgia_phantram], [GiaNhap]) VALUES ('PD03', 'D003', 1, 0, 15000000)
GO
INSERT [dbo].[ChiTietPhieuDatHang] ([MaPDH], [MaDong], [SoLuongSP], [Giamgia_phantram], [GiaNhap]) VALUES ('PD04', 'D004', 3, 15, 4500000)
GO
INSERT [dbo].[ChiTietPhieuDatHang] ([MaPDH], [MaDong], [SoLuongSP], [Giamgia_phantram], [GiaNhap]) VALUES ('PD05', 'D005', 2, 20, 7000000)
GO
INSERT [dbo].[HoaDon] ([MaHoaDon], [NgayHoaDon], [MaPDH], [MaNV]) 
VALUES ('HD01', '2025-02-05', 'PD01', '0101')
GO
INSERT [dbo].[HoaDon] ([MaHoaDon], [NgayHoaDon], [MaPDH], [MaNV]) 
VALUES ('HD02', '2025-02-06', 'PD02', '0101')
GO
INSERT [dbo].[HoaDon] ([MaHoaDon], [NgayHoaDon], [MaPDH], [MaNV]) 
VALUES ('HD03', '2025-02-07', 'PD03', '0101')
GO
INSERT [dbo].[PhieuTra] ([MaPhieuTra], [MaHoaDon], [MaNV]) 
VALUES ('PT01', 'HD01', '0101')
GO
INSERT [dbo].[PhieuTra] ([MaPhieuTra], [MaHoaDon], [MaNV]) 
VALUES ('PT02', 'HD02', '0101')
GO
INSERT [dbo].[PhieuTra] ([MaPhieuTra], [MaHoaDon], [MaNV]) 
VALUES ('PT03', 'HD03', '0101')
GO
INSERT [dbo].[ChiTietPhieuTra] ([MaPhieuTra], [MaDong], [SoLuongTra], [ThoiGianTra]) 
VALUES ('PT01', 'D001', 2, '2025-02-10')
GO
INSERT [dbo].[ChiTietPhieuTra] ([MaPhieuTra], [MaDong], [SoLuongTra], [ThoiGianTra]) 
VALUES ('PT01', 'D002', 1, '2025-02-10')
GO
INSERT [dbo].[ChiTietPhieuTra] ([MaPhieuTra], [MaDong], [SoLuongTra], [ThoiGianTra]) 
VALUES ('PT02', 'D001', 1, '2025-02-12')
GO
INSERT [dbo].[ChiTietPhieuTra] ([MaPhieuTra], [MaDong], [SoLuongTra], [ThoiGianTra]) 
VALUES ('PT03', 'D003', 3, '2025-02-15')
GO
INSERT [dbo].[DongHo1] ([Seri], [Size], [Color], [MaDong], [MaHoaDon]) 
VALUES ('S001', '42mm', N'Đen', 'D001', 'HD01')
GO
INSERT [dbo].[DongHo1] ([Seri], [Size], [Color], [MaDong], [MaHoaDon]) 
VALUES ('S002', '40mm', N'Bạc', 'D002', 'HD01')
GO
INSERT [dbo].[DongHo1] ([Seri], [Size], [Color], [MaDong], [MaHoaDon]) 
VALUES ('S003', '44mm', N'Vàng', 'D003', 'HD02')
GO
INSERT [dbo].[DongHo1] ([Seri], [Size], [Color], [MaDong], [MaHoaDon]) 
VALUES ('S004', '42mm', N'Đỏ', 'D001', 'HD03')
GO
GO
CREATE TRIGGER TRG_KiemTra_SoLuongDat
ON [dbo].[ChiTietPhieuDatHang]
AFTER INSERT, UPDATE
AS
BEGIN
    -- Kiểm tra mã dòng có tồn tại không
    IF EXISTS (
        SELECT 1
        FROM inserted i
        LEFT JOIN DongDongHo d ON i.MaDong = d.MaDong
        WHERE d.MaDong IS NULL
    )
    BEGIN
        RAISERROR (N'Mã dòng không tồn tại trong danh mục!', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END

    -- Kiểm tra số lượng đặt <= tồn kho
    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN DongDongHo d ON i.MaDong = d.MaDong
        WHERE i.SoLuongSP > d.SoLuongTon
    )
    BEGIN
        RAISERROR (N'Số lượng đặt vượt quá số lượng tồn kho!', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END
GO

