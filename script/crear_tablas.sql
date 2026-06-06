-- Tabla: locations
CREATE TABLE locations (
    id_location SERIAL PRIMARY KEY,
    name        VARCHAR(100) NOT NULL,
    address     VARCHAR(200) NOT NULL,
    city        VARCHAR(100) NOT NULL
);

-- Tabla: foodtrucks
CREATE TABLE foodtrucks (
    id_foodtruck SERIAL PRIMARY KEY,
    name         VARCHAR(100) NOT NULL,
    owner        VARCHAR(100) NOT NULL,
    id_location  INT REFERENCES locations(id_location)
);

-- Tabla: products
CREATE TABLE products (
    id_product SERIAL PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    price      DECIMAL(10,2) NOT NULL,
    category   VARCHAR(50)
);

-- Tabla: orders
CREATE TABLE orders (
    id_order     SERIAL PRIMARY KEY,
    id_foodtruck INT NOT NULL REFERENCES foodtrucks(id_foodtruck),
    order_date   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status       VARCHAR(20) DEFAULT 'pending'
);

-- Tabla: order_items
CREATE TABLE order_items (
    id_item     SERIAL PRIMARY KEY,
    id_order    INT NOT NULL REFERENCES orders(id_order),
    id_product  INT NOT NULL REFERENCES products(id_product),
    quantity    INT NOT NULL CHECK (quantity > 0),
    unit_price  DECIMAL(10,2) NOT NULL
);
ALTER TABLE orders ADD COLUMN comentarios VARCHAR(255);
