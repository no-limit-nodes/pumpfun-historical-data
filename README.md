<h1 align="center">Pump.fun Historical Data: Launches, Trades and Graduations in Parquet</h1>

<p align="center">
  <b>Download a free sample of pump.fun historical data and query it with DuckDB in two commands.</b><br>
  <sub>Seven tested recipes for backtesting: trade prices, bonding-curve progress, launch buyers, graduations and PumpSwap migrations. Data from <a href="https://nolimitnodes.com/products/historic-pump-fun">NoLimitNodes</a>.</sub>
</p>

<p align="center">
  <a href="./LICENSE"><img alt="MIT License" src="https://img.shields.io/badge/license-MIT-lightgrey?style=flat-square"></a>
  <a href="#quickstart"><img alt="Python" src="https://img.shields.io/badge/language-Python-3776AB?style=flat-square"></a>
  <a href="./queries/"><img alt="DuckDB" src="https://img.shields.io/badge/query-DuckDB-FFF000?style=flat-square"></a>
  <a href="./SCHEMA.md"><img alt="59 tables" src="https://img.shields.io/badge/tables-59-green?style=flat-square"></a>
  <a href="https://nolimitnodes.com/products/historic-pump-fun"><img alt="Powered by NoLimitNodes" src="https://img.shields.io/badge/powered%20by-NoLimitNodes-FBDE00?style=flat-square&labelColor=000000"></a>
  <a href="https://solana.com"><img alt="Solana" src="https://img.shields.io/badge/chain-Solana-9945FF?style=flat-square"></a>
</p>

<p align="center">
  <a href="#quickstart">Quickstart</a> ·
  <a href="#what-is-in-the-data">Tables</a> ·
  <a href="#recipes">Recipes</a> ·
  <a href="#checks-before-you-trust-a-backtest">Checks</a> ·
  <a href="#get-the-full-history">Full history</a> ·
  <a href="#faq">FAQ</a>
</p>

---

> [!NOTE]
> This is an independent project, not affiliated with pump.fun. Nothing here is financial advice.

## Where to get pump.fun historical data

NoLimitNodes publishes decoded pump.fun history as Parquet files: every token launch, every bonding-curve trade, every graduation and every move to PumpSwap. A free sample with up to 100 real rows from each of the 59 tables is public and needs no account. This repository downloads that sample, checks it, and runs ready-made queries on it.

## Quickstart

You need Python 3.9 or newer.

```sh
git clone https://github.com/no-limit-nodes/pumpfun-historical-data.git
cd pumpfun-historical-data
pip install -r requirements.txt   # installs duckdb
python download_sample.py         # 1.8 MB, verified against SHA-256 checksums
python run.py                     # runs every recipe
```

Run one recipe by name, or point the runner at your own files:

```sh
python run.py trade_price
python run.py --data /path/to/export   # a folder that contains tables/*.parquet
```

## What is in the data

The dataset has 59 tables and 1,055 typed columns. Tables named `*-event` are program events, and the rest are instructions with their arguments and accounts. Most backtests need only these five:

| Table | One row is | Key columns |
| --- | --- | --- |
| `create-event` | A token launch | `mint`, `name`, `symbol`, `uri`, `creator`, `bonding_curve`, starting reserves |
| `trade-event` | A buy or sell on the bonding curve | `mint`, `user`, `is_buy`, `sol_amount`, `token_amount`, reserves after the trade, fees |
| `complete-event` | A graduation: the curve is filled | `mint`, `bonding_curve`, `user` |
| `complete-pump-amm-migration-event` | The move to PumpSwap | `mint`, `pool`, `sol_amount`, `mint_amount`, `pool_migration_fee` |
| `collect-creator-fee-event` | A creator collecting fees | creator and amount |

Every table starts with the same position columns: `ts` (block time), `slot`, `tx_index`, `ix_path` and `sig` (the transaction signature). Amounts are raw on-chain integers: divide SOL amounts by 1e9 and token amounts by 1e6.

The full column list for all 59 tables is in [SCHEMA.md](./SCHEMA.md).

## Recipes

Each recipe is one SQL file in [`queries/`](./queries/). They read `tables/<name>.parquet`, so they work on the free sample and on a full export without changes.

| Recipe | Question it answers |
| --- | --- |
| [`trade_price`](./queries/trade_price.sql) | What was the price and market cap, in SOL, at each trade? |
| [`curve_progress`](./queries/curve_progress.sql) | How far along the bonding curve is each token? |
| [`buy_sell_flow`](./queries/buy_sell_flow.sql) | How much SOL went in and out of each token? |
| [`launch_buys`](./queries/launch_buys.sql) | Who traded in the first slots after launch, and was it the creator? |
| [`time_to_graduation`](./queries/time_to_graduation.sql) | How long did each token take to graduate? |
| [`pumpswap_migrations`](./queries/pumpswap_migrations.sql) | Which PumpSwap pool did each graduated token move to? |
| [`fees`](./queries/fees.sql) | What did traders pay in protocol, creator, cashback and buyback fees? |

### Price from the reserves

A trade row carries the curve reserves after the trade, so the price needs no extra lookup:

```sql
SELECT ts,
       left(mint, 8)  AS mint,
       ix_name        AS side,
       round(sol_amount / 1e9, 4) AS sol,
       (virtual_sol_reserves / 1e9) / (virtual_token_reserves / 1e6) AS price_sol
FROM 'tables/trade-event.parquet'
WHERE quote_mint = '11111111111111111111111111111111'
  AND mayhem_mode = 0
ORDER BY sol_amount DESC
LIMIT 3;
```

Result on sample version 2026-09-08-v4:

| ts (UTC) | mint | side | sol | price_sol |
| --- | --- | --- | --- | --- |
| 2026-09-05 13:13:40 | 3oAsVewR | sell | 2.4416 | 0.0000000836 |
| 2026-09-05 13:13:40 | 3oAsVewR | sell | 1.6061 | 0.0000000785 |
| 2026-09-05 13:13:40 | 3oAsVewR | sell | 1.2209 | 0.0000000747 |

Multiply `price_sol` by the 1 billion token supply for the market cap in SOL.

### Bonding-curve progress

A curve starts with 793,100,000 tokens for sale. Progress is the share already sold:

```sql
SELECT left(mint, 8) AS mint,
       round(arg_max(real_sol_reserves, ts) / 1e9, 3) AS sol_in_curve,
       round(100 * (1 - arg_max(real_token_reserves, ts) / 793100000000000.0), 2) AS progress_pct
FROM 'tables/trade-event.parquet'
WHERE quote_mint = '11111111111111111111111111111111'
  AND mayhem_mode = 0
GROUP BY mint
ORDER BY progress_pct DESC
LIMIT 3;
```

| mint | sol_in_curve | progress_pct |
| --- | --- | --- |
| BFa9PhPh | 45.494 | 81.53 |
| 64TSMDaD | 27.35 | 64.52 |
| 6FicFRqE | 26.613 | 63.6 |

### Launch to graduation

```sql
SELECT c.symbol,
       left(c.mint, 8)           AS mint,
       g.timestamp - c.timestamp AS seconds_to_graduate,
       c.sig = g.sig             AS same_transaction
FROM 'tables/create-event.parquet'   AS c
JOIN 'tables/complete-event.parquet' AS g USING (mint)
ORDER BY c.timestamp;
```

| symbol | mint | seconds_to_graduate | same_transaction |
| --- | --- | --- | --- |
| RST | 76P3Yj53 | 0 | true |
| TRUMPCARD | cUeYYeP9 | 0 | true |
| WOFI | ESKpmux3 | 0 | true |
| $1 | 12A7ubK9 | 0 | false |
| WOFI | 8zHUqV2P | 0 | true |

All five filled their curve in the same second they launched, and four did it inside the launch transaction. A backtest that assumes you can buy those launches would be wrong. The sample covers only a few minutes of launches, so it shows instant graduations only. Run the same query on a full month to see the slower ones.

## Checks before you trust a backtest

These come from running the recipes on real rows. Skipping them gives wrong numbers.

- **Failed transactions are kept.** Rows from transactions that failed on-chain are in the files, and no column marks them. In the free sample, `create-event` has 100 rows but only 90 different mints. Look up `sig` with a [Solana RPC](https://nolimitnodes.com/products/rpc-nodes) call before you count launches.
- **The same row can be delivered twice.** Remove repeats by comparing every column except `ts` and `r`.
- **Not every launch is quoted in SOL.** `quote_mint` is `11111111111111111111111111111111` for SOL. Some launches in the sample use USDC (`EPjFWdd5AufqSSqeM2qN1xzybapC8G4wEGGkZwyTDt1v`) and start with different reserves. Filter on `quote_mint` before you add up `sol_amount`.
- **Mayhem-mode tokens need separate handling.** About half the trades in the sample have `mayhem_mode = 1`, and their curves hold far smaller SOL reserves. The price and progress recipes leave them out. Handle them separately.
- **There are no USD prices.** Trades carry SOL and token amounts as recorded on-chain. For USD, join your own SOL/USD price on the trade time.
- **Trading after graduation is another dataset.** This one ends at the move to PumpSwap. Use the `pool` address from `complete-pump-amm-migration-event` to join to PumpSwap trades.

## Get the full history

The free sample is for checking the schema and testing your queries. The paid data covers every table for the latest period you choose.

| Period | Price |
| --- | --- |
| Latest month | $200 |
| Last 6 months | $840 |
| Last 12 months | $1,200 |

It is one payment in USDC or SOL from a Solana wallet, and nothing renews. Files are Parquet, split by date, with a manifest and a SHA-256 checksum for each file. Confirm the dates and coverage on the product page before you pay: [Pump.fun historical data](https://nolimitnodes.com/products/historic-pump-fun).

Need the data as it happens instead? See the [live Pump.fun stream](https://nolimitnodes.com/products/pumpfun-data). For other Solana programs, see [Solana trading datasets](https://nolimitnodes.com/products/trading-datasets).

## FAQ

**Where can I download pump.fun historical data for free?**
Run `python download_sample.py`. It fetches the free sample ZIP from NoLimitNodes, which has up to 100 real rows from each of the 59 pump.fun tables. No account or API key is needed.

**What format is the data in?**
Parquet. It opens in DuckDB, pandas, Polars, Spark and ClickHouse without conversion.

**How do I calculate a pump.fun token price from historical data?**
Divide `virtual_sol_reserves / 1e9` by `virtual_token_reserves / 1e6` on any `trade-event` row. That is the price in SOL after that trade. See [`trade_price.sql`](./queries/trade_price.sql).

**How do I find when a pump.fun token graduated?**
Look up its `mint` in `complete-event`. The `ts` column is the graduation time. The matching row in `complete-pump-amm-migration-event` has the PumpSwap pool address.

**Can I get data older than 12 months?**
The checkout sells up to the last 12 months. For an older period, ask the NoLimitNodes sales team before you buy.

**Can I use these queries on my own files?**
Yes. Pass `--data` with any folder that contains `tables/*.parquet` in the same schema.

## License

The code in this repository is under the [MIT License](./LICENSE). The sample data is downloaded from nolimitnodes.com and is covered by the [NoLimitNodes terms](https://nolimitnodes.com/terms).

## Related repositories

More open-source tools from NoLimitNodes:

- [pumpfun-api](https://github.com/no-limit-nodes/pumpfun-api): Self-hosted pump.fun API for price, bonding curve, trades and launches
- [pumpfun-sniper-bot](https://github.com/no-limit-nodes/pumpfun-sniper-bot): Open-source pump.fun sniper bot with paper trading by default
- [pumpfun-telegram-alert-bot](https://github.com/no-limit-nodes/pumpfun-telegram-alert-bot): Pump.fun launch, graduation and whale alerts to Telegram or Discord
- [dexscreener-api-alternative](https://github.com/no-limit-nodes/dexscreener-api-alternative): Self-hosted token price, liquidity and pool API for Solana
- [solana-token-risk-scanner](https://github.com/no-limit-nodes/solana-token-risk-scanner): Check mint authority, freeze authority and risky Token-2022 extensions
- [hyperliquid-historical-data](https://github.com/no-limit-nodes/hyperliquid-historical-data): Hyperliquid historical data sample with DuckDB backtesting recipes
- [nolimitnodes-solana-data-examples](https://github.com/no-limit-nodes/nolimitnodes-solana-data-examples): DuckDB and Python examples for Solana swap and block datasets
- [solana-block-archive-verifier](https://github.com/no-limit-nodes/solana-block-archive-verifier): Verify a Solana block archive against SHA-256 manifests

See [all NoLimitNodes repositories](https://github.com/no-limit-nodes).
