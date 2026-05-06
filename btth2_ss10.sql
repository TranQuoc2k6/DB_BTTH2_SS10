create database btt2_ss10;
use btt2_ss10;

create table products (
	product_code int primary key auto_increment,
    product_name varchar(100) not null,
    product_line varchar(50) not null,
    buy_price decimal(10,2) check (buy_price >= 0) not null,
    MSRP decimal(10,2) check (MSRP >= 0),
    quantity_in_stock int check (quantity_in_stock >= 0) not null
);

insert into products (product_name, product_line, buy_price, MSRP, quantity_in_stock)
values
	('iPhone 15', 'Electronics', 18000000, 22000000, 5000),
	('Samsung S23', 'Electronics', 15000000, 19000000, 3000),
	('Dell XPS 13', 'Laptop', 25000000, 30000000, 2000),
	('MacBook Air M2', 'Laptop', 27000000, 32000000, 1500),
	('Logitech Mouse', 'Accessories', 200000, 350000, 1000),
	('Mechanical Keyboard', 'Accessories', 800000, 1200000, 4000);

-- Bước 1: Khởi tạo View thông tin sản phẩm 
-- Tạo một View có tên là view_product_info lấy dữ liệu từ bảng products. 
-- Các cột cần lấy bao gồm: productCode, productName, productLine, buyPrice, và MSRP.
create view view_product_info as
select product_code, product_name, product_line, buy_price, MSRP
from products;

-- Bước 2: Kiểm tra dữ liệu
-- Thực hiện truy vấn hiển thị toàn bộ dữ liệu từ View view_product_info để đảm bảo 5 cột trên đã xuất hiện đúng.
select * 
from view_product_info;

-- Bước 3: Chỉnh sửa cấu trúc
-- View (Lệnh ALTER) Sử dụng lệnh ALTER VIEW để chỉnh sửa View view_product_info.
-- Yêu cầu: Loại bỏ cột giá bán lẻ đề xuất (MSRP) khỏi View này.
alter view view_product_info as
select product_code, product_name, product_line, buy_price
from products;

-- Bước 4: Thiết lập điều kiện lọc và ràng buộc dữ liệu
-- Cập nhật View (sử dụng CREATE OR REPLACE) để chỉ hiển thị các sản phẩm có số lượng tồn kho lớn hơn 3000 (quantityInStock > 3000).
-- Lưu ý: Bạn cần đưa cột quantityInStock vào danh sách SELECT và bắt buộc thêm ràng buộc WITH CHECK OPTION ở cuối câu lệnh.
create or replace view view_product_info as
select *
from products
where quantity_in_stock > 3000
with check option;

alter view view_product_info as
select *
from products
where quantity_in_stock > 3000
with check option;

-- Bước 5: Kiểm tra tính toàn vẹn (Ném lỗi) 
-- Thực hiện lệnh UPDATE thông qua View để thay đổi quantityInStock của sản phẩm có mã 'S10_1678' xuống mức 1000.
-- Hãy quan sát thông báo lỗi và xác nhận rằng hệ thống đã chặn hành động này do vi phạm điều kiện > 3000.
update view_product_info
set quantity_in_stock = 1000
where product_code = 7;
	
-- Error Code: 1369. CHECK OPTION failed 'btt2_ss10.view_product_info'	0.000 sec
-- Hệ thống báo lỗi vì đã có dòng with check option (không cho cập nhật dữ liệu không khớp với điều kiện where)
