# Food Delivery Order Tracker

A full-stack project built with **HTML, CSS, JavaScript, Java, JDBC, and MySQL** managing three core tables:
- `restaurants`
- `delivery_agents`
- `orders`

## Project Structure

```text
FoodDeliveryTracker/
├── db/schema.sql       # MySQL schema + sample seed data
├── lib/                # MySQL Connector/J JDBC driver JAR
├── src/
│   ├── DBConnection.java
│   ├── JsonUtil.java
│   └── AppServer.java
├── web/
│   ├── index.html
│   ├── style.css
│   └── app.js
├── out/                # Compiled Java .class files
├── setup-db.bat        # One-click MySQL database setup
└── run.bat             # One-click compile & run server + browser
```

## How to Run

1. **Create the MySQL Database (optional — now auto-created on first run!):**
   Double-click `run.bat` and enter your MySQL `root` password. It automatically creates the `food_delivery_tracker_db` database, all 3 tables (`restaurants`, `delivery_agents`, `orders`), and sample seed data without touching any existing `food_delivery_db` database.
   *(You can also double-click `setup-db.bat` or run `db/schema.sql` in MySQL Workbench anytime to reset sample data.)*

2. **Open the App:**
   Your browser opens automatically at `http://localhost:8080`.

## Features

- **Dashboard:** Live counts of total orders, active orders, delivered orders, available agents, restaurants, and delivered revenue.
- **Orders:** Place new orders, filter by status, assign available agents (automatically marks agent `Busy` and moves order to `Out for Delivery`), update status (automatically frees agent when `Delivered` or `Cancelled`), and delete orders.
- **Restaurants:** Add restaurants, toggle Open/Closed status (closed restaurants are hidden from new order dropdown), and delete restaurants.
- **Delivery Agents:** Add agents, update status (`Available`, `Busy`, `Offline`), and delete agents.
- **JDBC Transactions:** Agent assignment, order status completion, and deletion execute safely inside SQL transactions using `PreparedStatement`.

## Manual Commands (PowerShell)

```powershell
$env:DB_PASSWORD="your_mysql_password"
javac -cp "lib/*" -d out src/DBConnection.java src/JsonUtil.java src/AppServer.java
java -cp "out;lib/*" AppServer
```
