create database fuel_manager;
use fuel_manager;


-- Tao bang
create table fuel_types(
	fuel_type_id varchar(5) primary key not null,
    fuel_name varchar(100) not null,
    supplier varchar(100) not null,
    current_stock decimal(10, 2) not null,
    price_per_litter decimal(10, 2) not null,
    status varchar(20) not null check(status = 'available' or status = 'out of stock' or status = 'maintenance')
    );

create table pumps(
	pump_id varchar(5) primary key not null,
    pump_location varchar(100) not null,
    fuel_type_id varchar(5) not null,
    foreign key(fuel_type_id) references fuel_types(fuel_type_id),
    last_maintenance date,
    pump_type varchar(50) not null check (pump_type = 'digital' or pump_type = 'analog' or pump_type = 'high_speed')
    );

create table transactions(
	transaction_id int primary key not null,
    pump_id varchar(5) not null,
    foreign key(pump_id) references pumps(pump_id),
    customer_name varchar(100),
    transaction_date datetime not null,
    liters_sold decimal(10, 2) not null,
    total_amount decimal(12, 2)
	);
    
create table staff(
	staff_id varchar(5) primary key not null,
    full_name varchar(100) not null,
    shift_type varchar(50) not null check(shift_type = 'morning' or shift_type = 'afternoon' or shift_type = 'night'),
    phone varchar(15) not null,
    base_salary decimal(10, 2) not null
    );


-- Chen
insert into fuel_types(fuel_type_id, fuel_name, supplier, current_stock, price_per_litter, status)
values
	('F01', 'Xăng A95', 'Petrolimex', 5000.00, 24000.00, 'Available'), 
	('F02', 'Xăng E5', 'PV Oil', 3000.00, 22500.00, 'Available'), 
	('F03', 'Dầu Diesel', 'Petrolimex', 2000.00, 21000.00, 'Available'), 
	('F04', 'Xăng A97', 'SGS', 500.00, 28000.00, 'Out of stock'), 
	('F05', 'Dầu Hỏa', 'PV Oil', 1000.00, 19000.00, 'Maintenance');
    
insert into pumps(pump_id, pump_location, fuel_type_id, last_maintenance, pump_type)
values 
	('P01', 'Khu A1', 'F01', '2025-01-10', 'Digital'), 
	('P02', 'Khu A2', 'F02', '2025-01-12', 'Digital'), 
	('P03', 'Khu B1', 'F03', '2025-02-15', 'High_Speed'), 
	('P04', 'Khu B2', 'F01', '2025-03-01', 'Analog'), 
	('P05', 'Khu C1', 'F02', '2025-03-10', 'Digital');

insert into transactions(transaction_id, pump_id, customer_name, transaction_date, liters_sold, total_amount)
values
	(1, 'P01', 'Nguyễn Văn An', '2025-11-10 08:30:00', 10.50, 252000.00),
	(2, 'P03', 'Trần Thị Bình', '2025-11-12 14:00:00', 50.00, 1050000.00), 
	(3, 'P05', 'Lê Minh Tâm', '2025-11-15 19:30:00', 5.00, 112500.00), 
	(4, 'P01', 'Nguyễn Thu Hà', '2025-12-01 07:45:00', 20.00, 480000.00),
	(5, 'P02', 'Phạm Bảo Nam', '2025-12-05 10:20:00', 15.00, 337500.00), 
	(6, 'P03', 'Nguyễn Văn An', '2025-12-10 16:15:00', 40.00, 840000.00);
    
insert into staff(staff_id, full_name, shift_type, phone, base_salary)
values
	('S01', 'Nguyễn Hùng Dũng', 'Morning', '0912345678', 8000000.00), 
	('S02', 'Trần Hoài Nam', 'Afternoon', '0987654321', 8500000.00), 
	('S03', 'Lê Thu Thủy', 'Night', '0978123456', 9500000.00), 
	('S04', 'Phạm Minh Tú', 'Morning', '0909876543', 8000000.00), 
	('S05', 'Hoàng Bảo Long', 'Afternoon', '0911222333', 8500000.00);

-- Cap nhat/Xoa
update staff
set    shift_type = 'night'
where  staff_id = 'S02';
	
update fuel_types
set    rice_per_litter = price_per_litter * 0.98
where  supplier = 'Petrolimex';

delete from transactions
where  liters_sold < 10;

update fuel_types
set    status = 'out of stock'
where  current_stock < 1000;

update transactions
set    customer_name = 'Khách vãng lai'
where  customer_name is null and (transaction_date > '2025-11-01' and transaction_date < '2025-11-30');

-- Truy van co ban

-- 1
select fuel_name, price_per_litter
from   fuel_types
where  price_per_litter >= 20000 and price_per_litter <= 25000;

-- 2
select full_name, phone
from   staff
where  full_name like 'Nguyen%';

-- 3
select fuel_name, supplier
from   fuel_types
order by current_stock desc;

-- 4
select *
from   staff
order by base_salary desc
limit  3;

-- 5 
select * 
from   transactions
where  transaction_date > '2025-11-01' and transaction_date < '2025-11-30';

-- 6
select fuel_name
from   fuel_types
where  fuel_name like 'xăng%' or fuel_name like '%Diesel';

-- 7
select * 
from   transactions
where  liters_sold >= 15 and liters_sold <= 45;

-- 8 
select *
from   staff
order by full_name asc;

-- Truy van nag cao

-- 1
select t.transaction_id,
	   t.customer_name, 
	   f.fuel_name, 
       t.total_amount 
from   fuel_types f 
join   Pumps p on f.fuel_type_id = p.fuel_type_id
join   Transactions t on p.pump_id = t.pump_id
where  p.pump_type = 'digital';

-- 2
select supplier, count(*) as number_of_fuel_type
from   fuel_types
group by supplier;

-- 7 
select fuel_name, price_per_litter
from   fuel_types
order by price_per_litter desc
limit 1;

-- 8
select p.*
from   fuel_types f 
join   Pumps p on f.fuel_type_id = p.fuel_type_id
join   Transactions t on p.pump_id = t.pump_id
where  pump_location like '%A%' and t.liters_sold > 0