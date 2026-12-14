-- XÁC ĐỊNH THỰC THỂ
Thực thể 
orders       Đơn hàng
products     Sản phẩm
order_items  Bảng trung gian
-- Bảng orders
order_id
1
2
-- Bảng products
product_id      product_name
1                   Áo
2                   Quần
3                   Giày
-- Bảng order_items
order_id   product_id   quantity
1             1            2
1             2            1
2             1            3
2             3            1

-- THIẾT KẾ CẤU TRÚC CÁC BẢNG
-- 1. BẢNG ORDERS
order_id int mã đơn hàng
order_date  date ngày đặt hàng 
order_id là primary key
-- 2. BẢNG PRODUCTS
product_id  int  mã sản phẩm
product_name  varchar(255) Tên sản phẩm
price  decimal (10,2)  Giá sản phẩm
product_id là Primary key
-- 3. BẢNG ORDER_ITEMS
order_id   int  Mã đơn hàng
product_id  int Mã sản phẩm
quantity   int  Số lượng
order_id : Foreign key
product_id : Foreign key
primary key kép gồm : order_id, product_id

-- TẠO BẢNG DATABASE
CREATE DATABASE shop_management;
USE shop_management;
SHOW DATABASES;

-- TẠO BẢNG ORDERS
CREATE TABLE orders (
order_id  int auto_increment,
order_date  date  not null,
primary key (order_id)
);
describe orders;

-- TẠO BẢNG PRODUCTS
CREATE TABLE products (
product_id  int auto_increment,
product_name  varchar(255) not null,
price decimal(10,2)  not null,
primary key (product_id)
);
describe products;

-- TẠO BẢNG TRUNG GIAN ORDER_ITEMS
CREATE TABLE order_items (
order_id  int,
product_id  int,
quantity int  not null,
primary key (order_id, product_id),
foreign key (order_id) references orders(order_id),
foreign key (product_id) references products(product_id)
);
describe order_items;
show create table order_items;

-- THEM DU LIEU
insert into orders (order_date)
values
('2026-12-01'),
('2026-12-02');

insert into products (product_name, price)
values
('Ao thun', 150000),
('quan jean', 300000),
('giay the thao', 500000);

insert into order_items
(order_id, product_id, quantity)
values
(1,1,2),
(1,2,1),
(2,3,1),
(2,1,3);

select*from orders;
select*from products;
select*from order_items;














