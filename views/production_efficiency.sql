CREATE OR REPLACE VIEW mfg.v_production_efficiency AS
SELECT
    po.order_date,
    p.product_code,
    p.product_name,
    pl.plant_code,
    pl.plant_name,
    SUM(po.planned_qty)   AS planned_qty,
    SUM(po.produced_qty)  AS produced_qty,
    ROUND(
        (SUM(po.produced_qty)::NUMERIC / NULLIF(SUM(po.planned_qty),0)) * 100,
        2
    ) AS production_efficiency_pct
FROM mfg.production_order_fact po
JOIN mfg.product_dim p ON p.product_id = po.product_id
JOIN mfg.plant_dim pl ON pl.plant_id = po.plant_id
GROUP BY
    po.order_date,
    p.product_code,
    p.product_name,
    pl.plant_code,
    pl.plant_name;
