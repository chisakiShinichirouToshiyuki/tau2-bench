# Evidence: task_005, identity verification never fails

This folder is evidence for the PR that defines when identity verification has failed in
`data/tau2/domains/banking_knowledge/prompts/components/additional_instructions.md`.
It is not part of the proposed change and lives only on this fork.

Predicate names are in Japanese, as in the accompanying blog post. Glossary:

| predicate | meaning |
|---|---|
| `記録(本人確認, db)` | the verification reads the users row `db` |
| `自己申告(本人確認, S)` | `S` is one declaration (everything the customer says in one turn) |
| `項目一致(S, K)` | declaration `S` and the row have the same value for item `K` (email, phone, date of birth, address) |
| `申告一致(X, S)` / `申告不一致(X, S)` | declaration `S` matches on 2 or more items / does not |
| `成功(X)` | verified (policy line 44) |
| `失敗(X)` | verification has failed; no rule in `official.pl`, one rule in `fixed.pl` |
| `引き継ぐ(X, 人の担当)` | the transfer to a human agent (gold action 005_0) |

The email and phone values are masked; only their equalities matter.

## Run

```
./queries.sh        # needs swipl; writes what outputs.txt holds
lean VerificationFailure.lean   # Lean 4 v4.22.0, no imports; output in lean.log
```

- `official.pl`: the current policy. `失敗/1` cannot be written from any sentence.
- `fixed.pl`: adds one rule from the proposed paragraphs (3 failed attempts).
- `VerificationFailure.lean`: the same claim in general form. `official_never_failed`
  (no rows, declarations or agent judgements make the current rules derive a failure),
  `official_transfer_iff` (the transfer is derived only when the agent itself asserts both
  "cannot be resolved" and "cannot verify you"), `fixed_failed_iff` (with the fix, failure
  holds from the third failed attempt on). No `sorry`; axioms: `propext` only.

The comments in the Lean file name files of the working branch it was written in (for example the Prolog sources it was generated from). Those files are not in this folder; the Lean file builds on its own.
