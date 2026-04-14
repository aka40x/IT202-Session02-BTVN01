-- Phân tích logic:
-- Sai lệch tiền:
-- DECIMAL(18,2) chỉ giữ 2 số lẻ -> các phép tính trung gian bị làm tròn -> lệch vài đồng mỗi đơn -> cộng dồn thành lớn.
-- Lãng phí bộ nhớ:
-- VARCHAR(255) quá dài so với tên sản phẩm thực tế -> tốn dung lượng + index nặng -> server nhanh đầy.

create database Bai01;
use bai01;
create table Products (
    ID int primary key,
    ProductName varchar(100) not null,
    Price decimal(18,4) not null,
    Description text
);