-- Enable foreign key support (VERY IMPORTANT IN SQLITE)
PRAGMA foreign_keys = ON;

-- =========================
-- TABLE: food_items
-- =========================
CREATE TABLE IF NOT EXISTS food_items (
    food_id INTEGER PRIMARY KEY AUTOINCREMENT,
    food_name TEXT NOT NULL UNIQUE,
    price REAL NOT NULL
);

INSERT OR IGNORE INTO food_items (food_name, price) VALUES
('Burger', 150),
('Pizza', 250),
('Ice Cream', 100),
('Cold Drink', 60);

-- =========================
-- TABLE: customers
-- =========================
CREATE TABLE IF NOT EXISTS customers (
    customer_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_name TEXT NOT NULL,
    email TEXT,
    phone TEXT NOT NULL,
    address TEXT NOT NULL
);

-- =========================
-- TABLE: orders
-- =========================
CREATE TABLE IF NOT EXISTS orders (
    order_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id INTEGER NOT NULL,
    order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- =========================
-- TABLE: order_items
-- =========================
CREATE TABLE IF NOT EXISTS order_items (
    order_item_id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id INTEGER NOT NULL,
    food_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (food_id) REFERENCES food_items(food_id)
);
