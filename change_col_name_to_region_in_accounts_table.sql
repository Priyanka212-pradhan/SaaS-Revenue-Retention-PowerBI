--Rename col to region

EXEC sp_rename 'Accounts.country', 'region', 'COLUMN';