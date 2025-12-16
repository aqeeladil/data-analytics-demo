CREATE OR REPLACE VIEW mfg.v_scrap_rate AS
SELECT
    po.order_date,
    p.product_code,
    pl.plant_code,
    SUM(po.scrap_qty)   AS scrap_qty,
    SUM(po.planned_qty) AS planned_qty,
    ROUND(
        (SUM(po.scrap_qty)::NUMERIC / NULLIF(SUM(po.planned_qty),0)) * 100,
        2
    ) AS scrap_pct
FROM mfg.production_order_fact po
JOIN mfg.product_dim p ON p.product_id = po.product_id
JOIN mfg.plant_dim pl ON pl.plant_id = po.plant_id
GROUP BY
    po.order_date,
    p.product_code,
    pl.plant_code;
