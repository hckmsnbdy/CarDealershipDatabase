# ---------------------------------------------------------------------- #
# Target DBMS:           MySQL                                           #
# Project name:          CarDealershipDatabase                           #
# ---------------------------------------------------------------------- #
DROP DATABASE IF EXISTS CarDealershipDatabase;

CREATE DATABASE IF NOT EXISTS CarDealershipDatabase;

USE CarDealershipDatabase;

# ---------------------------------------------------------------------- #
# Tables                                                                 #
# ---------------------------------------------------------------------- #
# ---------------------------------------------------------------------- #
# Add table "dealerships"                                                #
# ---------------------------------------------------------------------- #

CREATE TABLE `dealerships` (
    `dealership_id` INTEGER NOT NULL AUTO_INCREMENT,
    `name` VARCHAR(50) NOT NULL,
    `address` VARCHAR(50) NOT NULL,
    `phone` VARCHAR(12) NOT NULL,
    CONSTRAINT `PK_dealerships` PRIMARY KEY (`dealership_id`)
);

CREATE INDEX `name` ON `dealerships` (`name`);

# ---------------------------------------------------------------------- #
# Add table "vehicles"                                                   #
# ---------------------------------------------------------------------- #

CREATE TABLE `vehicles` (
    `VIN` VARCHAR(17) NOT NULL,
    `Make` VARCHAR(50) NOT NULL,
    `Model` VARCHAR(50) NOT NULL,
    `VehicleYear` VARCHAR(4) NOT NULL,
    `Color` VARCHAR(50) NOT NULL,
    `Price` VARCHAR(50) NOT NULL,
    `Mileage` VARCHAR(50) NOT NULL,
    `VehicleType` VARCHAR(50) NOT NULL,
    `SOLD` VARCHAR(50) NOT NULL,
    CONSTRAINT `PK_vehicles` PRIMARY KEY (`VIN`)
);

# ---------------------------------------------------------------------- #
# Add table "inventory"                                                  #
# ---------------------------------------------------------------------- #

CREATE TABLE `inventory` (
    `dealership_id` VARCHAR(50) NOT NULL,
    `VIN` VARCHAR(17),
    CONSTRAINT `PK_inventory` PRIMARY KEY (`dealership_id`, `VIN`)
);

# ---------------------------------------------------------------------- #
# Add table "sales_contracts"                                            #
# ---------------------------------------------------------------------- #

CREATE TABLE sales_contracts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    VIN VARCHAR(17) NOT NULL,
    dealership_id INT NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    customer_phone VARCHAR(15),
    sale_price DECIMAL(10,2) NOT NULL,
    sale_date DATE NOT NULL,
    payment_method VARCHAR(20),
    salesperson_name VARCHAR(100),
    FOREIGN KEY (VIN) REFERENCES vehicles(VIN)
);

# ---------------------------------------------------------------------- #
# Add info into "dealerships"                                            #
# ---------------------------------------------------------------------- #

INSERT INTO dealerships (dealership_id, name, address, phone) VALUES
(1, 'City Auto Mall', '123 Main St, Jersey City, NJ', '201-555-1234'),
(2, 'Premium Motors', '456 Market Ave, Newark, NJ', '973-555-5678'),
(3, 'Luxury Wheels', '789 Broad St, Hoboken, NJ', '201-555-7890');

# ---------------------------------------------------------------------- #
# Add info into "vehicles"                                               #
# ---------------------------------------------------------------------- #

INSERT INTO vehicles (VIN, make, model, VehicleYear, color, price, mileage, VehicleType, SOLD) VALUES
('1HGCM82633A004352', 'Honda', 'Accord', 2021, 'White', 24500, 15000, 'Sedan', FALSE),
('1FTFW1EF1EKF51234', 'Ford', 'F-150', 2022, 'Blue', 42000, 8000, 'Truck', FALSE),
('2C3CDXHG8JH123456', 'Dodge', 'Charger', 2020, 'Red', 29900, 22000, 'Sedan', TRUE),
('3VW2B7AJ5HM234567', 'Volkswagen', 'Jetta', 2019, 'Black', 18500, 35000, 'Sedan', FALSE),
('5YJSA1E26HF234567', 'Tesla', 'Model S', 2023, 'Silver', 89000, 2000, 'Electric Sedan', FALSE),
('JN8AS5MT9DW234567', 'Nissan', 'Rogue', 2021, 'Gray', 27000, 12000, 'SUV', FALSE),
('1G1ZE5ST5HF234567', 'Chevrolet', 'Malibu', 2020, 'White', 21000, 18000, 'Sedan', TRUE),
('4T1BF1FK7HU234567', 'Toyota', 'Camry', 2022, 'Blue', 26500, 10000, 'Sedan', FALSE),
('1C4RJFBG8LC234567', 'Jeep', 'Grand Cherokee', 2023, 'Black', 48000, 5000, 'SUV', FALSE),
('WBA3A5C59DF234567', 'BMW', '328i', 2018, 'Silver', 32000, 40000, 'Sedan', TRUE);

# ---------------------------------------------------------------------- #
# Add info into "inventory"                                              #
# ---------------------------------------------------------------------- #

INSERT INTO inventory (dealership_id, VIN) VALUES
(1, '1HGCM82633A004352'),  -- Honda Accord
(1, '1FTFW1EF1EKF51234'),  -- Ford F-150
(1, '2C3CDXHG8JH123456'),  -- Dodge Charger
(2, '3VW2B7AJ5HM234567'),  -- Volkswagen Jetta
(2, '5YJSA1E26HF234567'),  -- Tesla Model S
(2, 'JN8AS5MT9DW234567'),  -- Nissan Rogue
(3, '1G1ZE5ST5HF234567'),  -- Chevrolet Malibu
(3, '4T1BF1FK7HU234567'),  -- Toyota Camry
(3, '1C4RJFBG8LC234567');  -- Jeep Grand Cherokee

# ---------------------------------------------------------------------- #
# Add info into "sales_contracts"                                        #
# ---------------------------------------------------------------------- #

INSERT INTO sales_contracts (VIN, dealership_id, customer_name, customer_phone, sale_price, sale_date, payment_method, salesperson_name) VALUES
('2C3CDXHG8JH123456', 1, 'John Smith', '201-555-1111', 29500.00, '2023-08-15', 'Cash', 'Alice Johnson'),
('1G1ZE5ST5HF234567', 2, 'Emily Davis', '973-555-2222', 20500.00, '2023-09-10', 'Financing', 'Robert Brown'),
('WBA3A5C59DF234567', 3, 'Michael Lee', '201-555-3333', 31500.00, '2023-07-20', 'Credit Card', 'Sophia Martinez');
