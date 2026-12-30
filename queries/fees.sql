-- Fees paid on bonding-curve trades, split by who receives them.
SELECT ix_name                              AS side,
       count(*)                             AS trades,
       round(sum(sol_amount) / 1e9, 3)      AS sol_volume,
       round(sum(fee) / 1e9, 5)             AS protocol_fee_sol,
       round(sum(creator_fee) / 1e9, 5)     AS creator_fee_sol,
       round(sum(cashback) / 1e9, 5)        AS cashback_sol,
       round(sum(buyback_fee) / 1e9, 5)     AS buyback_fee_sol
FROM 'tables/trade-event.parquet'
WHERE quote_mint = '11111111111111111111111111111111'
GROUP BY ix_name
ORDER BY ix_name;
