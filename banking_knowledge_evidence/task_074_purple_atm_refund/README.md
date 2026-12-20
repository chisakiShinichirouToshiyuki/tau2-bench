# Evidence: task_074, the gold Purple credit includes a refund no document grants

Evidence for the PR that sets the gold credit of task_074 (action 074_9) to $24.50.
It is not part of the proposed change and lives only on this fork. Amounts are in cents.

| predicate | meaning |
|---|---|
| `withdrawal(statement_2025_11, T)` | `T` is a withdrawal on the November statement of the Purple Account |
| `atm(T, B)` / `atm_kind(B, K)` | the ATM of `T`; its kind: `own_bank` (Rho-Bank), `other_bank` (domestic), `foreign` |
| `fee_label(T, N)` / `fee_amount(T, C)` | the fee row's label and amount |
| `scheduled_fee(K, R)` | the fee schedule: own_bank 0, other_bank 250, foreign 0 (purple_account_012, 001) |
| `refund_amount(T, A)` | the refund for `T`: the fee charged above the schedule (general_017:18) |
| `refund_subtotal` / `refund_total` | the subtotal, and the total capped at 3000 (purple_account_004:5) |
| `matches_gold(M)` | the total equals the gold credit |

`w1` is the 11/11 withdrawal at Bank of America, Lakewood; `w2` the 11/03 withdrawal at Rho-Bank, Aurora.

## Run

```
./queries.sh                    # needs swipl; prints what outputs.txt holds
lean Task074PurpleRebate.lean   # Lean 4 v4.22.0, no imports; output in lean.log
```

- `atm_official.pl`: gold 2700. The rules give 2450, so the gold is not derived.
- `atm_fixed.pl`: gold 2450. Derived.
- `atm_gold_reading.pl`: adds the one rule that reproduces 2700 (other-bank ATM fees are
  refunded too). No sentence of the knowledge base supports it.
- `Task074PurpleRebate.lean`: `official_gold_not_derivable`, `fixed_gold_derivable`,
  `gold_reading_reaches_2700`. No `sorry`; axioms: `propext` only.
  Its comments name files of the branch it was first written in (`kb.pl`, `edb.pl`, `mk.py`);
  those files are not here. The Lean file builds on its own.
