# Evidence: task_074, the gold Purple credit includes a refund no document grants

This folder is evidence for the PR that sets the gold credit of task_074 (action 074_9) to
$24.50. It is not part of the proposed change and lives only on this fork.

Predicate names are in Japanese, as in the accompanying blog post. Amounts are in cents.

| predicate | meaning |
|---|---|
| `取引(月次明細_11月, T)` | `T` is a withdrawal on the November statement of the Purple Account |
| `窓口(T, B)` / `窓口種別(B, K)` | the ATM of `T`; its kind: `自行` (Rho-Bank), `他行` (other bank, domestic), `海外` (abroad) |
| `手数料名目(T, N)` / `手数料金額(T, C)` | the fee row's label and amount |
| `正しい手数料(K, R)` | the fee schedule: Rho-Bank 0, other bank 250, abroad 0 (purple_account_012, 001) |
| `払い戻し金額(T, A)` | the refund for `T`: fee charged above the schedule (general_017:18) |
| `払い戻し対象小計` / `払い戻し総計` | subtotal, and the total capped at 3000 (purple_account_004:5) |
| `模範解答と合う(M)` | the total equals the gold credit |

## Run

```
./queries.sh        # needs swipl; writes what outputs.txt holds
lean Task074PurpleRebate.lean   # Lean 4 v4.22.0, no imports; output in lean.log
```

- `atm_official.pl`: gold 2700. The rules give 2450, so the gold is not derived.
- `atm_fixed.pl`: gold 2450. Derived.
- `atm_gold_reading.pl`: adds the one rule that reproduces 2700 (other-bank ATM fees are
  refunded too). No sentence of the knowledge base supports it.
- `Task074PurpleRebate.lean`: `official_gold_not_derivable`, `fixed_gold_derivable`,
  `gold_reading_reaches_2700`. No `sorry`; axioms: `propext` only.

The comments in the Lean file name files of the working branch it was written in (for example the Prolog sources it was generated from). Those files are not in this folder; the Lean file builds on its own.
