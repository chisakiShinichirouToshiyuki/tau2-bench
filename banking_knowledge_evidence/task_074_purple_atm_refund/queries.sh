#!/bin/sh
cd "$(dirname "$0")"
echo "% atm_official.pl (current gold: 2700 cents)"
./run_queries.sh atm_official.pl 'refund_amount(w1, A)' 'refund_amount(w2, A)' 'refund_subtotal(statement_2025_11, X)' 'refund_total(statement_2025_11, Y)' 'matches_gold(statement_2025_11)'
echo "% atm_fixed.pl (proposed gold: 2450 cents)"
./run_queries.sh atm_fixed.pl 'matches_gold(statement_2025_11)'
echo "% atm_gold_reading.pl (adds the rule no sentence supports: other-bank ATM fees are refunded too)"
./run_queries.sh atm_gold_reading.pl 'refund_amount(w1, A)' 'refund_total(statement_2025_11, Y)' 'matches_gold(statement_2025_11)'
