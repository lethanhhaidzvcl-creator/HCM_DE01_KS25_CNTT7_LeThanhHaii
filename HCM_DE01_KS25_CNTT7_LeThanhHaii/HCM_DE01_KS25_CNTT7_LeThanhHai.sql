create database ClinicManagement;
use ClinicManagement;

create table Medicine(
	id int auto_increment primary key,
    medicine_name varchar(255) not null,
    medicine_unit varchar(255) not null,
    medicine_price int not null,
    Inventoryquantity int not null
);

create table Patient(
	id_patient varchar(255) primary key,
    name_patient varchar(255) not null,
    age_patient int not null,
    phonenumber_patient varchar(10) not null,
    address varchar(255) not null
);

create table Medical_Record(
	receipt_code varchar(255) primary key,
    examination_date varchar(255),
    diagnosis varchar(255)
);

create table Prescription_Detail(
	receipt_code varchar(255),
	quantity varchar(255),
    dosage varchar(255)
);

alter table Patient
add Ma_BHYT text;

ALTER TABLE Medicine
CHANGE medicine_unit Don_vi  VARCHAR(255) NOT NULL;

drop table Prescription_Detail;
drop table Medical_Record;

insert into Medicine(id, medicine_name, Don_vi, medicine_price, Inventoryquantity) values
(1, 'Vitamin D', 'Viên', 50000, 20),
(2, 'Vitamin C', 'Viên', 60000, 30),
(3, 'Varenicline', 'Hộp', 200000, 5),
(4, 'Methadone', 'Hộp', 300000, 16),
(5, 'Estrogen', 'Chai',150000, 29);

insert into Patient(id_patient, name_patient, age_patient, phonenumber_patient, address) values
('PK001', 'Lê Thanh Hải', 19, 0984847093, 'Đồng Nai' ),
('PK002', 'Nguyễn Quốc Thắng', 18, 0987654321, 'KonTum'),
('PK003', 'Nguyễn Văn A', 20, 0912345678, 'Hà Tĩnh'),
('PK004', 'Trần Thị B', 35, 0998877666, 'Tp.Hồ Chí Minh'),
('PK005', 'Hồ Văn C', 60, 0912364783, 'Hà Nội');

insert into Medical_Record(receipt_code, examination_date, diagnosis) values
('PK001', 2026-05-04, 'Đau đầu'),
('PK002', 2025-02-21, 'Sốt xuất huyết'),
('PK003', 2020-08-14, 'Đau dạ dày'),
('PK004', 2021-06-01, 'Bỏng ngoài da'),
('PK005', 2022-01-2, 'Covid-19');

insert into Prescription_Detail(receipt_code, quantity, dosage) values
('PK001','Vitamin D', '2 lần/ngày'),
('PK001','Estrogen',  '1 lần/ngày'),
('PK001','Vitamin C', '3 lần/ngày'),
('PK002','Varenicline', '1 lần/ngày'),
('PK003','Mathadon', '1 lần/ngày');

SET SQL_SAFE_UPDATES = 0;
UPDATE Medicine
SET medicine_price = medicine_price * 1.05
WHERE Don_vi = 'Hộp';
SET SQL_SAFE_UPDATES = 1;

delete from Patient
where phonenumber_patient is null;

select*
from Medicine
where medicine_price >= 50000 and medicine_price <= 200000;

select*
from Medical_Record
where examination_date = '2026-05-04';

select*
from Prescription_Detail
where receipt_code ='PK001';