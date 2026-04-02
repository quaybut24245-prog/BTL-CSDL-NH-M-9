USE DongHoCuaHang

/*YÊU CẦU: Đổi kiểu dữ liệu MaNVquanly từ INT trong bảng NHANVIEN thành CHAR(4)*/
ALTER TABLE NhanVien
ALTER COLUMN MaNVquanly CHAR(4);

/*YÊU CẦU: Thêm cột ThanhTien cho bảng HOADON*/
ALTER TABLE HoaDon
ADD ThanhTien REAL;

/*YÊU CẦU: Cập nhật địa chỉ nhân viên có mã nhân viên là 0011:*/
UPDATE NHANVIEN
SET DiaChiNV = N'Tiền Giang'
WHERE MaNV = '0011';
/*YÊU CẦU: Cập nhật email của nhà sản xuất*/
UPDATE NSXDongHo
SET EmailNhaSX = 'seikovietnam@gmail.com'
WHERE MaNhaSX = 'NS01';

/*YÊU CẦU: Xóa dữ liệu Khách Hàng KH01*/
BEGIN TRANSACTION;

-- 1. Xóa bảng con sâu nhất
DELETE FROM ChiTietPhieuTra
WHERE MaPhieuTra IN (
    SELECT MaPhieuTra 
    FROM PhieuTra
    WHERE MaHoaDon IN (
        SELECT MaHoaDon 
        FROM HoaDon
        WHERE MaPDH IN (
            SELECT MaPDH FROM PhieuDatHang WHERE MaKH = 'KH01'
        )
    )
);

DELETE FROM ChiTietPhieuDatHang
WHERE MaPDH IN (
    SELECT MaPDH FROM PhieuDatHang WHERE MaKH = 'KH01'
);

-- ❗ BỔ SUNG QUAN TRỌNG (bị thiếu trước đó)
DELETE FROM DongHo1
WHERE MaHoaDon IN (
    SELECT MaHoaDon 
    FROM HoaDon
    WHERE MaPDH IN (
        SELECT MaPDH FROM PhieuDatHang WHERE MaKH = 'KH01'
    )
);

-- 2. Bảng trung gian
DELETE FROM PhieuTra
WHERE MaHoaDon IN (
    SELECT MaHoaDon 
    FROM HoaDon
    WHERE MaPDH IN (
        SELECT MaPDH FROM PhieuDatHang WHERE MaKH = 'KH01'
    )
);

DELETE FROM HoaDon
WHERE MaPDH IN (
    SELECT MaPDH FROM PhieuDatHang WHERE MaKH = 'KH01'
);

DELETE FROM PhieuDatHang
WHERE MaKH = 'KH01';

-- 3. Bảng cha
DELETE FROM KhachHang
WHERE MaKH = 'KH01';

COMMIT;

/*YÊU CẦU: Xóa dữ liệu Dòng Đồng Hồ D001*/


DELETE FROM ChiTietPhieuTra 
WHERE MaDong = 'D001';
DELETE FROM ChiTietPhieuDatHang 
WHERE MaDong = 'D001';
DELETE FROM ChiTietPhieuNhap 
WHERE MaDong = 'D001';
DELETE FROM DongHo1 
WHERE MaDong = 'D001';
DELETE FROM DongDongHo 
WHERE MaDong = 'D001';
/*Câu 1: Cho biết danh sách nhân viên bao gồm những thông tin sau: Họ tên nhân viên, mã nhân viên, email, mã nhân viên quản lý của nhân viên đó.*/
SELECT HoTenNV,MaNV,EmailNV,MaNVquanly
From NHanVien 
/*Câu 2: Cho biết danh sách nhân viên được quản lý bởi Hoàng Văn E (Mã nhân viên: 101). Thông tin hiển thị bao gồm: Họ tên nhân viên, mã nhân viên, email, mã nhân viên quản lý.*/
SELECT HoTenNV,MaNV,EmailNV,MaNVquanly
From NHanVien 
Where MaNVquanly='101' and HoTenNV=N'Hoàng Văn E'
/*Câu 3: Cho biết danh sách khách hàng có họ Lê. Thông tin hiển thị bao gồm: Họ tên khách hàng, mã khách hàng, giới tính.*/
SELECT HoTenKH,MaKH,GioiTinhKH
From KhachHang
Where HoTenKH like N'Lê%'
/*Câu 1: Cho biết tên dòng đồng hồ, số lượng, giá bán, mức giảm giá có mã phiếu đặt hàng là 'PD02'*/
Select s.TenDong,c.SoLuongSP, s.GiaDong,c.Giamgia_phantram
From DongDongHo S inner join ChiTietPhieuDatHang c on c.MaDong=s.MaDong 
Where c.MaPDH='PD02'

/*Câu 2: Trả về tất cả các thông tin từ bảng KHACHHANG và PHIEUDATHANG, thông tin gồm họ tên khách hàng, số phiếu đặt hàng, ngày đặt hàng, trạng thái đơn hàng và ngày khách hàng có thể đến lấy tại cửa hàng. */
select k.HoTenKH, p.MaPDH, p.NgayDatHang,p.TrangThaiDatHang, p.NgayCoTheLay
from KHACHHANG k
full join PHIEUDATHANG p on k.MaKH = p.MaKH

/*Câu 3: Hiển thị họ tên nhân viên, mã đơn đặt hàng, ngày đặt hàng, trạng thái đơn hàng và ngày khách hàng có thể đến lấy tại cửa hàng có trong bảng PHIEUDATHANG */
select n.HoTenNV, d.MaPDH, d.NgayDatHang, d.TrangThaiDatHang, d.NgayCoTheLay
from NHANVIEN n
right join PHIEUDATHANG d
on d.MaNV = n.MaNV

/*Câu 4. Phiếu đặt hàng mã PD02 do ai đặt và do nhân viên nào lập, thời gian khách hàng có thể đến lấy tại cửa hàng là khi nào?*/
select MaPDH, HoTenKH, HoTenNV, NgayCoTheLay
from PHIEUDATHANG p, NHANVIEN n, KHACHHANG k
where p.MaNV = n.MaNV and p.MaKH = k.MaKH and MaPDH = 'PD02'

/*Câu 1: Cho biết danh sách tất cả các khách hàng trong tên có chữ 'Thị'. Thông tin hiển thị bao gồm: Họ tên khách hàng, mã khách hàng, giới tính.*/
select HoTenKH, MaKH, GioiTinhKH
from KHACHHANG
where HoTenKH like N'%Thị%' or HoTenKH like N'%Thị%'

/*Câu 2: Hiển thị các dòng đồng hồ có giá từ 5000000 đến 8000000, thông tin hiển thị gồm mã dòng đồng hồ, tên dòng đồng hồ, giá và tên nhà sản xuất dòng đồng hồ đó*/
select dh.MaDong, dh.TenDong, dh.GiaDong, nsx.TenNhaSX
from DONGDONGHO dh, NSXDongHo nsx
where dh.MaNhaSX = nsx.MaNhaSX and dh.GiaDong between 5000000 and 8000000

/*Câu 3: Hiển thị 2 sản phẩm đầu tiên trong bảng DONGDONGHO, thông tin gồm mã dòng, tên dòng đồng hồ, giá và tên nhà sản xuất dòng đồng hồ đó.*/
select top(2) dh.MaDong, dh.TenDong, dh.GiaDong, nsx.TenNhaSX
from DONGDONGHO dh, NSXDongHo nsx
where dh.MaNhaSX = nsx.MaNhaSX

/*Câu 1: Trong phiếu đặt hàng mã PD04 đặt mua những dòng đồng hồ nào và số tiền mà khách hàng phải trả cho mỗi dòng là bao nhiêu?*/
select ct.MaDong, TenDong, GiaDong, SoLuongSP, Giamgia_phantram, 
(ct.SoLuongSP*GiaDong*(1-Giamgia_phantram/100)) as N'Tổng tiền theo từng dòng đồng hồ'
from PHIEUDATHANG p, DONGDONGHO dh, ChiTietPhieuDatHang ct
where p.MaPDH = ct.MaPDH and ct.MaDong = dh.MaDong and p.MaPDH = 'PD04'

/*Câu 2: Hiển thị mức lương thấp nhất của nhân viên.*/
SELECT MIN(MucLuong) AS N'Lương nhân viên thấp nhất'
from NHANVIEN

/*Câu 3: Hiển thị giá bán trung bình của các dòng đồng hồ.*/
SELECT AVG(GiaDong) AS N'Giá bán trung bình'
from DONGDONGHO

/*Câu 1: Tổng số tiền mà khách hàng phải trả cho mỗi phiếu đặt hàng là bao nhiêu?*/
select p.MaPDH, sum(ct.SoLuongSP*GiaDong*(1-Giamgia_phantram/100)) as N'Tổng tiền theo từng phiếu đặt hàng'
from PHIEUDATHANG p, DONGDONGHO dh, ChiTietPhieuDatHang ct
WHERE p.MaPDH = ct.MaPDH and ct.MaDong = dh.MaDong
GROUP BY p.MaPDH

/*Câu 2: Hãy cho biết mỗi một khách hàng đã phải bỏ ra bao nhiêu tiền để đặt mua đồng hồ của cửa hàng?*/
select k.HoTenKH,sum(ct.SoLuongSP*Giadong*(1-Giamgia_phantram/100)) as N'Tổng'
from PHIEUDATHANG p, ChiTietPhieuDatHang ct, KHACHHANG k, DONGDONGHO dh
where p.MaKH = K.MaKH and P.MaPDH = ct.MaPDH and ct.MaDong = dh.MaDong
group by k.HoTenKH

/*Câu 3: Cập nhật tổng giá trị của từng hóa đơn vào bảng chi tiết hóa đơn khi khách hàng đã tới lấy hàng.*/

UPDATE HOADON 
SET ThanhTien = R.total
FROM HOADON 
JOIN (
    SELECT p.MaPDH, ct.MaDong, SoLuongSP, GiaDong, Giamgia_phantram,
           SUM(ct.SoLuongSP * GiaDong * (1 - Giamgia_phantram / 100.0)) AS total
    FROM PHIEUDATHANG p, DONGDONGHO dh, ChiTietPhieuDatHang ct, HOADON hd
    WHERE p.MaPDH = ct.MaPDH 
      AND ct.MaDong = dh.MaDong 
      AND hd.MaPDH = p.MaPDH 
      AND TrangThaiDatHang = N'Đã giao'
    GROUP BY p.MaPDH, ct.MaDong, SoLuongSP, GiaDong, Giamgia_phantram
) AS R
ON HOADON.MaPDH = R.MaPDH;
/*Câu 1: Cho biết mã phiếu đặt hàng nào chỉ đặt duy nhất một dòng đồng hồ.*/
select ct.MaPDH, count(ct.MaDong) as 'Số dòng' 
from ChiTietPhieuDatHang ct
group by ct.MaPDH
having count(*) = 1

/*Câu 2: Trong năm 2025, những dòng đồng hồ nào chỉ được đặt mua đúng một lần*/
select TenDong, count(ct.MaDong) as 'Lần đặt'
from DONGDONGHO dh, PHIEUDATHANG P, ChiTietPhieuDatHang ct
where dh.MaDong = ct.MaDong and ct.MaPDH = p.MaPDH and year(NgayDatHang) = 2025
group by TenDong
having count(ct.MaDong) = 1

/*Câu 1: Trong cửa hàng có những nhân viên nào có cùng ngày sinh?*/
select HoTenNV, NgaySinhNV
from NHANVIEN nv
where exists  (select NgaySinhNV from NHANVIEN 
					where nv.NgaySinhNV = NgaySinhNV and nv.MaNV <> MaNV)

/*Câu 2: Những dòng đồng hồ nào chưa từng được khách hàng đặt mua? */
select MaDong, TenDong
from DONGDONGHO dh
where not exists (select MaDong from ChiTietPhieuDatHang where dh.MaDong = MaDong) 

/*Câu 3: Những nhân viên nào của cửa hàng có mức lương cao nhất?*/
select HotenNV, MucLuong
from NHANVIEN
where MucLuong >= all (select max(MucLuong) from NHANVIEN) 

