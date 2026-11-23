
-- You can comment SQL using double hyphens like this.
-- You may think TABLE as Excel sheet if it's more familiar for you.
-- contact_id, first_name and so on are column names. Like column header names in Excel.
--   But there is way more efficient data types and properties in SQL.
-- Syntax is basically: column_name data_type property1 property2 ...
-- Properties like "PRIMARY KEY" whitch is also automatically UNIQUE and NOT NULL.
-- UNIQUE means there can be only one row with that value in the whole table.
--   Like only one contact can have same email or phone number with any other contact. Obviously...
-- Defining NOT NULL means every row always have to have some value in those columns.

CREATE TABLE contacts (
	contact_id INTEGER PRIMARY KEY,
	first_name TEXT NOT NULL,
	last_name TEXT NOT NULL,
	email TEXT NOT NULL UNIQUE,
	phone TEXT NOT NULL UNIQUE
);
