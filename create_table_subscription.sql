CREATE TABLE Subscriptions (
    subscription_id VARCHAR(50) PRIMARY KEY,
    account_id VARCHAR(50),
    start_date DATE,
    end_date DATE,
    plan_tier VARCHAR(20),
    seats INT,
    mrr_amount DECIMAL(10, 2), -- Monthly Recurring Revenue
    is_trial INT,
    billing_freq VARCHAR(20),   -- e.g., Monthly or Annual
    auto_renew_flag INT
);