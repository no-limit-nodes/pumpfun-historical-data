-- Bonding-curve progress after the latest trade of each token.
-- A curve starts with 793,100,000 tokens for sale (real_token_reserves in create-event).
-- Progress is the share of those tokens already sold. At 100% the token graduates.
-- Keeps SOL-quoted, standard curves only.
SELECT left(mint, 8)                                          AS mint,
       max(ts)                                                AS last_trade,
       round(arg_max(real_sol_reserves, ts) / 1e9, 3)         AS sol_in_curve,
       round(100 * (1 - arg_max(real_token_reserves, ts) / 793100000000000.0), 2) AS progress_pct
FROM 'tables/trade-event.parquet'
WHERE quote_mint = '11111111111111111111111111111111'
  AND mayhem_mode = 0
GROUP BY mint
ORDER BY progress_pct DESC, mint
LIMIT 10;
