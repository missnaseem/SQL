DROP TABLE IF EXISTS hospital_info;

CREATE TABLE hospital_info (
    provider_number VARCHAR(50),
    hospital_name TEXT,
    address_1 TEXT,
    address_2 TEXT,
    address_3 TEXT,
    city TEXT,
    residing_state VARCHAR(50),
    zip_code VARCHAR(10),
    county TEXT,
    phone_number TEXT,
    hospital_type TEXT,
    hospital_ownership TEXT,
    emergency_services VARCHAR(20)
);

select * from hospital_info

--1)Sirf CA state ke hospitals dikhao jinke emergency_services = 'Yes' ho.
select  hospital_name , city , residing_state from hospital_info 
where residing_state = 'CA' and emergency_services = 'Yes'

--Q2.Hospitals dikhao jinka hospital_type = 'Acute Care Hospitals' ho aur state ≠ 'TX' ho.
select hospital_name , hospital_type , residing_state  from hospital_info
where  hospital_type = 'Acute Care Hospitals' and residing_state != 'TX';

--Q3.Sirf woh hospitals dikhao jinke city ka naam 'San' se start hota ho.
 select hospital_name , hospital_type , city from hospital_info
 where city like 'SAN%' ;

 --Q4.Total kitne distinct states is dataset me hain?
select * from hospital_info 
distinct residing_state;

--05.Har state me hospitals ka count (descending)
SELECT residing_state, COUNT(*) AS hospital_count
FROM hospital_info
GROUP BY residing_state
ORDER BY hospital_count DESC;

--Q6.Sirf un states ko dikhao jahan hospitals 100 se zyada hain.
select residing_state , count(*) as hospital_name
from hospital_info
group by residing_state 
having count(*) > 100

--7.Sirf CA state ke hospitals dikhao.
select hospital_name , hospital_type , city , residing_state from hospital_info
where residing_state = 'CA';

--8.Sirf woh hospitals dikhao jinke emergency_services = 'Yes'
select hospital_name , hospital_type , emergency_services from hospital_info
where emergency_services = 'Yes'

--9.Hospitals dikhao jinke hospital_name me 'Medical' word ho.
select hospital_name , hospital_type , emergency_services from hospital_info
where hospital_name ilike '%medical%'

--10.Sirf woh hospitals dikhao jinke phone_number NULL hai.
select hospital_name , hospital_type , phone_number from hospital_info
where phone_number is null

--11.CA state me kitne hospitals hain?
select hospital_name , hospital_type , residing_state from hospital_info
where residing_state = 'CA'

--12.Har state me kitne hospitals hain?
select residing_state , count(*) as all_hospitals
from hospital_info 
group by residing_state;








































