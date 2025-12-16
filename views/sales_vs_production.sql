CREATE OR REPLACE VIEW mfg.v_sales_vs_production AS
SELECT
    s.sales_date,
    p.product_code,
    pl.plant_code,
    SUM(po.produced_qty) AS produced_qty,
    SUM(s.qty_sold)      AS sold_qty,
    SUM(po.produced_qty) - SUM(s.qty_sold) AS production_gap
FROM mfg.sales_fact s
JOIN mfg.production_order_fact po
    ON po.order_date = s.sales_date
   AND po.product_id = s.product_id
   AND po.plant_id = s.plant_id
JOIN mfg.product_dim p ON p.product_id = s.product_id
JOIN mfg.plant_dim pl ON pl.plant_id = s.plant_id
GROUP BY
    s.sales_date,
    p.product_code,
    pl.plant_code;
