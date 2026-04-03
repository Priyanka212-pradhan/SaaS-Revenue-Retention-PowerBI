--Update the countries to nz regions

UPDATE Accounts SET region = 'Auckland' where region In ('US', 'CA','United States', 'USA');
UPDATE Accounts SET region = 'Wellington' where region IN ('AU','IN','Australia');
UPDATE Accounts SET region = 'Christchurch' where region NOT IN ('Auckland','Wellington');

-- Check the transformation
SELECT account_id, account_name, industry, region FROM Accounts;
