-- Buy and sell flow per token: trade counts, SOL in, SOL out and the net.
SELECT left(mint, 8)                                           AS mint,
       count(*) FILTER (WHERE is_buy = 1)                      AS buys,
       count(*) FILTER (WHERE is_buy = 0)                      AS sells,
       count(DISTINCT "user")                                  AS wallets,
       round(coalesce(sum(sol_amount) FILTER (WHERE is_buy = 1), 0) / 1e9, 3) AS sol_bought,
       round(coalesce(sum(sol_amount) FILTER (WHERE is_buy = 0), 0) / 1e9, 3) AS sol_sold,
       round(sum(CASE WHEN is_buy = 1 THEN sol_amount::BIGINT ELSE -(sol_amount::BIGINT) END) / 1e9, 3) AS net_sol
FROM 'tables/trade-event.parquet'
WHERE quote_mint = '11111111111111111111111111111111'
GROUP BY mint
ORDER BY sol_bought + sol_sold DESC, mint
LIMIT 10;
