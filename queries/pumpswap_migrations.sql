-- Graduated tokens and the PumpSwap pool they moved to.
-- Use the pool address to join this dataset to PumpSwap trades.
SELECT ts,
       left(mint, 8)                        AS mint,
       pool,
       round(sol_amount / 1e9, 2)           AS sol_in_pool,
       round(mint_amount / 1e6, 0)          AS tokens_in_pool,
       round(pool_migration_fee / 1e9, 4)   AS migration_fee_sol
FROM 'tables/complete-pump-amm-migration-event.parquet'
ORDER BY ts, mint
LIMIT 10;
