# Project: Data Digger — MySQL Script Overview

This Markdown note explains the **Data Digger** MySQL script in the same plain `.md` code-block style as your previous message, without creating a file.

## Objective
The script implements a relational e-commerce database (`DataDigger`) using MySQL, covering primary keys, foreign keys, CRUD operations, filtering, date ranges, and aggregate functions[span_0](start_span)[span_0](end_span)[span_1](start_span)[span_1](end_span)[span_2](start_span)[span_2](end_span). All numeric and currency fields (`TotalAmount`, `Price`, `Stock`, `Quantity`, `SubTotal`) use `INT` instead of `DECIMAL`.

## Tables & Relationships
- **Customers**: Stores `CustomerID` (PK, `AUTO_INCREMENT`), `Name`, `Email` (`UNIQUE`), and `Address`[span_3](start_span)[span_3](end_span).
- **Orders**: Stores `OrderID` (PK, `AUTO_INCREMENT`), `CustomerID` (FK -> `Customers.CustomerID`), `OrderDate`, and `TotalAmount`[span_4](start_span)[span_4](end_span)[span_5](start_span)[span_5](end_span).
- **Products**: Stores `ProductID` (PK, `AUTO_INCREMENT`), `ProductName`, `Price`, and `Stock`[span_6](start_span)[span_6](end_span).
- **OrderDetails**: Stores `OrderDetailID` (PK, `AUTO_INCREMENT`), `OrderID` (FK -> `Orders.OrderID`), `ProductID` (FK -> `Products.ProductID`), `Quantity`, and `SubTotal`[span_7](start_span)[span_7](end_span).
- Foreign keys use `ON UPDATE CASCADE` and `ON DELETE CASCADE` so child records stay aligned when parent rows change or are removed.

## Queries Covered
- **Customers**: Inserts 5 sample rows (including two `'Alice'` records), selects all rows, updates an address, filters by `Name = 'Alice'`, and deletes by `CustomerID`[span_8](start_span)[span_8](end_span).
- **Orders**: Inserts 5 sample rows using relative dates, filters by `CustomerID`, updates `TotalAmount`, selects orders from the last 30 days (`CURDATE() - INTERVAL 30 DAY`), computes `MAX()`, `MIN()`, and `AVG()`, and deletes by `OrderID`[span_9](start_span)[span_9](end_span).
- **Products**: Inserts 5 sample products, sorts descending by `Price`, updates a product's price, filters `Price BETWEEN 500 AND 2000`, checks `MAX()`/`MIN()` prices, and deletes out-of-stock items (`Stock = 0`)[span_10](start_span)[span_10](end_span).
- **OrderDetails**: Inserts 5 line items, fetches details for one order, calculates total revenue with `SUM(SubTotal)`, lists the top 3 ordered products by `SUM(Quantity)`, and counts sales for a product with `COUNT(*)`[span_11](start_span)[span_11](end_span).

## Notes for Execution
- Run sections in order (`Customers` -> `Orders` -> `Products` -> `OrderDetails`) so foreign keys resolve cleanly[span_12](start_span)[span_12](end_span)[span_13](start_span)[span_13](end_span)[span_14](start_span)[span_14](end_span).
- Because `DELETE` statements run at the end of the script, re-check `ID` values if you run queries one by one in MySQL Workbench or the CLI.
-
