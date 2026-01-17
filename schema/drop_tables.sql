-- delete customers table
DROP TABLE customers;

-- delete orders table
DROP TABLE orders;


-- delete customers along with constarints
DROP TABLE customers CASCADE CONSTRAINTS;

-- delete orders along with constraints
DROP TABLE orders CASCADE CONSTRAINTS;

-- delete multiple tables
DROP TABLE customers;
DROP TABLE orders;
DROP TABLE products;