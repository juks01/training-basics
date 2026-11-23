
-- Adding one row to table 'contacts'
-- Syntax: INSERT INTO your_table_name (list of columns)
--          VALUES (values for selected columns)

INSERT INTO contacts (
	-- contact_id     Not needed, because it increments automatically
	first_name,
	last_name,
	email,
	phone
    )
    VALUES (
        'John',
        'Doe',
        'john.doe@mail.com',
        '012 345 6780'
    );



-- Adding multiple rows to table 'contacts'
-- Syntax: INSERT INTO your_table_name (list of columns)
--          VALUES
--                 (values for selected columns),
--                 (values for selected columns)
-- Lets compress columns and values for syntax to be more clear:

INSERT INTO contacts (first_name, last_name, email, phone)
    VALUES
        ('Jone', 'Doe', 'jone.doe@mail.com', '012 123 4567'),
        ('James', 'Bond', 'james.bond@mail.com', '034 123 9876');


