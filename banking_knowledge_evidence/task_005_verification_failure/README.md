# Evidence: task_005, identity verification never fails

Evidence for the PR that defines when identity verification has failed in
`data/tau2/domains/banking_knowledge/prompts/components/additional_instructions.md`.
It is not part of the proposed change and lives only on this fork.

| predicate | meaning |
|---|---|
| `record(verification, db)` | the verification reads the users row `db` |
| `declaration(verification, S)` | `S` is one declaration (everything the customer says in one turn) |
| `item_match(S, K)` | declaration `S` and the row have the same value for item `K` (email, phone, date_of_birth, address) |
| `declaration_match(X, S)` / `declaration_mismatch(X, S)` | `S` matches on 2 or more items / does not |
| `verified(X)` | verified (policy line 44) |
| `failed(X)` | verification has failed: no rule in `official.pl`, one rule in `fixed.pl` |
| `transfers(X, human_agent)` | the transfer to a human agent (gold action 005_0) |

The email and phone values are masked in the Prolog files; only their equalities matter.

## Run

```
./queries.sh                    # needs swipl; prints what outputs.txt holds
lean VerificationFailure.lean   # Lean 4 v4.22.0, no imports; output in lean.log
```

- `official.pl`: the current policy. `failed/1` cannot be written from any sentence.
- `fixed.pl`: adds one rule from the proposed paragraphs (3 failed attempts).
- `VerificationFailure.lean`: the same claim in general form. `official_never_failed`
  (no rows, declarations or agent judgements make the current rules derive a failure),
  `official_transfer_iff` (the transfer is derived only when the agent itself asserts both
  "cannot be resolved" and "cannot verify you"), `fixed_failed_iff` (with the fix, failure
  holds from the third failed attempt on). No `sorry`; axioms: `propext` only.
  Its comments name files of the branch it was first written in (`edb.pl`, `case_tool.py`);
  those files are not here. The Lean file builds on its own.
