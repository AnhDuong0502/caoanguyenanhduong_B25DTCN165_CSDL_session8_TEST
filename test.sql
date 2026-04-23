create database sale_management;
use sale_management;

create table category(
category_id int PRIMARY KEY auto_increment NOT NULL,
category_name varchar(50) not null,
description varchar(255)
);
create table book(
book_id int PRIMARY KEY auto_increment NOT NULL,
title VARCHAR(150) NOT NULL,
status int DEFAULT 1,
publish_date DATE,
price decimal(10,2),
category_id int ,

foreign key (category_id) references category(category_id)
);
create table bookorder(
order_id int PRIMARY KEY auto_increment NOT NULL,
customer_name VARCHAR(100) NOT NULL,
book_id int,
foreign key (book_id) references book(book_id) on delete cascade,
order_date date DEFAULT (CURRENT_DATE),
delivery_date date

);
alter table book
add column author_name VARCHAR(100) NOT NULL;
alter table bookorder
modify column customer_name VARCHAR(200);
alter table bookorder
add constraint chk_delivery_date
check (delivery_date >= order_date);
insert into category (category_id,category_name,description)
values 
(1,'IT & Tech','Sách lập trình'),
(2,'Business','Sách kinh doanh'),
(3,'Novel','Tiểu thuyết');
insert into book (book_id, title, status, publish_date, price, category_id, author_name)
values 
(1, 'Clean Code', 1, '2020-05-10', 500000, 1, 'Robert C. Martin'),
(2, 'Đắc Nhân Tâm', 0, '2018-08-20', 150000, 2, 'Dale Carnegie'),
(3, 'JavaScript Nâng cao', 1, '2023-01-15', 350000, 1, 'Kyle Simpson'),
(4, 'Nhà Giả Kim', 0, '2015-11-25', 120000, 3, 'Paulo Coelho');
insert into bookorder (order_id, customer_name, book_id, order_date, delivery_date)
values
(101, 'Nguyen Hai Nam', 1, '2025-01-10', '2025-01-15'),
(102, 'Tran Bao Ngoc', 3, '2025-02-05', '2025-02-10'),
(103, 'Le Hoang Yen', 4, '2025-03-12', null);
update book
set price = price +50000
where category_id=1;
update bookorder
set delivery_date = '2025-12-31'
where delivery_date is null;
delete from bookorder
where  order_date >'2025-02-01';
select title,  author_name , case 
when status = 1 then 'Còn hàng'
when status = 0 then 'Hết hàng'
end as 'Status'
from book;
select b.title,b.price,c.category_name from category c
join book b 
on c.category_id=b.category_id;
select * from book 
order by price desc 
limit 2;
select category_id  ,count(*) from book 
group by category_id
having count(*) >=2;
select *
from book
where price > (select avg(price) from book);
select *
from book
where book_id in (select book_id from order_detail);
select *
from book b
where price = (
    select max(price)
    from book
    where category_id = b.category_id
);