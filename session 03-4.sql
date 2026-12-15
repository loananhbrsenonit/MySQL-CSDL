-- thông tin cần quản lý
tên đăng nhập: username
mật khẩu: password
email: email
trạng thái tài khoản:  status
-- có 1 thực thể duy nhất là : users- quản lý tài khoản người dùng
-- các dạng thuộc tính
id       int          mã người dùng
username varchar(50)  tên đăng nhập
password varchar(255) mật khẩu
email    varchar(100) email
status   varchar(20)  trạng thái

create database user_management;
use user_management;

-- Tạo bảng users
create table users (
id int auto_increment primary key,
username varchar(50) unique,
password varchar(255) not null,
email    varchar(100) unique,
status   varchar(20) default 'active'
constraint chk_users_status
check (status in ('active', 'inactive'))
);

show tables;
show create table users;

-- them du lieu


select database();
show tables;
show tables like 'users';

insert into user_management.users
 (username, password, email, status)
values ('test999', 'abc123', 'test@gmail.com', 'active');



alter table users
add constraint chk_users_status
check (status in ('active', 'inactive'));
select*from user_management.users;
select*from user_management.users;

insert into user_management.users
 (username, password, email, status)
values ('nam01', 'klm123', 'nam@gmail.com', 'active');

describe user_management.users;

nsert into user_management.users
 (username, password, email, status)
values ('test02', 'abc123', 'test02@gmail.com', 'active');


update user_management.users
set status = 'inactive',
where username = 'test02';


select*from user_management.users;

select id, username, status
from user_management.users;

update user_management.users
set status = 'inactive'
where id = 1;

select*from user_management.users;
-- xoa
delete from user_management.users
where id = 1;

select*from user_management.users;















