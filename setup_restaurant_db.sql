CREATE TABLE IF NOT EXISTS menucategory (
  catName VARCHAR(100) NOT NULL PRIMARY KEY,
  dateCreated DATETIME NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS users (
  email VARCHAR(255) NOT NULL PRIMARY KEY,
  firstName VARCHAR(100) NOT NULL,
  lastName VARCHAR(100) NOT NULL,
  contact VARCHAR(50) DEFAULT NULL,
  password VARCHAR(255) NOT NULL,
  profile_image VARCHAR(255) DEFAULT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS staff (
  email VARCHAR(255) NOT NULL PRIMARY KEY,
  firstName VARCHAR(100) NOT NULL,
  lastName VARCHAR(100) NOT NULL,
  contact VARCHAR(50) DEFAULT NULL,
  role VARCHAR(50) DEFAULT 'admin',
  password VARCHAR(255) NOT NULL,
  profile_image VARCHAR(255) DEFAULT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS menuitem (
  itemId INT AUTO_INCREMENT PRIMARY KEY,
  itemName VARCHAR(255) NOT NULL,
  price DECIMAL(10,2) NOT NULL DEFAULT 0,
  description TEXT,
  image VARCHAR(255) DEFAULT NULL,
  status VARCHAR(50) DEFAULT 'Available',
  catName VARCHAR(100) DEFAULT NULL,
  dateCreated DATETIME DEFAULT CURRENT_TIMESTAMP,
  updatedDate DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  is_popular TINYINT(1) DEFAULT 0,
  FOREIGN KEY (catName) REFERENCES menucategory(catName) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS cart (
  id INT AUTO_INCREMENT PRIMARY KEY,
  itemName VARCHAR(255) NOT NULL,
  price DECIMAL(10,2) NOT NULL DEFAULT 0,
  image VARCHAR(255) DEFAULT NULL,
  quantity INT NOT NULL DEFAULT 1,
  total_price DECIMAL(10,2) NOT NULL DEFAULT 0,
  catName VARCHAR(100) DEFAULT NULL,
  email VARCHAR(255) NOT NULL,
  created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
  KEY idx_cart_email (email),
  KEY idx_cart_itemName (itemName)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS orders (
  order_id INT AUTO_INCREMENT PRIMARY KEY,
  order_date DATETIME DEFAULT CURRENT_TIMESTAMP,
  firstName VARCHAR(100) NOT NULL,
  lastName VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL,
  phone VARCHAR(50) DEFAULT NULL,
  address TEXT,
  sub_total DECIMAL(10,2) NOT NULL DEFAULT 0,
  grand_total DECIMAL(10,2) NOT NULL DEFAULT 0,
  pmode VARCHAR(50) DEFAULT NULL,
  note TEXT,
  order_status VARCHAR(50) DEFAULT 'Pending',
  cancel_reason TEXT,
  payment_status VARCHAR(50) DEFAULT 'pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS order_items (
  id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  itemName VARCHAR(255) NOT NULL,
  quantity INT NOT NULL DEFAULT 1,
  price DECIMAL(10,2) NOT NULL DEFAULT 0,
  total_price DECIMAL(10,2) NOT NULL DEFAULT 0,
  image VARCHAR(255) DEFAULT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS reservations (
  reservation_id INT AUTO_INCREMENT PRIMARY KEY,
  email VARCHAR(255) NOT NULL,
  name VARCHAR(255) NOT NULL,
  contact VARCHAR(50) DEFAULT NULL,
  noOfGuests INT DEFAULT 1,
  reservedTime VARCHAR(50) DEFAULT NULL,
  reservedDate DATE DEFAULT NULL,
  status VARCHAR(50) DEFAULT 'Pending'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS reviews (
  review_id INT AUTO_INCREMENT PRIMARY KEY,
  order_id INT NOT NULL,
  email VARCHAR(255) NOT NULL,
  rating INT DEFAULT 0,
  review_text TEXT,
  response TEXT DEFAULT NULL,
  status VARCHAR(50) DEFAULT 'Pending',
  review_date DATETIME DEFAULT CURRENT_TIMESTAMP,
  UNIQUE KEY uq_order_email (order_id, email),
  FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO menucategory (catName, dateCreated) VALUES
  ('appetizer', NOW()),
  ('pizza', NOW()),
  ('burger', NOW()),
  ('beverage', NOW());

INSERT IGNORE INTO menuitem (itemName, price, description, image, status, catName, dateCreated, updatedDate, is_popular) VALUES
  ('Samosa', 15000.00, 'Crispy and spicy vegetable samosa.', 'samosa.avif', 'Available', 'appetizer', NOW(), NOW(), 1),
  ('Chicken Wing', 25000.00, 'Juicy grilled chicken wings.', 'chicken-wing.avif', 'Available', 'appetizer', NOW(), NOW(), 0),
  ('Garlic Bread', 12000.00, 'Warm and buttery garlic bread.', 'garlic-bread.avif', 'Available', 'appetizer', NOW(), NOW(), 0),
  ('Cheese Pizza', 65000.00, 'Classic cheese pizza with fresh mozzarella.', 'index-burger.avif', 'Available', 'pizza', NOW(), NOW(), 1);

INSERT IGNORE INTO users (email, firstName, lastName, contact, password, profile_image) VALUES
  ('user@example.com', 'Test', 'User', '081234567890', 'password', '');

INSERT IGNORE INTO staff (email, firstName, lastName, contact, role, password, profile_image) VALUES
  ('admin@gmail.com', 'Admin', 'User', '081234567890', 'admin', 'admin2024', '');
