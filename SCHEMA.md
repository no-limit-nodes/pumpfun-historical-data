# Pump.fun historical data schema

Every table and column in the [Pump.fun historical dataset](https://nolimitnodes.com/products/historic-pump-fun) from NoLimitNodes, read from free sample version 2026-09-08-v4. Types are shown as DuckDB reads them from Parquet. Regenerate with `python run.py --schema`.

Tables named `*-event` are program events. The others are instructions, with their arguments and accounts. Every table starts with the same position columns: `ts`, `slot`, `tx_index`, `ix_path` and `sig`.

### add-quote-mint

14 columns, 2 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `r` | UTINYINT |
| `program_id` | VARCHAR |
| `decoder_revision` | BLOB |
| `global` | VARCHAR |
| `authority` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `remaining` | VARCHAR |
| `quote_mint` | VARCHAR |

### admin-set-creator-event

12 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `timestamp` | BIGINT |
| `admin_set_creator_authority` | VARCHAR |
| `mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `old_creator` | VARCHAR |
| `new_creator` | VARCHAR |
| `r` | UTINYINT |

### admin-set-creator

14 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `admin_set_creator_authority` | VARCHAR |
| `global` | VARCHAR |
| `mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `creator` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### buy-exact-quote-in-v2

38 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `r` | UTINYINT |
| `program_id` | VARCHAR |
| `decoder_revision` | BLOB |
| `global` | VARCHAR |
| `base_mint` | VARCHAR |
| `quote_mint` | VARCHAR |
| `base_token_program` | VARCHAR |
| `quote_token_program` | VARCHAR |
| `associated_token_program` | VARCHAR |
| `fee_recipient` | VARCHAR |
| `associated_quote_fee_recipient` | VARCHAR |
| `buyback_fee_recipient` | VARCHAR |
| `associated_quote_buyback_fee_recipient` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `associated_base_bonding_curve` | VARCHAR |
| `associated_quote_bonding_curve` | VARCHAR |
| `user` | VARCHAR |
| `associated_base_user` | VARCHAR |
| `associated_quote_user` | VARCHAR |
| `creator_vault` | VARCHAR |
| `associated_creator_vault` | VARCHAR |
| `sharing_config` | VARCHAR |
| `global_volume_accumulator` | VARCHAR |
| `user_volume_accumulator` | VARCHAR |
| `associated_user_volume_accumulator` | VARCHAR |
| `fee_config` | VARCHAR |
| `fee_program` | VARCHAR |
| `system_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `remaining` | VARCHAR |
| `spendable_quote_in` | UBIGINT |
| `min_tokens_out` | UBIGINT |

### buy-exact-quote-in-v3

27 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `global` | VARCHAR |
| `base_mint` | VARCHAR |
| `quote_mint` | VARCHAR |
| `base_token_program` | VARCHAR |
| `quote_token_program` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `associated_base_bonding_curve` | VARCHAR |
| `associated_quote_bonding_curve` | VARCHAR |
| `user` | VARCHAR |
| `associated_base_user` | VARCHAR |
| `associated_quote_user` | VARCHAR |
| `user_volume_accumulator` | VARCHAR |
| `fee_config` | VARCHAR |
| `buyback_fee_recipient` | VARCHAR |
| `system_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `spendable_quote_in` | UBIGINT |
| `min_tokens_out` | UBIGINT |
| `partial_fill` | UTINYINT |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### buy-exact-sol-in

26 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `global` | VARCHAR |
| `fee_recipient` | VARCHAR |
| `mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `associated_bonding_curve` | VARCHAR |
| `associated_user` | VARCHAR |
| `user` | VARCHAR |
| `system_program` | VARCHAR |
| `token_program` | VARCHAR |
| `creator_vault` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `global_volume_accumulator` | VARCHAR |
| `user_volume_accumulator` | VARCHAR |
| `fee_config` | VARCHAR |
| `fee_program` | VARCHAR |
| `spendable_sol_in` | UBIGINT |
| `min_tokens_out` | UBIGINT |
| `track_volume` | UTINYINT |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### buy-v2

38 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `r` | UTINYINT |
| `program_id` | VARCHAR |
| `decoder_revision` | BLOB |
| `global` | VARCHAR |
| `base_mint` | VARCHAR |
| `quote_mint` | VARCHAR |
| `base_token_program` | VARCHAR |
| `quote_token_program` | VARCHAR |
| `associated_token_program` | VARCHAR |
| `fee_recipient` | VARCHAR |
| `associated_quote_fee_recipient` | VARCHAR |
| `buyback_fee_recipient` | VARCHAR |
| `associated_quote_buyback_fee_recipient` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `associated_base_bonding_curve` | VARCHAR |
| `associated_quote_bonding_curve` | VARCHAR |
| `user` | VARCHAR |
| `associated_base_user` | VARCHAR |
| `associated_quote_user` | VARCHAR |
| `creator_vault` | VARCHAR |
| `associated_creator_vault` | VARCHAR |
| `sharing_config` | VARCHAR |
| `global_volume_accumulator` | VARCHAR |
| `user_volume_accumulator` | VARCHAR |
| `associated_user_volume_accumulator` | VARCHAR |
| `fee_config` | VARCHAR |
| `fee_program` | VARCHAR |
| `system_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `remaining` | VARCHAR |
| `amount` | UBIGINT |
| `max_sol_cost` | UBIGINT |

### buy-v3

27 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `global` | VARCHAR |
| `base_mint` | VARCHAR |
| `quote_mint` | VARCHAR |
| `base_token_program` | VARCHAR |
| `quote_token_program` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `associated_base_bonding_curve` | VARCHAR |
| `associated_quote_bonding_curve` | VARCHAR |
| `user` | VARCHAR |
| `associated_base_user` | VARCHAR |
| `associated_quote_user` | VARCHAR |
| `user_volume_accumulator` | VARCHAR |
| `fee_config` | VARCHAR |
| `buyback_fee_recipient` | VARCHAR |
| `system_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `amount` | UBIGINT |
| `max_sol_cost` | UBIGINT |
| `partial_fill` | UTINYINT |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### buy

26 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `global` | VARCHAR |
| `fee_recipient` | VARCHAR |
| `mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `associated_bonding_curve` | VARCHAR |
| `associated_user` | VARCHAR |
| `user` | VARCHAR |
| `system_program` | VARCHAR |
| `token_program` | VARCHAR |
| `creator_vault` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `global_volume_accumulator` | VARCHAR |
| `user_volume_accumulator` | VARCHAR |
| `fee_config` | VARCHAR |
| `fee_program` | VARCHAR |
| `amount` | UBIGINT |
| `max_sol_cost` | UBIGINT |
| `track_volume` | UTINYINT |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### claim-cashback-event

11 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `user` | VARCHAR |
| `amount` | UBIGINT |
| `timestamp` | BIGINT |
| `total_claimed` | UBIGINT |
| `total_cashback_earned` | UBIGINT |
| `r` | UTINYINT |

### claim-cashback-v2

19 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `r` | UTINYINT |
| `program_id` | VARCHAR |
| `decoder_revision` | BLOB |
| `user` | VARCHAR |
| `user_volume_accumulator` | VARCHAR |
| `quote_mint` | VARCHAR |
| `quote_token_program` | VARCHAR |
| `associated_token_program` | VARCHAR |
| `associated_user_volume_accumulator` | VARCHAR |
| `associated_quote_user` | VARCHAR |
| `system_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `remaining` | VARCHAR |

### claim-cashback

12 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `user` | VARCHAR |
| `user_volume_accumulator` | VARCHAR |
| `system_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### claim-token-incentives

19 columns, 1 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `user` | VARCHAR |
| `user_ata` | VARCHAR |
| `global_volume_accumulator` | VARCHAR |
| `global_incentive_token_account` | VARCHAR |
| `user_volume_accumulator` | VARCHAR |
| `mint` | VARCHAR |
| `token_program` | VARCHAR |
| `system_program` | VARCHAR |
| `associated_token_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `payer` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### close-user-volume-accumulator-event

12 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `user` | VARCHAR |
| `timestamp` | BIGINT |
| `total_unclaimed_tokens` | UBIGINT |
| `total_claimed_tokens` | UBIGINT |
| `current_sol_volume` | UBIGINT |
| `last_update_timestamp` | BIGINT |
| `r` | UTINYINT |

### close-user-volume-accumulator

11 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `user` | VARCHAR |
| `user_volume_accumulator` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### collect-creator-fee-event

9 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `timestamp` | BIGINT |
| `creator` | VARCHAR |
| `creator_fee` | UBIGINT |
| `r` | UTINYINT |

### collect-creator-fee-v2

17 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `creator` | VARCHAR |
| `creator_token_account` | VARCHAR |
| `creator_vault` | VARCHAR |
| `creator_vault_token_account` | VARCHAR |
| `quote_mint` | VARCHAR |
| `quote_token_program` | VARCHAR |
| `associated_token_program` | VARCHAR |
| `system_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### collect-creator-fee

12 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `creator` | VARCHAR |
| `creator_vault` | VARCHAR |
| `system_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### complete-event

11 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `user` | VARCHAR |
| `mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `timestamp` | BIGINT |
| `quote_mint` | VARCHAR |
| `r` | UTINYINT |

### complete-pump-amm-migration-event

14 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `user` | VARCHAR |
| `mint` | VARCHAR |
| `mint_amount` | UBIGINT |
| `sol_amount` | UBIGINT |
| `pool_migration_fee` | UBIGINT |
| `bonding_curve` | VARCHAR |
| `timestamp` | BIGINT |
| `pool` | VARCHAR |
| `r` | UTINYINT |

### cpi-event

12 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `r` | UTINYINT |
| `program_id` | VARCHAR |
| `decoder_revision` | BLOB |
| `program` | VARCHAR |
| `event_authority` | VARCHAR |
| `remaining` | VARCHAR |
| `data` | VARCHAR |

### create-event

23 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `name` | VARCHAR |
| `symbol` | VARCHAR |
| `uri` | VARCHAR |
| `mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `user` | VARCHAR |
| `creator` | VARCHAR |
| `timestamp` | BIGINT |
| `virtual_token_reserves` | UBIGINT |
| `virtual_sol_reserves` | UBIGINT |
| `real_token_reserves` | UBIGINT |
| `token_total_supply` | UBIGINT |
| `token_program` | VARCHAR |
| `is_mayhem_mode` | UTINYINT |
| `is_cashback_enabled` | UTINYINT |
| `quote_mint` | VARCHAR |
| `virtual_quote_reserves` | UBIGINT |
| `r` | UTINYINT |

### create-v2

29 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `mint` | VARCHAR |
| `mint_authority` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `associated_bonding_curve` | VARCHAR |
| `global` | VARCHAR |
| `user` | VARCHAR |
| `system_program` | VARCHAR |
| `token_program` | VARCHAR |
| `associated_token_program` | VARCHAR |
| `mayhem_program_id` | VARCHAR |
| `global_params` | VARCHAR |
| `sol_vault` | VARCHAR |
| `mayhem_state` | VARCHAR |
| `mayhem_token_vault` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `name` | VARCHAR |
| `symbol` | VARCHAR |
| `uri` | VARCHAR |
| `creator` | VARCHAR |
| `is_mayhem_mode` | UTINYINT |
| `is_cashback_enabled` | UTINYINT |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### create

25 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `mint` | VARCHAR |
| `mint_authority` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `associated_bonding_curve` | VARCHAR |
| `global` | VARCHAR |
| `mpl_token_metadata` | VARCHAR |
| `metadata` | VARCHAR |
| `user` | VARCHAR |
| `system_program` | VARCHAR |
| `token_program` | VARCHAR |
| `associated_token_program` | VARCHAR |
| `rent` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `name` | VARCHAR |
| `symbol` | VARCHAR |
| `uri` | VARCHAR |
| `creator` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### distribute-creator-fees-event

13 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `timestamp` | BIGINT |
| `mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `sharing_config` | VARCHAR |
| `admin` | VARCHAR |
| `shareholders` | VARCHAR |
| `distributed` | UBIGINT |
| `r` | UTINYINT |

### distribute-creator-fees-v2

20 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `payer` | VARCHAR |
| `mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `sharing_config` | VARCHAR |
| `creator_vault` | VARCHAR |
| `system_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `creator_vault_quote_token_account` | VARCHAR |
| `quote_mint` | VARCHAR |
| `quote_token_program` | VARCHAR |
| `associated_token_program` | VARCHAR |
| `initialize_ata` | UTINYINT |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### distribute-creator-fees

14 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `sharing_config` | VARCHAR |
| `creator_vault` | VARCHAR |
| `system_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### distribute-fee-to-holders-event

11 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `timestamp` | BIGINT |
| `mint` | VARCHAR |
| `quote_mint` | VARCHAR |
| `recipients` | UBIGINT |
| `total` | UBIGINT |
| `r` | UTINYINT |

### distribute-fee-to-holders

19 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `global` | VARCHAR |
| `holder_reward_claim_authority` | VARCHAR |
| `mint` | VARCHAR |
| `holder_rewards` | VARCHAR |
| `holder_rewards_token_account` | VARCHAR |
| `quote_mint` | VARCHAR |
| `quote_token_program` | VARCHAR |
| `associated_token_program` | VARCHAR |
| `system_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `amounts` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### extend-account-event

11 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `account` | VARCHAR |
| `user` | VARCHAR |
| `current_size` | UBIGINT |
| `new_size` | UBIGINT |
| `timestamp` | BIGINT |
| `r` | UTINYINT |

### extend-account

12 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `account` | VARCHAR |
| `user` | VARCHAR |
| `system_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### get-minimum-distributable-fee

11 columns, 1 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `sharing_config` | VARCHAR |
| `creator_vault` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### init-user-volume-accumulator-event

9 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `payer` | VARCHAR |
| `user` | VARCHAR |
| `timestamp` | BIGINT |
| `r` | UTINYINT |

### init-user-volume-accumulator

13 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `payer` | VARCHAR |
| `user` | VARCHAR |
| `user_volume_accumulator` | VARCHAR |
| `system_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### initialize

10 columns, 1 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `global` | VARCHAR |
| `user` | VARCHAR |
| `system_program` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### migrate-bonding-curve-creator-event

12 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `timestamp` | BIGINT |
| `mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `sharing_config` | VARCHAR |
| `old_creator` | VARCHAR |
| `new_creator` | VARCHAR |
| `r` | UTINYINT |

### migrate-bonding-curve-creator

12 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `sharing_config` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### migrate-v2

36 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `r` | UTINYINT |
| `program_id` | VARCHAR |
| `decoder_revision` | BLOB |
| `global` | VARCHAR |
| `withdraw_authority` | VARCHAR |
| `base_mint` | VARCHAR |
| `quote_mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `associated_base_bonding_curve` | VARCHAR |
| `associated_quote_bonding_curve` | VARCHAR |
| `user` | VARCHAR |
| `system_program` | VARCHAR |
| `pump_amm` | VARCHAR |
| `pool` | VARCHAR |
| `pool_authority` | VARCHAR |
| `pool_authority_mint_account` | VARCHAR |
| `pool_authority_quote_account` | VARCHAR |
| `amm_global_config` | VARCHAR |
| `lp_mint` | VARCHAR |
| `user_pool_token_account` | VARCHAR |
| `pool_base_token_account` | VARCHAR |
| `pool_quote_token_account` | VARCHAR |
| `base_token_program` | VARCHAR |
| `quote_token_program` | VARCHAR |
| `token2022_program` | VARCHAR |
| `associated_token_program` | VARCHAR |
| `pump_amm_event_authority` | VARCHAR |
| `rent` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `remaining` | VARCHAR |

### migrate

32 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `global` | VARCHAR |
| `withdraw_authority` | VARCHAR |
| `mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `associated_bonding_curve` | VARCHAR |
| `user` | VARCHAR |
| `system_program` | VARCHAR |
| `token_program` | VARCHAR |
| `pump_amm` | VARCHAR |
| `pool` | VARCHAR |
| `pool_authority` | VARCHAR |
| `pool_authority_mint_account` | VARCHAR |
| `pool_authority_wsol_account` | VARCHAR |
| `amm_global_config` | VARCHAR |
| `wsol_mint` | VARCHAR |
| `lp_mint` | VARCHAR |
| `user_pool_token_account` | VARCHAR |
| `pool_base_token_account` | VARCHAR |
| `pool_quote_token_account` | VARCHAR |
| `token2022_program` | VARCHAR |
| `associated_token_program` | VARCHAR |
| `pump_amm_event_authority` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |
| `rent` | VARCHAR |

### multi-hop-curve-swap

22 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `global` | VARCHAR |
| `fee_config` | VARCHAR |
| `pump_amm_global_config` | VARCHAR |
| `user` | VARCHAR |
| `source_authority` | VARCHAR |
| `source` | VARCHAR |
| `destination` | VARCHAR |
| `buyback_fee_recipient` | VARCHAR |
| `token_program` | VARCHAR |
| `token2022_program` | VARCHAR |
| `system_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `amount_in` | UBIGINT |
| `hop_fees` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### post-complete-buy-event

22 columns, 5 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `user` | VARCHAR |
| `mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `quote_mint` | VARCHAR |
| `timestamp` | BIGINT |
| `base_out` | UBIGINT |
| `quote_in` | UBIGINT |
| `fee_basis_points` | UBIGINT |
| `fee` | UBIGINT |
| `creator_fee_basis_points` | UBIGINT |
| `creator_fee` | UBIGINT |
| `buyback_fee` | UBIGINT |
| `pool_base_reserves_before` | UBIGINT |
| `pool_quote_reserves_before` | UBIGINT |
| `pool_base_reserves_after` | UBIGINT |
| `pool_quote_reserves_after` | UBIGINT |
| `r` | UTINYINT |

### remove-quote-mint

14 columns, 2 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `r` | UTINYINT |
| `program_id` | VARCHAR |
| `decoder_revision` | BLOB |
| `global` | VARCHAR |
| `authority` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `remaining` | VARCHAR |
| `quote_mint` | VARCHAR |

### sell-v2

37 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `r` | UTINYINT |
| `program_id` | VARCHAR |
| `decoder_revision` | BLOB |
| `global` | VARCHAR |
| `base_mint` | VARCHAR |
| `quote_mint` | VARCHAR |
| `base_token_program` | VARCHAR |
| `quote_token_program` | VARCHAR |
| `associated_token_program` | VARCHAR |
| `fee_recipient` | VARCHAR |
| `associated_quote_fee_recipient` | VARCHAR |
| `buyback_fee_recipient` | VARCHAR |
| `associated_quote_buyback_fee_recipient` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `associated_base_bonding_curve` | VARCHAR |
| `associated_quote_bonding_curve` | VARCHAR |
| `user` | VARCHAR |
| `associated_base_user` | VARCHAR |
| `associated_quote_user` | VARCHAR |
| `creator_vault` | VARCHAR |
| `associated_creator_vault` | VARCHAR |
| `sharing_config` | VARCHAR |
| `user_volume_accumulator` | VARCHAR |
| `associated_user_volume_accumulator` | VARCHAR |
| `fee_config` | VARCHAR |
| `fee_program` | VARCHAR |
| `system_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `remaining` | VARCHAR |
| `amount` | UBIGINT |
| `min_sol_output` | UBIGINT |

### sell-v3

26 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `global` | VARCHAR |
| `base_mint` | VARCHAR |
| `quote_mint` | VARCHAR |
| `base_token_program` | VARCHAR |
| `quote_token_program` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `associated_base_bonding_curve` | VARCHAR |
| `associated_quote_bonding_curve` | VARCHAR |
| `user` | VARCHAR |
| `associated_base_user` | VARCHAR |
| `associated_quote_user` | VARCHAR |
| `user_volume_accumulator` | VARCHAR |
| `fee_config` | VARCHAR |
| `buyback_fee_recipient` | VARCHAR |
| `system_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `amount` | UBIGINT |
| `min_sol_output` | UBIGINT |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### sell

23 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `global` | VARCHAR |
| `fee_recipient` | VARCHAR |
| `mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `associated_bonding_curve` | VARCHAR |
| `associated_user` | VARCHAR |
| `user` | VARCHAR |
| `system_program` | VARCHAR |
| `creator_vault` | VARCHAR |
| `token_program` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `fee_config` | VARCHAR |
| `fee_program` | VARCHAR |
| `amount` | UBIGINT |
| `min_sol_output` | UBIGINT |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### set-creator

15 columns, 19 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `set_creator_authority` | VARCHAR |
| `global` | VARCHAR |
| `mint` | VARCHAR |
| `metadata` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `creator` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### set-metaplex-creator

12 columns, 5 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `mint` | VARCHAR |
| `metadata` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### set-quote-control-mint-reserves-event

12 columns, 69 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `quote_control` | VARCHAR |
| `authority` | VARCHAR |
| `quote_mint` | VARCHAR |
| `old_initial_virtual_quote_reserves` | UBIGINT |
| `new_initial_virtual_quote_reserves` | UBIGINT |
| `timestamp` | BIGINT |
| `r` | UTINYINT |

### set-quote-control-mint-reserves

14 columns, 69 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `authority` | VARCHAR |
| `global` | VARCHAR |
| `quote_control` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `quote_mint` | VARCHAR |
| `initial_virtual_quote_reserves` | UBIGINT |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### set-reserved-fee-recipients

12 columns, 2 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `global` | VARCHAR |
| `authority` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `whitelist_pda` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### set-virtual-quote-reserves

14 columns, 19 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `r` | UTINYINT |
| `program_id` | VARCHAR |
| `decoder_revision` | BLOB |
| `global` | VARCHAR |
| `authority` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `remaining` | VARCHAR |
| `initial_virtual_quote_reserves` | UBIGINT |

### sweep-bonding-curve-fee-event

13 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `timestamp` | BIGINT |
| `mint` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `quote_mint` | VARCHAR |
| `recipient` | VARCHAR |
| `amount` | UBIGINT |
| `bucket` | UTINYINT |
| `r` | UTINYINT |

### sweep-creator-fee

20 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `payer` | VARCHAR |
| `global` | VARCHAR |
| `base_mint` | VARCHAR |
| `quote_mint` | VARCHAR |
| `quote_token_program` | VARCHAR |
| `associated_token_program` | VARCHAR |
| `system_program` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `associated_quote_bonding_curve` | VARCHAR |
| `recipient` | VARCHAR |
| `associated_quote_recipient` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### sweep-protocol-fee

20 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `payer` | VARCHAR |
| `global` | VARCHAR |
| `base_mint` | VARCHAR |
| `quote_mint` | VARCHAR |
| `quote_token_program` | VARCHAR |
| `associated_token_program` | VARCHAR |
| `system_program` | VARCHAR |
| `bonding_curve` | VARCHAR |
| `associated_quote_bonding_curve` | VARCHAR |
| `recipient` | VARCHAR |
| `associated_quote_recipient` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### sync-user-volume-accumulator

12 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `user` | VARCHAR |
| `global_volume_accumulator` | VARCHAR |
| `user_volume_accumulator` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### toggle-cashback-enabled

12 columns, 7 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `global` | VARCHAR |
| `authority` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `enabled` | UTINYINT |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### toggle-mayhem-mode

12 columns, 6 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `global` | VARCHAR |
| `authority` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `enabled` | UTINYINT |
| `r` | UTINYINT |
| `remaining` | VARCHAR |

### trade-event

38 columns, 100 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `mint` | VARCHAR |
| `sol_amount` | UBIGINT |
| `token_amount` | UBIGINT |
| `is_buy` | UTINYINT |
| `user` | VARCHAR |
| `timestamp` | BIGINT |
| `virtual_sol_reserves` | UBIGINT |
| `virtual_token_reserves` | UBIGINT |
| `real_sol_reserves` | UBIGINT |
| `real_token_reserves` | UBIGINT |
| `fee_recipient` | VARCHAR |
| `fee_basis_points` | UBIGINT |
| `fee` | UBIGINT |
| `creator` | VARCHAR |
| `creator_fee_basis_points` | UBIGINT |
| `creator_fee` | UBIGINT |
| `track_volume` | UTINYINT |
| `total_unclaimed_tokens` | UBIGINT |
| `total_claimed_tokens` | UBIGINT |
| `current_sol_volume` | UBIGINT |
| `last_update_timestamp` | BIGINT |
| `ix_name` | VARCHAR |
| `mayhem_mode` | UTINYINT |
| `cashback_fee_basis_points` | UBIGINT |
| `cashback` | UBIGINT |
| `buyback_fee_basis_points` | UBIGINT |
| `buyback_fee` | UBIGINT |
| `shareholders` | VARCHAR |
| `quote_mint` | VARCHAR |
| `quote_amount` | UBIGINT |
| `virtual_quote_reserves` | UBIGINT |
| `real_quote_reserves` | UBIGINT |
| `r` | UTINYINT |

### update-global-authority

12 columns, 2 sample rows.

| Column | Type |
| --- | --- |
| `ts` | TIMESTAMP WITH TIME ZONE |
| `slot` | UBIGINT |
| `tx_index` | UBIGINT |
| `ix_path` | UINTEGER[] |
| `sig` | VARCHAR |
| `global` | VARCHAR |
| `authority` | VARCHAR |
| `new_authority` | VARCHAR |
| `event_authority` | VARCHAR |
| `program` | VARCHAR |
| `r` | UTINYINT |
| `remaining` | VARCHAR |
