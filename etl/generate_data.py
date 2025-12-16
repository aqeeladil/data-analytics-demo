import csv
import random
from datetime import date, timedelta

random.seed(42)

# ---------- Helpers ----------
def daterange(start, days):
    return [start + timedelta(days=i) for i in range(days)]

# ---------- Product ----------
products = []
for i in range(1, 21):
    products.append([
        f"FG-{1000+i}",
        f"Product-{i}",
        random.choice(["Motors", "Pumps", "Compressors"]),
        "PCS",
        True
    ])

# ---------- Plants ----------
plants = [
    ["PL-01", "Lahore Plant", "Lahore", "Pakistan"],
    ["PL-02", "Karachi Plant", "Karachi", "Pakistan"],
    ["PL-03", "Faisalabad Plant", "Faisalabad", "Pakistan"]
]

# ---------- Raw Materials ----------
materials = []
for i in range(1, 16):
    materials.append([
        f"RM-{2000+i}",
        f"RawMaterial-{i}",
        random.choice(["KG", "LTR"])
    ])

# ---------- Production Orders ----------
start_date = date(2025, 1, 1)
prod_rows = []
for d in daterange(start_date, 180):
    for p in range(1, 21):
        planned = random.randint(80, 150)
        produced = planned - random.randint(0, 8)
        scrap = planned - produced
        cost = produced * random.uniform(80, 140)
        prod_rows.append([
            d, p, random.randint(1, 3),
            planned, produced, scrap, round(cost, 2)
        ])

# ---------- Inventory Movements ----------
inv_rows = []
balance = { (p, pl): 500 for p in range(1,21) for pl in range(1,4) }

for row in prod_rows:
    d, p, pl, _, produced, _, _ = row
    balance[(p,pl)] += produced
    inv_rows.append([d, p, pl, "IN", produced, balance[(p,pl)]])
    sold = random.randint(10, 60)
    balance[(p,pl)] -= sold
    inv_rows.append([d, p, pl, "OUT", sold, balance[(p,pl)]])

# ---------- Sales ----------
sales_rows = []
regions = ["Punjab", "Sindh", "KPK", "Balochistan"]

for row in inv_rows:
    d, p, pl, t, qty, _ = row
    if t == "OUT":
        sales_rows.append([
            d, p, pl,
            qty,
            round(qty * random.uniform(150, 250), 2),
            random.choice(regions)
        ])

# ---------- Write CSV ----------
def write_csv(path, header, rows):
    with open(path, "w", newline="") as f:
        writer = csv.writer(f)
        writer.writerow(header)
        writer.writerows(rows)

write_csv("data/product_dim.csv",
          ["product_code","product_name","product_family","uom","is_finished_good"],
          products)

write_csv("data/plant_dim.csv",
          ["plant_code","plant_name","city","country"],
          plants)

write_csv("data/raw_material_dim.csv",
          ["material_code","material_name","uom"],
          materials)

write_csv("data/production_order_fact.csv",
          ["order_date","product_id","plant_id","planned_qty","produced_qty","scrap_qty","total_prod_cost"],
          prod_rows)

write_csv("data/inventory_movement_fact.csv",
          ["move_date","product_id","plant_id","movement_type","qty","balance_after"],
          inv_rows)

write_csv("data/sales_fact.csv",
          ["sales_date","product_id","plant_id","qty_sold","sales_amount","customer_region"],
          sales_rows)

print("CSV files generated successfully.")
