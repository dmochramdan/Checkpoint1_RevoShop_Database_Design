SELECT version();
SELECT current_database();
SELECT current_user;

--Table Users 1

CREATE TABLE IF NOT EXISTS users (
	id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
	name VARCHAR(100) NOT NULL,
	email VARCHAR(255) NOT NULL UNIQUE,
	created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);


--Table Categories 2

CREATE TABLE IF NOT EXISTS categories (
	id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
	name VARCHAR(100) NOT NULL UNIQUE
);
--Table Products 3
CREATE TABLE IF NOT EXISTS products (
	id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
	category_id UUID NOT NULL,
	SKU VARCHAR(20) NOT NULL, 
	name VARCHAR(100) NOT NULL,
	price NUMERIC(12, 2) NOT NULL,
	stock INTEGER NOT NULL DEFAULT 0,

	CONSTRAINT products_valid_price CHECK (price > 0),
	
	CONSTRAINT fk_products_category
		FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE RESTRICT
);

--Table Orders 4

CREATE TABLE IF NOT EXISTS orders (
	id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
	user_id UUID NOT NULL,
	order_code VARCHAR(20) NOT NULL UNIQUE,
	status VARCHAR(20) NOT NULL DEFAULT 'Pending',
	created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

	CONSTRAINT order_valid_status
		CHECK (status IN('Pending', 'Completed', 'Canceled')),

	CONSTRAINT fk_orders_user
	FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE RESTRICT
);

--Table Order Items 5

CREATE TABLE IF NOT EXISTS order_items (
	id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
	order_id UUID NOT NULL,
	product_id UUID NOT NULL,
	quantity INTEGER NOT NULL DEFAULT 1,
	unit_price NUMERIC(12, 2) NOT NULL, 

	CONSTRAINT order_items_valid_quantity
		CHECK (quantity > 0),

	CONSTRAINT order_item_valid_price
		CHECK (unit_price > 0),

	CONSTRAINT fk_order_items_order
		FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,

	CONSTRAINT fk_order_items_product
		FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE RESTRICT	
);

SELECT table_name
FROM information_schema.tables
WHERE table_schema = 'public'
ORDER BY table_name;




