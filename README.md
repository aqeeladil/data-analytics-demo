# Manufacturing Analytics Platform (SAP Analytics Simulation)

## Overview

- This project demonstrates an end-to-end Manufacturing Analytics solution, designed to simulate a real-world SAP Analytics architecture using open-source tools.

- The objective is to convert raw manufacturing ERP data into meaningful business insights that help management monitor production efficiency, scrap rates, inventory levels, and demand vs supply.

- From an architecture perspective, I simulated SAP S/4HANA transactional data for production orders, inventory movements, and sales. I then designed a star-schema data warehouse in PostgreSQL, which represents SAP BW or SAP Datasphere.

- On top of the warehouse, I created analytical SQL views that act like BW Queries or Datasphere analytical models. These views calculate core manufacturing KPIs such as production efficiency, scrap percentage, sales versus production gap, and current inventory levels.

- For analytics consumption, I connected these analytical views to Power BI, which I used to simulate SAP Analytics Cloud. I built dashboards that visualize trends, plant performance, product performance, and inventory status for management reporting.

- Overall, this project demonstrates the full SAP Analytics lifecycle — from ERP data modeling to semantic layer design and analytics consumption — and can be directly mapped to SAP Datasphere and SAP Analytics Cloud implementations.

## Workflow

```bash
ERP Manufacturing Data (csv data - SAP S/4HANA simulation)
        ↓
Data Warehouse (PostgreSQL – BW/Datasphere simulation)
        ↓
Analytics Views (SQL Views - BW Queries / CDS Views simulation)
        ↓
Analytics Dashboard (Power BI – SAC simulation)
```

## Implementation

### Run the below file to create database schema.

`schema/mfg.sql`

### Create the below folder structure 

```bash
├── data/
│   ├── product_dim.csv
│   ├── plant_dim.csv
│   ├── raw_material_dim.csv
│   ├── production_order_fact.csv
│   ├── inventory_movement_fact.csv
│   └── sales_fact.csv
│
```

### Generate data using the below script.

```bash
python etl/generate_data.py
```

### Load CSVs into PostgreSQL (change the absolute path accordingly).

`schema/load_csv.sql`

### Verify the load
```sql
SELECT COUNT(*) FROM mfg.product_dim;
SELECT COUNT(*) FROM mfg.sales_fact;
SELECT COUNT(*) FROM mfg.production_order_fact;
```

### Analytics Views

- `mfg.v_production_efficiency` (Production Efficiency % = (Produced Qty / Planned Qty) * 100)

- `mfg.v_scrap_rate` (Scrap % = (Scrap Qty / Planned Qty) * 100)

- `mfg.v_sales_vs_production`

- `mfg.v_inventory_current`

### Relationships

- `v_production_efficiency.product_code` -> `v_sales_vs_production.product_code`

- `v_production_efficiency.plant_code` -> `v_inventory_current.plant_code`

### Dashboard

![](dashboard/page_1.png)

![](dashboard/page_2.png)

![](dashboard/page_3.png)

![](dashboard/page_4.png)

![](dashboard/page_5.png)



