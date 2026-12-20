#!/bin/sh
cd "$(dirname "$0")"
echo "% official.pl (current policy)"
./run_queries.sh official.pl 'declaration_mismatch(verification, S)' 'verified(verification)' 'failed(verification)' 'transfers(verification, human_agent)' 'item_match(declaration_1, K)' '(declaration(verification, S), item_match(S, phone))'
echo "% fixed.pl (with the proposed paragraphs)"
./run_queries.sh fixed.pl 'failed(verification)' 'transfers(verification, human_agent)'
