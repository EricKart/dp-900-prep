"""A tiny star schema: one fact table, three dimension tables, and the questions it answers."""
import sqlite3

db = sqlite3.connect(":memory:")
db.executescript("""
CREATE TABLE DimProduct  (ProductKey INTEGER PRIMARY KEY, Product TEXT, Category TEXT);
CREATE TABLE DimCustomer (CustomerKey INTEGER PRIMARY KEY, Customer TEXT, City TEXT, Region TEXT);
CREATE TABLE DimDate     (DateKey INTEGER PRIMARY KEY, Year INTEGER, Month INTEGER);
CREATE TABLE FactSales   (DateKey INTEGER REFERENCES DimDate, ProductKey INTEGER REFERENCES DimProduct,
                          CustomerKey INTEGER REFERENCES DimCustomer, Quantity INTEGER, Revenue INTEGER);
INSERT INTO DimProduct  VALUES (1,'Pen','Stationery'), (2,'Notebook','Stationery'), (3,'Lamp','Home');
INSERT INTO DimCustomer VALUES (1,'Asha','Delhi','North'), (2,'Ravi','Chennai','South'), (3,'Meera','Jaipur','North');
INSERT INTO DimDate     VALUES (20260115,2026,1), (20260210,2026,2), (20260222,2026,2);
INSERT INTO FactSales   VALUES (20260115,1,1,10,200), (20260115,3,2,1,900), (20260210,2,1,4,400),
                               (20260210,3,3,2,1800), (20260222,1,2,20,400), (20260222,2,3,5,500);
""")


def ask(question, sql):
    print("\n" + question)
    cur = db.execute(sql)
    print("   " + " | ".join(c[0] for c in cur.description))
    for row in cur:
        print("   " + " | ".join(str(v) for v in row))


JOIN = """FROM FactSales f JOIN DimProduct p USING (ProductKey)
          JOIN DimCustomer c USING (CustomerKey) JOIN DimDate d USING (DateKey)"""
ask("Revenue by category (one dimension)", f"SELECT p.Category, SUM(f.Revenue) AS Revenue {JOIN} GROUP BY p.Category ORDER BY 2 DESC")
ask("Revenue by region and month (two dimensions)", f"SELECT c.Region, d.Month, SUM(f.Revenue) AS Revenue {JOIN} GROUP BY 1, 2 ORDER BY 1, 2")
ask("Drill down: North, by city (a hierarchy)", f"SELECT c.City, SUM(f.Revenue) AS Revenue {JOIN} WHERE c.Region = 'North' GROUP BY c.City ORDER BY 2 DESC")
