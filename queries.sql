--Query 1 Harga produk termahal

SELECT name, price, stock FROM products
WHERE stock > 0
ORDER BY price DESC
LIMIT 5;

--Query 2 Harga produk yang terjangkau 

SELECT name, price, stock FROM products 
WHERE stock > 0
ORDER BY price ASC
Limit 5;

--Query 3 Produk yang stock terbatas atau mau habis

SELECT name, stock FROM products 
WHERE stock BETWEEN 1 AND 10
ORDER BY stock ASC
LIMIT 5;

--Query 4 Menampilkan pesanan yang sudah selesai

SELECT * FROM orders 
WHERE status = 'Completed'
ORDER BY created_at DESC, order_code DESC
LIMIT 5;

--Query 5 Menampilkan produk dengan nama kategori

SELECT 
	p.name AS product_name,
	c.name AS category_name,
	p.price,
	p.stock
FROM products p
JOIN categories c ON p.category_id = c.id
ORDER BY c.name, p.name;