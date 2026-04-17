create database ShopManager;
use ShopManager;

create table Categories(
	category_id int auto_increment primary key,
    category_name varchar(30)
);

create table Products(
	product_id int auto_increment primary key,
    product_name varchar(30),
    price decimal(10,2),
    stock int,
    category_id int,
    foreign key (category_id) references Categories(category_id)
);
drop table Products;
insert into Categories(category_name)
values ('Dien tu'),
		('Thoi trang');
        
insert into Products (product_name, price, stock, category_id)
values ('iPhone 15', 25000000, 10, 1),
		('SamSung S23', 20000000, 5, 1),
        ('Ao So mi nam', 50000, 50, 2),
        ('Giay the thao', 1200000, 20, 2);

update Products set price = 26000000 where product_id = 1;
update Products set stock = stock + 10 where 	category_id = 1;

delete from Products where product_id = 4;
delete from Products where price < 1000000;

select * from Products;
select * from Products where stock > 15;
select * from Products where price > 1000000 and price < 25000000;
select * from Products where product_name <> 'iPhone 15' and stock>0;
select * from Products where category_id = 1 and price > 500000;