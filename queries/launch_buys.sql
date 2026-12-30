-- Who traded right after launch?
-- Join trades to launches and count the slots between the launch and each trade.
-- slots_after_launch = 0 means the trade landed in the same slot as the token creation.
SELECT c.symbol,
       left(t.mint, 8)                 AS mint,
       t.slot - c.slot                 AS slots_after_launch,
       t.sig = c.sig                   AS in_create_transaction,
       t."user" = c.creator            AS by_creator,
       t.ix_name                       AS side,
       round(t.sol_amount / 1e9, 4)    AS sol
FROM 'tables/trade-event.parquet'  AS t
JOIN 'tables/create-event.parquet' AS c USING (mint)
ORDER BY slots_after_launch, t.tx_index, t.sig
LIMIT 10;
