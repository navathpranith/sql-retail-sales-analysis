INSERT INTO customers VALUES
(1,'Aarav Sharma','Hyderabad','2025-01-10'),
(2,'Diya Reddy','Warangal','2025-02-14'),
(3,'Kabir Rao','Hyderabad','2025-03-02'),
(4,'Meera Nair','Vijayawada','2025-04-18'),
(5,'Ishaan Gupta','Hyderabad','2025-05-09'),
(6,'Ananya Das','Karimnagar','2025-06-21');

INSERT INTO products VALUES
(101,'Wireless Mouse','Electronics',799),
(102,'Keyboard','Electronics',1299),
(103,'Water Bottle','Home',399),
(104,'Notebook Pack','Stationery',199),
(105,'USB-C Cable','Electronics',299),
(106,'Desk Lamp','Home',999);

INSERT INTO orders VALUES
(1001,1,'2026-01-05','Completed'),(1002,2,'2026-01-12','Completed'),
(1003,3,'2026-01-20','Cancelled'),(1004,1,'2026-02-03','Completed'),
(1005,4,'2026-02-11','Completed'),(1006,5,'2026-02-18','Pending'),
(1007,2,'2026-03-02','Completed'),(1008,6,'2026-03-10','Completed'),
(1009,3,'2026-03-19','Completed'),(1010,5,'2026-04-04','Completed'),
(1011,4,'2026-04-14','Cancelled'),(1012,1,'2026-04-22','Completed');

INSERT INTO order_items VALUES
(1,1001,101,2,799),(2,1001,104,3,199),
(3,1002,102,1,1299),(4,1002,105,2,299),
(5,1003,106,1,999),(6,1004,106,1,999),
(7,1004,103,2,399),(8,1005,101,1,799),
(9,1005,105,3,299),(10,1006,102,1,1299),
(11,1007,104,5,199),(12,1007,103,1,399),
(13,1008,106,2,999),(14,1008,105,1,299),
(15,1009,102,2,1299),(16,1009,101,1,799),
(17,1010,103,3,399),(18,1010,104,2,199),
(19,1011,106,1,999),(20,1012,101,1,799),
(21,1012,102,1,1299),(22,1012,105,2,299);
