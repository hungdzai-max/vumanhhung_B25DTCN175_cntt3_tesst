create database system_mangement_race;
use system_mangement_race;

-- 1.Tạo bảng
create table Teams(
	team_id varchar(5) primary key ,
    team_name varchar(100) not null unique,
    engine_supplier varchar(100) not null,
    base_country varchar(50) not null,
    budge_cap decimal(15,2) not null
);

create table Drivers (
	driver_id varchar(5) primary key not null,
    full_name varchar(100) not null,
    team_id varchar(5),
    foreign key (team_id) references Teams(team_id),
    nationality varchar(50) not null,
    permanent_number int not null unique
);

create table Races(
	race_id varchar(5) primary key,
    race_name varchar(100) not null unique,
    circuit_name varchar(100) not null,
    race_date date not null,
    total_laps int not null
);

create table Results (
	result_id int primary key not null,
    race_id varchar(5),
    foreign key (race_id) references Races(race_id),
    driver_id varchar(5) ,
    foreign key (driver_id) references Drivers(driver_id),
    grid_position int not null,
    finish_position int,
    points int not null
); 

-- 2. Chèn dữ liệu vào các bảng

insert into Teams value
('T01', 'Red Bull Racing', 'Honda RBPT', 'Austria', 135000000.00),
('T02', 'Mercedes-AMG PETRONAS', 'Mercedes', 'Germany', 135000000.00),
('T03', 'Scuderia Ferrari', 'Ferrari', 'Italy', 135000000.00),
('T04', 'McLaren Formula 1', 'Mercedes', 'UK', 135000000.00),
('T05', 'Aston Martin Aramco', 'Mercedes', 'UK', 135000000.00);

insert into Drivers value
('D01', 'Max Verstappen', 'T01', 'Netherlands', 1),
('D02', 'Sergio Perez', 'T01', 'Mexico', 11),
('D03', 'Lewis Hamilton', 'T02', 'UK', 44),
('D04', 'Charles Leclerc', 'T03', 'Monaco', 16),
('D05', 'Lando Norris', 'T04', 'UK', 4);

insert into Races values
('R01', 'Bahrain Grand Prix', 'Bahrain International Circuit', '2025-03-02', 57),
('R02', 'Saudi Arabian GP', 'Jeddah Corniche Circuit', '2025-03-09', 50),
('R03', 'Australian Grand Prix', 'Albert Park Circuit', '2025-03-23', 58),
('R04', 'Japanese Grand Prix', 'Suzuka International Circuit', '2025-04-06', 53);

insert into Results values
(1, 'R01', 'D01', 1, 1, 25),
(2, 'R01', 'D02', 4, 2, 18),
(3, 'R01', 'D03', 9, 7, 6),
(4, 'R02', 'D01', 1,  1, 25),
(5, 'R02', 'D04', 2, 3, 15),
(6, 'R03', 'D05', 3, 1, 25),
(7, 'R03', 'D01', 1, NULL, 0);

-- 4.Tay đua 'D01' thắng chặng R01 và có thêm vòng chạy nhanh nhất -> cập nhật points tăng thêm 1 (thành 26).
update Results
set points = + 1
where	driver_id = 'D01'
		and race_id= 'R01';

-- 5.Đội đua 'T02' thay đổi nhà cung cấp động cơ sang 'Ferrari'.
update Teams 
set engine_supplier = 'Ferrari'
where team_id = 'T02';

-- 6.Xóa các kết quả đua có finish_position là NULL (DNF - Did Not Finish).
delete from Results
where finish_position is null;

-- 7.Thêm ràng buộc cho cột points: điểm số phải nằm trong khoảng từ 0 đến 26.
alter table Results
add constraint chk_points 
check (points >=0 and points <=26);

-- 8 .Thiết lập giá trị mặc định cho cột engine_supplier trong bảng Teams là 'Unknown'.
alter table Teams
modify engine_supplier varchar(100) default 'Unknown';

-- 9.Thêm cột contract_expiry (DATE) vào bảng Drivers để quản lý thời hạn hợp đồng.
alter table Drivers
add contract_expiry date;
-- 10.Liệt kê các chặng đua diễn ra trong tháng 3 năm 2025.
select *
from Races
where race_date between '2025-03-01' and '2025-03-31';

-- 11.Lấy thông tin full_name, nationality của các tay đua thuộc đội đua 'T01'.
select full_name,nationality 