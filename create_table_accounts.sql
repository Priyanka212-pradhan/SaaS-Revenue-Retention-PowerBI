CREATE TABLE Accounts (
	account_id VARCHAR(50) PRIMARY KEY,
	account_name VARCHAR(100),
	industry VARCHAR(50),
	region VARCHAR(50),
	plan_tier VARCHAR(20),
	seats INT,
	is_trial_account INT,
	email VARCHAR(100)

);