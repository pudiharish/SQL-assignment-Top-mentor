use cohort138;

using Factory table, Production table 

1) Display product name, quantity produced, production cost, and cost per unit (production_cost / quantity_produced). Alias as cost_per_unit.
SELECT 
    product_name,
    quantity_produced,
    production_cost,
    (production_cost / quantity_produced) AS cost_per_unit
FROM production;

2) Show product name, production date, and extract the year from production date. Alias as production_year.
SELECT 
    product_name,
    production_date,
    YEAR(production_date) AS production_year
FROM production;

3) Display product name and production cost along with 10% increased cost (production_cost + 10%). Alias as estimated_future_cost. 
SELECT 
    product_name,
    production_cost,
    (production_cost * 1.10) AS estimated_future_cost
FROM production;

4) Show product name, quantity produced, production cost, and total production value (quantity_produced × production_cost). Alias as production_value.
 
5) Display production_id, quantity produced, and remaining capacity assuming factory daily capacity is 250 units (250 - quantity_produced). Alias as remaining_capacity.
SELECT 
    production_id,
    quantity_produced,
    (250 - quantity_produced) AS remaining_capacity
FROM production;

-- Part B       
1) Find the total quantity produced across all factories.
SELECT SUM(quantity_produced) AS total_units_produced
FROM production;

2) Find the average production cost of all products. 
SELECT SUM(quantity_produced) AS total_units_produced
FROM production;

3) Find the maximum and minimum quantity produced.
SELECT 
    MAX(quantity_produced) AS max_quantity,
    MIN(quantity_produced) AS min_quantity
FROM production;

4) Count how many production records exist for Night shift.
SELECT COUNT(*) AS night_shift_records
FROM production
WHERE shift = 'Night';

5)Find the total number of distinct products manufactured.
SELECT COUNT(DISTINCT product_name) AS unique_products_count
FROM production;

-- Part c      
1)  Find total quantity produced per product.
SELECT 
    product_name,
    SUM(quantity_produced) AS total_quantity
FROM production
GROUP BY product_name
ORDER BY total_quantity DESC; -- Optional: sorts from highest volume to lowest

2) Find total production cost per factory (show factory name).
SELECT 
    f.factory_name,
    SUM(p.production_cost) AS total_production_cost
FROM factory f
INNER JOIN production p ON f.factory_id = p.factory_id
GROUP BY f.factory_name
ORDER BY total_production_cost DESC; -- Optional: Sorts from highest spending to lowest

3) Show average quantity produced per shift. 
SELECT 
    shift,
    AVG(quantity_produced) AS average_quantity
FROM production
GROUP BY shift;

4) Find number of production records per factory (display factory name and count).

5) For each product, calculate total quantity, average cost, and total cost. 
SELECT 
    product_name,
    SUM(quantity_produced) AS total_quantity,
    AVG(production_cost) AS average_cost,
    SUM(production_cost) AS total_cost
FROM production
GROUP BY product_name
ORDER BY total_cost DESC; -- Optional: Sorts from the highest spending to lowest

Part - D 

1) List total quantity produced by each factory sorted in descending order. 
SELECT 
    f.factory_name,
    SUM(p.quantity_produced) AS total_quantity_produced
FROM factory f
INNER JOIN production p ON f.factory_id = p.factory_id
GROUP BY f.factory_name
ORDER BY total_quantity_produced DESC;

2) Display factories with their total production cost sorted from highest to lowest.
SELECT 
    f.factory_name,
    SUM(p.production_cost) AS total_production_cost
FROM factory f
INNER JOIN production p ON f.factory_id = p.factory_id
GROUP BY f.factory_name
ORDER BY total_production_cost DESC;

3) Find top 3 products based on total quantity produced.
SELECT 
    product_name,
    SUM(quantity_produced) AS total_quantity
FROM production
GROUP BY product_name
ORDER BY total_quantity DESC
LIMIT 3;

4) Show bottom 5 production records based on production cost using ORDER BY and LIMIT. 
SELECT 
    production_id,
    product_name,
    quantity_produced,
    production_cost,
    production_date
FROM production
ORDER BY production_cost ASC
LIMIT 5;

5) Display factory name, product name, and production cost for all records sorted by factory name and production cost.
SELECT 
    f.factory_name,
    p.product_name,
    p.production_cost
FROM factory f
INNER JOIN production p ON f.factory_id = p.factory_id
ORDER BY f.factory_name ASC, p.production_cost ASC;