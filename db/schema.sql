-- Қойма Smart: ER диаграммасына сәйкес SQLite schema + seed data
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS CATEGORY (
 id INTEGER PRIMARY KEY, name TEXT NOT NULL UNIQUE, description TEXT
);
CREATE TABLE IF NOT EXISTS PRODUCT (
 id INTEGER PRIMARY KEY, category_id INTEGER NOT NULL,
 name TEXT NOT NULL, sku TEXT NOT NULL UNIQUE,
 price NUMERIC NOT NULL CHECK(price >= 0),
 min_quantity INTEGER NOT NULL DEFAULT 0 CHECK(min_quantity >= 0),
 FOREIGN KEY(category_id) REFERENCES CATEGORY(id)
);
CREATE TABLE IF NOT EXISTS WAREHOUSE (
 id INTEGER PRIMARY KEY, name TEXT NOT NULL, address TEXT
);
CREATE TABLE IF NOT EXISTS STOCK (
 id INTEGER PRIMARY KEY, product_id INTEGER NOT NULL,
 warehouse_id INTEGER NOT NULL, quantity INTEGER NOT NULL DEFAULT 0 CHECK(quantity >= 0),
 updated_at TEXT NOT NULL DEFAULT CURRENT_TIMESTAMP,
 UNIQUE(product_id, warehouse_id),
 FOREIGN KEY(product_id) REFERENCES PRODUCT(id),
 FOREIGN KEY(warehouse_id) REFERENCES WAREHOUSE(id)
);
CREATE TABLE IF NOT EXISTS SUPPLIER (
 id INTEGER PRIMARY KEY, name TEXT NOT NULL, phone TEXT, email TEXT
);
CREATE TABLE IF NOT EXISTS USER (
 id INTEGER PRIMARY KEY, full_name TEXT NOT NULL, email TEXT NOT NULL UNIQUE,
 role TEXT NOT NULL CHECK(role IN ('owner','storekeeper','seller'))
);
CREATE TABLE IF NOT EXISTS PURCHASE_ORDER (
 id INTEGER PRIMARY KEY, supplier_id INTEGER NOT NULL, user_id INTEGER NOT NULL,
 order_date TEXT NOT NULL, status TEXT NOT NULL
 CHECK(status IN ('draft','pending_approval','sent','received','cancelled')),
 FOREIGN KEY(supplier_id) REFERENCES SUPPLIER(id),
 FOREIGN KEY(user_id) REFERENCES USER(id)
);
CREATE TABLE IF NOT EXISTS PURCHASE_ORDER_ITEM (
 id INTEGER PRIMARY KEY, order_id INTEGER NOT NULL, product_id INTEGER NOT NULL,
 quantity INTEGER NOT NULL CHECK(quantity > 0), unit_price NUMERIC NOT NULL CHECK(unit_price >= 0),
 FOREIGN KEY(order_id) REFERENCES PURCHASE_ORDER(id) ON DELETE CASCADE,
 FOREIGN KEY(product_id) REFERENCES PRODUCT(id)
);

INSERT OR IGNORE INTO CATEGORY VALUES
(1,'Сусындар','Сусын және су'),(2,'Сүт өнімдері','Сүт өнімдері'),
(3,'Нан өнімдері','Нан және тоқаш'),(4,'Тұрмыстық химия','Тазалау құралдары'),
(5,'Тәттілер','Кәмпит және шоколад');

INSERT OR IGNORE INTO WAREHOUSE VALUES
(1,'Негізгі қойма','Алматы'),(2,'Сату залы','Алматы'),
(3,'Қосымша қойма','Алматы'),(4,'Филиал қоймасы A','Алматы'),
(5,'Филиал қоймасы B','Алматы');

INSERT OR IGNORE INTO SUPPLIER VALUES
(1,'Алма Trade','+77010000001','alma@example.kz'),
(2,'Береке Supply','+77010000002','bereke@example.kz'),
(3,'Dala Foods','+77010000003','dala@example.kz'),
(4,'City Market Supply','+77010000004','city@example.kz'),
(5,'Qaz Distribution','+77010000005','qaz@example.kz');

INSERT OR IGNORE INTO USER VALUES
(1,'Ерлан Иесі','owner@example.kz','owner'),
(2,'Айдана Қоймашы','storekeeper@example.kz','storekeeper'),
(3,'Мирас Сатушы','seller@example.kz','seller'),
(4,'Дана Қоймашы','storekeeper2@example.kz','storekeeper'),
(5,'Арман Сатушы','seller2@example.kz','seller');

INSERT OR IGNORE INTO PRODUCT VALUES
(1,1,'Минералды су 1л','SKU-001',350,20),
(2,2,'Сүт 1л','SKU-002',520,15),
(3,3,'Нан','SKU-003',250,10),
(4,4,'Ыдыс жуғыш сұйықтық','SKU-004',890,8),
(5,5,'Шоколад','SKU-005',650,12);

INSERT OR IGNORE INTO STOCK(id,product_id,warehouse_id,quantity) VALUES
(1,1,1,18),(2,2,1,32),(3,3,1,7),(4,4,1,15),(5,5,1,10);

INSERT OR IGNORE INTO PURCHASE_ORDER VALUES
(1,1,1,'2026-12-01','draft'),(2,2,1,'2026-12-02','sent'),
(3,3,2,'2026-12-03','received'),(4,4,1,'2026-12-04','pending_approval'),
(5,5,1,'2026-12-05','cancelled');

INSERT OR IGNORE INTO PURCHASE_ORDER_ITEM VALUES
(1,1,1,30,350),(2,2,2,20,520),(3,3,3,15,250),
(4,4,4,10,890),(5,5,5,25,650);
