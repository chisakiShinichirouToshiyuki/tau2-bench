#!/bin/sh
cd "$(dirname "$0")"
echo "% atm_official.pl (current gold: 2700 cents)"
./run_queries.sh atm_official.pl '払い戻し金額(取引1, A)' '払い戻し金額(取引2, A)' '払い戻し対象小計(月次明細_11月, X)' '払い戻し総計(月次明細_11月, Y)' '模範解答と合う(月次明細_11月)'
echo "% atm_fixed.pl (proposed gold: 2450 cents)"
./run_queries.sh atm_fixed.pl '模範解答と合う(月次明細_11月)'
echo "% atm_gold_reading.pl (adds the rule no sentence supports: other-bank ATM fees are refunded too)"
./run_queries.sh atm_gold_reading.pl '払い戻し金額(取引1, A)' '払い戻し総計(月次明細_11月, Y)' '模範解答と合う(月次明細_11月)'
