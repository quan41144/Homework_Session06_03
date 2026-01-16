-- Create database Homework_session06_03
create database Homework_session06_03;
-- Create table Customer
create table customer(
	id serial primary key,
	name varchar(100),
	email varchar(100),
	phone varchar(20),
	points int
);
select * from customer;
-- Thêm 7 khách hàng (trong đó có 1 người không có email)
insert into customer (name, email, phone, points) values
('Nguyễn Văn An', 'an.nguyen@gmail.com', '0901112222', 150),
('Trần Thị Bích', 'bich.tran@yahoo.com', '0903334444', 320),
('Lê Hoàng Cường', null, '0912555666', 50),
('Phạm Minh Dũng', 'dung.pham@company.vn', '0988777666', 1200),
('Vũ Thu Hà', 'thuha.vu@outlook.com', '0977123123', 0),
('Đặng Tuấn Kiệt', 'kiet.dang@test.com', '0933999888', 450),
('Hồ Ngọc Lan', 'lan.ho@abc.net', '0944555000', 90);

-- Truy vấn danh sách tên khách hàng duy nhất (DISTINCT)
select distinct name from customer;

-- Tìm các khách hàng chưa có email (IS NULL)
select * from customer where email is null;

-- Hiển thị 3 khách hàng có điểm thưởng cao nhất, bỏ qua khách hàng cao điểm nhất
select * from customer order by points desc limit 3 offset 1;

-- Sắp xếp danh sách khách hàng theo tên giảm dần
select * from customer order by name desc;