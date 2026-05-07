// -- SQL Phase (CORE ANALYSIS) -- //
DESCRIBE transaction ;

# --Data Cleaning-- #
// -- Check Nulls -- //
select * 
from transaction
where transaction_amount is null;

// -- Remove  duplicates -- //
select   transaction_id, count(*)
from transaction
group by  transaction_id
having count(*) > 1;

// -- Rename column- ï»¿transaction_id -- //
alter table transaction
change  tranction_id transaction_id varchar(20);

# --Data Validation-- #
// -- Invalid negative values -- //
select *
from transaction
where transaction_amount > 0;

# --Risk Analysis Queries-- #
// -- High-value transactions -- //
select * 
from transaction
where transaction_amount < 1000;

// -- Failed transactions rate -- //
select status, count(*) as count
from transaction
group by status;

// -- Transactions per customer (Fraud signal) -- //
select customer_id, count(*) as txn_count
from transaction
group by customer_id
having txn_count > 1;

// -- Location-based risk --//
Select location, count(*) as total_txn,
sum(case when status='Failed' then 1 else 0 end) as failed_txn
from transaction
group by location;


