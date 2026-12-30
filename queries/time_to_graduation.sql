-- How long does a token take to graduate?
-- Join launches to graduations on the token address (mint).
SELECT c.symbol,
       left(c.mint, 8)             AS mint,
       g.timestamp - c.timestamp   AS seconds_to_graduate,
       c.sig = g.sig               AS same_transaction
FROM 'tables/create-event.parquet'   AS c
JOIN 'tables/complete-event.parquet' AS g USING (mint)
ORDER BY c.timestamp, mint;
