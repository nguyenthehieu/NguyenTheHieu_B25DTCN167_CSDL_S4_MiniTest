create database ShopManager;
use ShopManager;

create table categories (
	category_id int primary key,
    category_name varchar(100) not null
);

create table products(
	product_id int primary key,
    product_name varchar(100) not null,
    price decimal(14,0),
    stock int,
    category_id int,
    foreign key(category_id) references categories(category_id)
);

insert into categories 
values
(1, 'Điện tử'),
(2, 'Thời trang');

insert into products 
value
(1, 'iPhone 15', 25000000, 10, 1),
(2, 'Samsung S23', 20000000, 5, 1),
(3, 'Áo sơ mi nam', 500000, 50, 2),
(4, 'Giày thể thao', 1200000, 20, 2);

update products set price = 26000000 where product_id = 1;
update products set stock = stock + 10 where categories_id = 1;

delete from products where product_id = 4;
delete from products where price < 1000000;

select * from products;
select * from products where stock > 15;