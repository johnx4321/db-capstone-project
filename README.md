# Little Lemon database capstone

A MySQL booking system for the Little Lemon restaurant, with a Python client and a Tableau sales analysis.

## ER diagram

![ER diagram](LittleLemonDM.png)

## Contents

| File | What it is |
|---|---|
| `LittleLemonDM.mwb`, `LittleLemonDM.png` | Data model from MySQL Workbench |
| `LittleLemonDB.sql` | Full schema with sample data, a view and all stored procedures |
| `order_reports.sql` | View, JOIN and subquery reports |
| `order_procedures.sql` | `GetMaxQuantity()`, `CancelOrder()` and the `GetOrderDetail` prepared statement |
| `booking_procedures.sql` | `CheckBooking()` and `AddValidBooking()` |
| `manage_bookings.sql` | `AddBooking()`, `UpdateBooking()`, `CancelBooking()` and `ManageBooking()` |
| `show_databases.sql` | Lists the databases on the server |
| `little_lemon_booking.ipynb` | Python client: connection, queries and procedure calls |
| `LittleLemon.twbx` | Tableau workbook with all worksheets and the dashboard |

## Set up the database

```bash
mysql -u root -p < LittleLemonDB.sql
```

This replaces the tables in any existing `LittleLemonDB` database.

## Stored procedures

| Procedure | What it does |
|---|---|
| `GetMaxQuantity()` | Shows the largest quantity in any order |
| `ManageBooking(date, table)` | Books the table if it is free on that date, otherwise declines |
| `AddBooking(booking id, customer id, date, table)` | Adds a booking |
| `UpdateBooking(booking id, date)` | Moves a booking to another date |
| `CancelBooking(booking id)` | Deletes a booking |

```sql
CALL GetMaxQuantity();
CALL ManageBooking('2022-10-10', 5);
CALL AddBooking(9, 3, '2022-12-30', 4);
CALL UpdateBooking(9, '2022-12-17');
CALL CancelBooking(9);
```

## Run the Python client

Use Python 3.10 to 3.14 with a build that still includes TLS 1.0 support in its `ssl` module, which `mysql-connector-python` needs. If your MySQL user has a password, set it in the `MYSQL_PASSWORD` environment variable first.

```bash
python -m pip install jupyter mysql-connector-python
jupyter notebook little_lemon_booking.ipynb
```

## Tableau

The charts cover orders from the United States.

![Sales dashboard](screenshots/sales_dashboard.png)
![Customers sales](screenshots/customers_sales.png)
![Profit chart](screenshots/profit_chart.png)
![Sales bubble chart](screenshots/sales_bubble_chart.png)
![Cuisine sales and profits](screenshots/cuisine_sales_and_profits.png)
