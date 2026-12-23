create database pharmacy_inventory;
use pharmacy_inventory;
create table medicines(
medicine_id varchar(20) primary key,
medicine_name varchar(30) not null,
category varchar(30),
batch_no varchar(20),
expiry_date date,
stock_on_hand int,
reorder_level int,
cost_price decimal(10,2),
unit_price decimal(10,2),
quantity_sold int);
insert into medicines values
('M001','Paraacetaamol','OTC','B3027','2025-11-30',179,32,174.98,156.41,8),
('M002','Ibuprofen','OTC','B3695','2026-01-15',29,28,76,180.52,3),
('M003','amoxicillin','Medicure','B6258','2027-06-15',197,48,108.66,209.33,3),
('M004','cetirizine','OTC','B6618','2027-07-22',71,34,77.34,85.34,3),
('M005','Azithromycin','Prescription','B7736','2027-09-10',100,32,163.3,122.38,5),
('M006','metformin','Prescription','B1391','2028-04-01',42,20,100,122.38,5),
('M007','Omepraazole','OTC','B6892','2028-08-28',13,44,81.19,157.61,6),
('M008','atorvastatin','Prescription','B4561','2029-01-12',143,26,135.16,232.34,7),
('M009','Losaartaan','Prescription','B7184','2029-05-17',177,28,54.7,139.94,4),
('M010','Vitaamin C','Prescription','B4099','2030-12-31',113,43,176.34,197.71,5);
select*from medicines;
select*from meidcines
WHERE stock_on_hand<reorder_level;
use pharmacy_inventory;
select*from medicines
WHERE stock_on_hand<reorder_level;
use pharmacy_inventory;
select*from medicines
where expiry_date<curdate();
use pharmacy_inventory;
select medicine_id, medicine_name,expiry_date
from medicines
where expiry_date between curdate() and date_add(curdate(),interval 180 day);
use pharmacy_inventory;
select category,count(*)as total_medicines
from medicines
group by category;
use pharmacy_inventory;
select 
medicine_name,
quantity_sold,
unit_price,
(quantity_sold*unit_price) AS total_revenue
from medicines;
use pharmacy_inventory;
select
sum(quantity_sold*unit_price) AS total_revenue
from medicines;
use pharmacy_inventory;
select medicine_name,
(unit_price-cost_price)*quantity_sold AS total_profit
from medicines;

use pharmacy_inventory;
select category,
sum(quantity_sold*unit_price) AS total_revenue
from medicines
group by category
order by total_revenue DESC;
use pharmacy_inventory;
select
medicine_name,
quantity_sold
from medicines
order by quantity_sold DESC
limit 1;
use pharmacy_inventory;
select 
medicine_name,
stock_on_hand
from medicines
order by stock_on_hand asc
limit 1;
use pharmacy_inventory;
select
count(*) as total_medicines,
sum(stock_on_hand) as total_stock,
sum(quantity_sold) as total_quantity_sold,
sum(quantity_sold*unit_price) as total_revenue,
sum((unit_price-cost_price)*quantity_sold) as total_profit,
sum(case 
when stock_on_hand < reorder_level then 1
else 0
end)as low_stock_count,
sum(case
when expiry_date < curdate() then 1
else 0
end) as expired_medicine_cost
from medicines;
USE pharmacy_inventory;

CREATE OR REPLACE VIEW pharmacy_summary AS
SELECT
    COUNT(*) AS total_medicines,
    SUM(stock_on_hand) AS total_stock,
    SUM(quantity_sold) AS total_quantity_sold,
    SUM(quantity_sold * unit_price) AS total_revenue,
    SUM((unit_price - cost_price) * quantity_sold) AS total_profit
FROM medicines;
SELECT * FROM pharmacy_summary;