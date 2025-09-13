drop table if exists hospital_record;
--Create a Table Hospital Data
CREATE TABLE hospital_data (
    hospital VARCHAR(100),
    department VARCHAR(100),
    location VARCHAR(100),
    patients_count INT,
    doctors_count INT,
    medical_expenses DECIMAL(12,2),
    admission_date DATE,
    discharge_date DATE
);


select*from hospital_data

--1.)Total Number of Patients 

   select sum(patients_count) 

    AS total_patient  

    from hospital_data; 

--2.)Average Number of Doctors per Hospital 
   select distinct hospital ,avg(doctors_count)  

   from hospital_data 

   group by hospital; 

--3.) Top 3 Departments with the Highest Number of Patients 
   select*from hospital_data  

   order by patients_count desc 

    limit 3; 

--4.)Hospital with the Maximum Medical Expenses  

       select*from hospital_data  

        order by medical_expenses desc; 
		
--5.) Daily Average Medical Expenses  
 SELECT hospital, 
 ROUND(SUM(medical_expenses) / NULLIF(SUM(discharge_date - admission_date), 0 ), 2)    AS daily_avg_expenses FROM hospital_data 
 GROUP BY hospital; 

--6.)Longest Hospital Stay

    select hospital , department,  
    sum(discharge_date - admission_date) AS total_day_stay from hospital_data   
    group by hospital,department  

--7)Total Patients Treated Per City 
  select distinct location,sum(patients_count) AS tptpc 
  from hospital_data 
  group by location;

--8) Average Length of Stay Per Department  

 select distinct department,  
 round(avg(discharge_date - admission_date),0) 
 AS   average_length_stay_per_department from hospital_data 
 group by department
 order by average_length_stay_per_department desc ; 

--9)Identify the Department with the Lowest Number of Patients 
   select distinct department, patients_count 
   from hospital_data 
   order by patients_count limit 1; 

--10)Monthly Medical Expenses Report 
SELECT TO_CHAR(admission_date, 'YYYY-MM') AS month,    
SUM(medical_expenses) AS total_expenses FROM hospital_data
GROUP BY TO_CHAR(admission_date, 'YYYY-MM') ORDER BY month; 