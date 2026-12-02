CREATE TABLE customers (id INT PRIMARY KEY, name VARCHAR(100) NOT NULL, phone VARCHAR(30) NOT NULL UNIQUE);
CREATE TABLE devices (id INT PRIMARY KEY, customer_id INT NOT NULL REFERENCES customers(id), model VARCHAR(100) NOT NULL);
CREATE TABLE technicians (id INT PRIMARY KEY, name VARCHAR(100) NOT NULL, specialty VARCHAR(100) NOT NULL);
CREATE TABLE repair_orders (id INT PRIMARY KEY, device_id INT NOT NULL REFERENCES devices(id), technician_id INT NOT NULL REFERENCES technicians(id), problem VARCHAR(200) NOT NULL, status VARCHAR(30) NOT NULL CHECK(status IN ('New','In progress','Completed')));
CREATE TABLE services (id INT PRIMARY KEY, name VARCHAR(100) NOT NULL UNIQUE, price NUMERIC(10,2) NOT NULL CHECK(price >= 0));
CREATE TABLE order_services (order_id INT REFERENCES repair_orders(id), service_id INT REFERENCES services(id), quantity INT NOT NULL CHECK(quantity > 0), PRIMARY KEY(order_id,service_id));
INSERT INTO customers VALUES (1,'Ayan','+77000000001'),(2,'Dana','+77000000002'),(3,'Miras','+77000000003');
INSERT INTO devices VALUES (1,1,'ASUS VivoBook'),(2,2,'Lenovo IdeaPad'),(3,3,'HP Pavilion');
INSERT INTO technicians VALUES (1,'Arman','Hardware'),(2,'Dias','Software'),(3,'Aida','Diagnostics');
INSERT INTO repair_orders VALUES (1,1,1,'Overheating','Completed'),(2,2,2,'Slow system','In progress'),(3,3,3,'No boot','New');
INSERT INTO services VALUES (1,'Diagnostics',5000),(2,'Cleaning',8000),(3,'OS installation',10000);
INSERT INTO order_services VALUES (1,1,1),(1,2,1),(2,1,1),(2,3,1),(3,1,1);

SELECT c.name AS customer,d.model,t.name AS technician,r.status FROM repair_orders r JOIN devices d ON d.id=r.device_id JOIN customers c ON c.id=d.customer_id JOIN technicians t ON t.id=r.technician_id ORDER BY r.id;
SELECT r.id AS order_id,r.status,SUM(s.price*os.quantity) AS total_kzt FROM repair_orders r JOIN order_services os ON os.order_id=r.id JOIN services s ON s.id=os.service_id GROUP BY r.id,r.status ORDER BY r.id;
