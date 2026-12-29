-- GPITSYSTEMNG Database Schema
-- Run this SQL in your MySQL database via phpMyAdmin or command line
--
-- IMPORTANT: Select the target database in phpMyAdmin BEFORE importing
-- (e.g. gitsystemng locally, or gitsrcgt_gitsystemng on Namecheap).
-- Do NOT run CREATE DATABASE on cPanel — the DB is already created there.
--
-- Local Laragon (optional, one-time):
-- CREATE DATABASE IF NOT EXISTS gitsystemng CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Abort loudly if no database is selected (prevents creating tables in the wrong place)
SET @selected_db := DATABASE();
SET @require_db_sql := IF(
    @selected_db IS NULL OR @selected_db = '',
    'SIGNAL SQLSTATE ''45000'' SET MESSAGE_TEXT = ''No database selected. Click your database on the left in phpMyAdmin, then Import again.''',
    'SELECT 1'
);
PREPARE require_db_stmt FROM @require_db_sql;
EXECUTE require_db_stmt;
DEALLOCATE PREPARE require_db_stmt;

-- Admin users table
CREATE TABLE IF NOT EXISTS admin_users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    full_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    is_active BOOLEAN DEFAULT TRUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert default admin (username: admin, password: admin123 - CHANGE THIS!)
INSERT INTO admin_users (username, password, email, full_name) 
VALUES ('admin', '$2y$12$ccJpRl4Wur8gHQZpzdV9U.ngz6i.8aeqDf8zDlwptwIFVgEWvHpZG', 'admin@gitsystemng.com', 'Administrator');

-- Product categories table
CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    display_order INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert default categories
INSERT INTO categories (name, slug, description, display_order) VALUES
('Laptops', 'laptops', 'Business and personal laptops', 1),
('Software', 'software', 'Software and applications', 2),
('Accessories', 'accessories', 'Computer accessories and peripherals', 3),
('Networking', 'networking', 'Networking equipment and solutions', 4),
('Components', 'components', 'Computer components and parts', 5),
('Peripherals', 'peripherals', 'Monitors, webcams, and other peripherals', 6);

-- Products table
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    name VARCHAR(200) NOT NULL,
    slug VARCHAR(200) UNIQUE NOT NULL,
    description TEXT,
    short_description VARCHAR(500),
    price DECIMAL(10, 2) NOT NULL,
    original_price DECIMAL(10, 2),
    stock_quantity INT DEFAULT 0,
    sku VARCHAR(50) UNIQUE,
    badge VARCHAR(50),
    is_featured BOOLEAN DEFAULT FALSE,
    is_active BOOLEAN DEFAULT TRUE,
    is_external_app BOOLEAN DEFAULT FALSE,
    learn_url VARCHAR(500) NULL,
    launch_url VARCHAR(500) NULL,
    logo_url VARCHAR(500) NULL,
    brand_color VARCHAR(20) DEFAULT '#109d48',
    price_label VARCHAR(100) NULL,
    views INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE,
    INDEX idx_category (category_id),
    INDEX idx_slug (slug),
    INDEX idx_active (is_active),
    INDEX idx_featured (is_featured)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Product images table
CREATE TABLE IF NOT EXISTS product_images (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    image_path VARCHAR(255) NOT NULL,
    webp_path VARCHAR(255) NULL,
    is_primary BOOLEAN DEFAULT FALSE,
    display_order INT DEFAULT 0,
    alt_text VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    INDEX idx_product (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Product specifications table
CREATE TABLE IF NOT EXISTS product_specs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    spec_name VARCHAR(100) NOT NULL,
    spec_value TEXT NOT NULL,
    display_order INT DEFAULT 0,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE,
    INDEX idx_product (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Inquiries/Contact form submissions
CREATE TABLE IF NOT EXISTS inquiries (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    service VARCHAR(100),
    product_id INT NULL,
    message TEXT NOT NULL,
    status ENUM('new', 'contacted', 'resolved', 'spam') DEFAULT 'new',
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL,
    INDEX idx_status (status),
    INDEX idx_created (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Settings table
CREATE TABLE IF NOT EXISTS settings (
    id INT AUTO_INCREMENT PRIMARY KEY,
    setting_key VARCHAR(100) UNIQUE NOT NULL,
    setting_value TEXT,
    setting_type VARCHAR(50) DEFAULT 'text',
    description VARCHAR(255),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Insert default settings
INSERT INTO settings (setting_key, setting_value, setting_type, description) VALUES
('site_name', 'GPITSYSTEM', 'text', 'Website name'),
('site_email', 'info@gitsystemng.com', 'email', 'Contact email'),
('site_phone', '+234 XXX XXX XXXX', 'text', 'Contact phone'),
('site_address', 'Lagos, Nigeria', 'text', 'Business address'),
('currency_symbol', '₦', 'text', 'Currency symbol'),
('facebook_url', '#', 'url', 'Facebook page URL'),
('twitter_url', '#', 'url', 'Twitter profile URL'),
('instagram_url', '#', 'url', 'Instagram profile URL'),
('linkedin_url', '#', 'url', 'LinkedIn profile URL'),
('whatsapp_number', '', 'text', 'WhatsApp business number');

-- Activity log
CREATE TABLE IF NOT EXISTS activity_log (
    id INT AUTO_INCREMENT PRIMARY KEY,
    admin_id INT,
    action VARCHAR(100) NOT NULL,
    description TEXT,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (admin_id) REFERENCES admin_users(id) ON DELETE SET NULL,
    INDEX idx_created (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Software products. Add hardware in Admin when you have real stock.
INSERT INTO products (category_id, name, slug, short_description, description, price, badge, is_featured, stock_quantity, is_external_app, learn_url, launch_url, logo_url, brand_color, price_label) VALUES
(2, 'GITInvoice', 'gitinvoice', 'Online invoicing & payment tracking for businesses', 'GITInvoice is our cloud invoicing platform. Create professional invoices, track payments, and manage clients online.', 35000.00, 'Live', 1, 99, 1, 'https://git-invoice-three.vercel.app/', 'https://git-invoice-three.vercel.app/app', 'https://git-invoice-three.vercel.app/icons/icon-192-maskable.png', '#ff6b35', 'Try free · 3 invoices'),
(2, 'ChurchMS', 'churchms', 'Church management system for congregations', 'ChurchMS helps churches manage members, attendance, giving, events, and communications from one place.', 1.00, 'Live', 1, 99, 1, '', '', '', '#109d48', 'Launch ChurchMS'),
(2, 'SMS - School Management System', 'sms-school-management-system', 'School management software for schools', 'End-to-end school administration: admissions, fees, attendance, and grading.', 850000.00, 'New', 1, 10, 0, NULL, NULL, NULL, NULL, NULL),
(2, 'HMS - Hospital Management System', 'hms-hospital-management-system', 'Hospital management software for hospitals', 'Patient records, appointments, billing, and pharmacy management.', 1200000.00, 'New', 1, 5, 0, NULL, NULL, NULL, NULL, NULL),
(2, 'FSM - Fashion Management System', 'fsm-fashion-management-system', 'Fashion management software for fashion businesses', 'Inventory, orders, and customer management for fashion retailers.', 500000.00, 'New', 0, 15, 0, NULL, NULL, NULL, NULL, NULL);

-- Product specifications for software solutions
INSERT INTO product_specs (product_id, spec_name, spec_value, display_order)
SELECT id, 'Invoicing', 'Unlimited invoices & receipts', 1 FROM products WHERE slug = 'gitinvoice'
UNION ALL SELECT id, 'Payments', 'Track paid & pending transactions', 2 FROM products WHERE slug = 'gitinvoice'
UNION ALL SELECT id, 'Reports', 'PDF & Excel export', 3 FROM products WHERE slug = 'gitinvoice'
UNION ALL SELECT id, 'Access', 'Launch instantly in your browser', 4 FROM products WHERE slug = 'gitinvoice';

INSERT INTO product_specs (product_id, spec_name, spec_value, display_order)
SELECT id, 'Members', 'Member records & groups', 1 FROM products WHERE slug = 'churchms'
UNION ALL SELECT id, 'Giving', 'Tithes & offering tracking', 2 FROM products WHERE slug = 'churchms'
UNION ALL SELECT id, 'Events', 'Services & events calendar', 3 FROM products WHERE slug = 'churchms'
UNION ALL SELECT id, 'Access', 'Launch in your browser', 4 FROM products WHERE slug = 'churchms';

INSERT INTO product_specs (product_id, spec_name, spec_value, display_order)
SELECT id, 'Modules', 'Admissions, fees, attendance, grading', 1 FROM products WHERE slug = 'sms-school-management-system'
UNION ALL SELECT id, 'Users', 'Unlimited staff accounts', 2 FROM products WHERE slug = 'sms-school-management-system'
UNION ALL SELECT id, 'Portal', 'Parent & student portals', 3 FROM products WHERE slug = 'sms-school-management-system'
UNION ALL SELECT id, 'Deployment', 'Cloud or on-premise', 4 FROM products WHERE slug = 'sms-school-management-system';

INSERT INTO product_specs (product_id, spec_name, spec_value, display_order)
SELECT id, 'Modules', 'Patients, appointments, billing, pharmacy', 1 FROM products WHERE slug = 'hms-hospital-management-system'
UNION ALL SELECT id, 'Compliance', 'NHIS-ready workflows', 2 FROM products WHERE slug = 'hms-hospital-management-system'
UNION ALL SELECT id, 'Security', 'Role-based access control', 3 FROM products WHERE slug = 'hms-hospital-management-system'
UNION ALL SELECT id, 'Training', 'Staff onboarding included', 4 FROM products WHERE slug = 'hms-hospital-management-system';

INSERT INTO product_specs (product_id, spec_name, spec_value, display_order)
SELECT id, 'Inventory', 'Stock & SKU management', 1 FROM products WHERE slug = 'fsm-fashion-management-system'
UNION ALL SELECT id, 'Orders', 'POS & online order tracking', 2 FROM products WHERE slug = 'fsm-fashion-management-system'
UNION ALL SELECT id, 'Customers', 'CRM & loyalty features', 3 FROM products WHERE slug = 'fsm-fashion-management-system'
UNION ALL SELECT id, 'Reports', 'Sales & inventory analytics', 4 FROM products WHERE slug = 'fsm-fashion-management-system';

-- Editable services, projects, courses, testimonials, and page titles.
-- Rows are filled the first time a public page or the admin content screen loads.
CREATE TABLE IF NOT EXISTS content_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    kind ENUM('service','project','course','testimonial') NOT NULL,
    title VARCHAR(180) NOT NULL,
    body TEXT NOT NULL,
    sort_order INT NOT NULL DEFAULT 0,
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_kind_sort (kind, sort_order, id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS page_seo (
    page_key VARCHAR(40) PRIMARY KEY,
    title VARCHAR(180) NOT NULL,
    description VARCHAR(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
