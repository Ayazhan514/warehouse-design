-- Қойма Smart: негізгі SQL сұраулары (SQLite)

-- 1. Әр қоймадағы тауар қалдығы
SELECT p.sku, p.name AS product, w.name AS warehouse, s.quantity
FROM STOCK s JOIN PRODUCT p ON p.id=s.product_id
JOIN WAREHOUSE w ON w.id=s.warehouse_id ORDER BY p.name;

-- 2. Минималды қалдықтан төмен немесе тең тауарлар
SELECT p.id,p.sku,p.name,s.quantity,p.min_quantity,
       MAX(p.min_quantity-s.quantity,0) AS shortage
FROM PRODUCT p JOIN STOCK s ON s.product_id=p.id
WHERE s.quantity<=p.min_quantity;

-- 3. Жеткізуші бойынша сатып алу тапсырыстары
SELECT po.id,s.name AS supplier,po.order_date,po.status,u.full_name AS created_by
FROM PURCHASE_ORDER po JOIN SUPPLIER s ON s.id=po.supplier_id
JOIN USER u ON u.id=po.user_id ORDER BY po.order_date DESC;

-- 4. Тапсырыс құрамының толық тізімі
SELECT i.order_id,p.name,i.quantity,i.unit_price,
       i.quantity*i.unit_price AS line_total
FROM PURCHASE_ORDER_ITEM i JOIN PRODUCT p ON p.id=i.product_id
ORDER BY i.order_id;

-- 5. Қайта тапсырыс жобасына қажетті тауарлар мен жеткізушілер
SELECT p.id,p.name,s.name AS supplier,st.quantity,p.min_quantity,
       p.min_quantity*2-st.quantity AS suggested_quantity
FROM PRODUCT p JOIN STOCK st ON st.product_id=p.id
CROSS JOIN SUPPLIER s
WHERE st.quantity<=p.min_quantity AND s.id=(
 SELECT MIN(id) FROM SUPPLIER
);

-- 6. Тапсырыс сомасын есептеу
SELECT order_id,SUM(quantity*unit_price) AS total_amount
FROM PURCHASE_ORDER_ITEM GROUP BY order_id;
