USE cardealershipdatabase;
-- 1. Get all dealerships

SELECT*FROM dealerships;

-- 2. Find all vehicles for a specific dealership

   SELECT*FROM dealerships WHERE name = 'City Auto Mall';

-- 3. Find a car by VIN

SELECT*FROM vehicles WHERE VIN = '1C4RJFBG8LC234567';

-- 4. Find the dealership where a certain car is located, by VIN

SELECT d.dealership_id, d.name, d.address
FROM  dealerships d
JOIN inventory i ON (i.dealership_id = d.dealership_id) 
JOIN vehicles v ON (v.VIN = i.VIN)
WHERE v.VIN = '5YJSA1E26HF234567' ;

-- 5. Find all Dealerships that have a certain car type (i.e. Red Ford Mustang)

SELECT d.dealership_id, d.name DealershipName, d.address, v.Make, v.Model,v.VehicleType
FROM dealerships d
JOIN inventory i ON (i.dealership_id = d.dealership_id) 
JOIN vehicles v ON (v.VIN = i.VIN)
WHERE v.VehicleType = 'SUV';

-- 6. Get all sales information for a specific dealer for a specific date range

SELECT* , s.sale_date FROM sales_contracts s
JOIN  dealerships d ON d.dealership_id = s.dealership_id
WHERE s.sale_date BETWEEN '23-07-01' AND '23-08-30';
