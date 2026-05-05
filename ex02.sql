create database cntt8_ex2;
use cntt8_ex2;

/*
 Thiếu ràng buộc not null ở Email vì Email có thể null
 Age có thể âm nên phải thêm ràng buộc check để Age luôn > 0
 Fullname tương tự với Email cần not null
*/

create table customers (
	customers_id int primary key,
    fullname varchar(100),
    email varchar(100),
    age int
);

alter table customers
modify fullname varchar(100) not null;

alter table customers
modify email varchar(100) not null;

alter table customers
add constraint chek_age check (age > 0);