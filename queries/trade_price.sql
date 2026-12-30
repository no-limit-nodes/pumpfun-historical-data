-- Price of every bonding-curve trade, in SOL.
-- The trade row carries the curve reserves after the trade, so no extra lookup is needed.
-- Pump.fun tokens have 6 decimals and SOL has 9. Total supply is 1 billion tokens.
-- Keeps SOL-quoted, standard curves only: see "Checks before you trust a backtest" in the README.
SELECT ts,
       left(mint, 8)                                               AS mint,
       ix_name                                                     AS side,
       round(sol_amount / 1e9, 4)                                  AS sol,
       round(token_amount / 1e6, 0)                                AS tokens,
       (virtual_sol_reserves / 1e9) / (virtual_token_reserves / 1e6) AS price_sol,
       round((virtual_sol_reserves / 1e9) / (virtual_token_reserves / 1e6) * 1e9, 2) AS market_cap_sol
FROM 'tables/trade-event.parquet'
WHERE quote_mint = '11111111111111111111111111111111'
  AND mayhem_mode = 0
ORDER BY sol_amount DESC, sig
LIMIT 10;
