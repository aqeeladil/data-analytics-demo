-- Create schema
CREATE SCHEMA IF NOT EXISTS mfg;

-- Dimension tables
CREATE TABLE mfg.product_dim (
  product_id        SERIAL PRIMARY KEY,
  product_code      VARCHAR(50) UNIQUE NOT NULL,
  product_name      VARCHAR(200),
  product_family    VARCHAR(100),
  uom               VARCHAR(20),
  is_finished_good  BOOLEAN DEFAULT TRUE
);

CREATE TABLE mfg.raw_material_dim (
  material_id       SERIAL PRIMARY KEY,
  material_code     VARCHAR(50) UNIQUE NOT NULL,
  material_name     VARCHAR(200),
  uom               VARCHAR(20)
);

CREATE TABLE mfg.plant_dim (
  plant_id          SERIAL PRIMARY KEY,
  plant_code        VARCHAR(20) UNIQUE NOT NULL,
  plant_name        VARCHAR(200),
  city              VARCHAR(100),
  country           VARCHAR(100)
);

-- CREATE TABLE mfg.calendar_dim (
--   cal_date          DATE PRIMARY KEY,
--   year              INT,
--   quarter           INT,
--   month             INT,
--   day               INT,
--   is_weekend        BOOLEAN
-- );

-- CREATE TABLE mfg.supplier_dim (
--   supplier_id       SERIAL PRIMARY KEY,
--   supplier_code     VARCHAR(50) UNIQUE,
--   supplier_name     VARCHAR(200)
-- );

-- Fact / transaction tables
CREATE TABLE mfg.sales_fact (
  sales_id          BIGSERIAL PRIMARY KEY,
  sales_date        DATE NOT NULL,
  product_id        INT REFERENCES mfg.product_dim(product_id),
  plant_id          INT REFERENCES mfg.plant_dim(plant_id),
  qty_sold          NUMERIC(18,3),
  sales_amount      NUMERIC(18,2),
  customer_region   VARCHAR(100)
);

CREATE TABLE mfg.inventory_movement_fact (
  move_id           BIGSERIAL PRIMARY KEY,
  move_date         DATE NOT NULL,
  product_id        INT REFERENCES mfg.product_dim(product_id),
  plant_id          INT REFERENCES mfg.plant_dim(plant_id),
  movement_type     VARCHAR(20), -- IN, OUT, TRANSFER, ADJUSTMENT
  qty               NUMERIC(18,3),
  balance_after     NUMERIC(18,3)
);

CREATE TABLE mfg.production_order_fact (
  prod_order_id     BIGSERIAL PRIMARY KEY,
  order_date        DATE NOT NULL,
  product_id        INT REFERENCES mfg.product_dim(product_id),
  plant_id          INT REFERENCES mfg.plant_dim(plant_id),
  planned_qty       NUMERIC(18,3),
  produced_qty      NUMERIC(18,3),
  scrap_qty         NUMERIC(18,3),
  total_prod_cost   NUMERIC(18,2) -- cost in company currency
);

-- CREATE TABLE mfg.bom_fact (
--   bom_id            BIGSERIAL PRIMARY KEY,
--   product_id        INT REFERENCES mfg.product_dim(product_id),
--   material_id       INT REFERENCES mfg.raw_material_dim(material_id),
--   qty_per_product   NUMERIC(18,6)
-- );

-- Basic indexes to speed up queries
CREATE INDEX idx_sales_date ON mfg.sales_fact(sales_date);
CREATE INDEX idx_prod_date ON mfg.production_order_fact(order_date);
CREATE INDEX idx_move_date ON mfg.inventory_movement_fact(move_date);