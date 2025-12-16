CREATE OR REPLACE VIEW mfg.v_inventory_current AS
SELECT
    p.product_code,
    pl.plant_code,
    MAX(im.move_date) AS last_movement_date,
    MAX(im.balance_after) AS current_stock
FROM mfg.inventory_movement_fact im
JOIN mfg.product_dim p ON p.product_id = im.product_id
JOIN mfg.plant_dim pl ON pl.plant_id = im.plant_id
GROUP BY
    p.product_code,
    pl.plant_code;
