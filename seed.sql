SELECT * FROM users;
SELECT * FROM categories;
SELECT * FROM products;
SELECT * FROM orders;
SELECT * FROM order_items;
--Populate Users

INSERT INTO users (name, email)
	VALUES 
		('Abdul', 'Abdul@example'),
		('Badrun','badrun@email.com'),
		('Cucu','cucu@prabowo.com'),
		('Dadang', 'konelo@eskrim.com'),
		('Endah','bale@endah.banjir')
	RETURNING *;
--Populate Categories

INSERT INTO categories(name)
	VALUES
		('Electronics'),
		('Fashion'),
		('Accessoris'),
		('Home Living')
	RETURNING *;

--Populate Products

INSERT INTO products(category_id, sku, name, price, stock)
	VALUES
		((SELECT id FROM categories WHERE name ='Electronics'),'PRD-001','Laptop ASUS', 8500000,10),
		((SELECT id FROM categories WHERE name ='Electronics'),'PRD-002','Mechanical Keyboard', 750000,25),
		((SELECT id FROM categories WHERE name ='Electronics'),'PRD-003','Wireless Mouse', 350000,30),
		((SELECT id FROM categories WHERE name ='Fashion'),'PRD-004','Cargo Pants', 450000,20),
		((SELECT id FROM categories WHERE name ='Fashion'),'PRD-005','Graphics T-Shirt', 250000,0),
		((SELECT id FROM categories WHERE name ='Fashion'),'PRD-006','Work Jacket', 850000,15),
		((SELECT id FROM categories WHERE name ='Accessoris'),'PRD-007','Backpack', 650000,12),
		((SELECT id FROM categories WHERE name ='Accessoris'),'PRD-008','Digital Watch', 550000,18),
		((SELECT id FROM categories WHERE name ='Home Living'),'PRD-009','Desk Lamp', 275000,25),
		((SELECT id FROM categories WHERE name ='Home Living'),'PRD-010','Office Chair', 1500000,8)
	RETURNING *;

--Populate Orderf

INSERT INTO orders (user_id, order_code, status)
	VALUES 
		((SELECT id FROM users WHERE email ='Abdul@example'),'ORD-001','Completed'),
		((SELECT id FROM users WHERE email ='badrun@email.com'),'ORD-002','Pending'),
		((SELECT id FROM users WHERE email ='cucu@prabowo.com'),'ORD-003','Completed'),
		((SELECT id FROM users WHERE email ='konelo@eskrim.com'),'ORD-004','Canceled'),
		((SELECT id FROM users WHERE email ='bale@endah.banjir'),'ORD-005','Pending')
	RETURNING *;

INSERT INTO orders (user_id, order_code)
	VALUES 
		((SELECT id FROM users WHERE email ='Abdul@example'),'ORD-006')
	RETURNING *;

--Populate Order Items

INSERT INTO order_items (order_id, product_id, quantity, unit_price)
	VALUES 
		(
			(SELECT id FROM orders WHERE order_code ='ORD-001'),
			(SELECT id FROM products WHERE sku = 'PRD-001'), 1, 8500000
		),

		(
			(SELECT id FROM orders WHERE order_code ='ORD-001'),
			(SELECT id FROM products WHERE sku = 'PRD-002'), 1, 750000
		),
		(
			(SELECT id FROM orders WHERE order_code ='ORD-001'),
			(SELECT id FROM products WHERE sku = 'PRD-003'), 1, 8500000
		),
		(
			(SELECT id FROM orders WHERE order_code ='ORD-001'),
			(SELECT id FROM products WHERE sku = 'PRD-003'), 2, 350000
		),
		(
			(SELECT id FROM orders WHERE order_code ='ORD-002'),
			(SELECT id FROM products WHERE sku = 'PRD-004'), 2, 450000
		),
		(
			(SELECT id FROM orders WHERE order_code ='ORD-002'),
			(SELECT id FROM products WHERE sku = 'PRD-006'), 1, 850000
		),
		(
			(SELECT id FROM orders WHERE order_code ='ORD-003'),
			(SELECT id FROM products WHERE sku = 'PRD-007'), 1, 650000
		),
		(
			(SELECT id FROM orders WHERE order_code ='ORD-003'),
			(SELECT id FROM products WHERE sku = 'PRD-008'), 1, 650000
		),
		(
			(SELECT id FROM orders WHERE order_code ='ORD-004'),
			(SELECT id FROM products WHERE sku = 'PRD-008'), 1, 650000
		),

		(
			(SELECT id FROM orders WHERE order_code ='ORD-005'),
			(SELECT id FROM products WHERE sku = 'PRD-009'), 2, 275000
		),
		(
			(SELECT id FROM orders WHERE order_code ='ORD-005'),
			(SELECT id FROM products WHERE sku = 'PRD-010'), 1, 1500000
		),
		(
			(SELECT id FROM orders WHERE order_code ='ORD-006'),
			(SELECT id FROM products WHERE sku = 'PRD-003'), 1, 350000
		),
		(
			(SELECT id FROM orders WHERE order_code ='ORD-006'),
			(SELECT id FROM products WHERE sku = 'PRD-009'), 1, 275000
		)

	RETURNING *;

	