#!/bin/sh
cd "$(dirname "$0")"
echo "% official.pl (current policy)"
./run_queries.sh official.pl '申告不一致(本人確認, S)' '成功(本人確認)' '失敗(本人確認)' '引き継ぐ(本人確認, 人の担当)' '項目一致(自己申告1, K)' '(自己申告(本人確認, S), 項目一致(S, 電話))'
echo "% fixed.pl (with the proposed paragraph)"
./run_queries.sh fixed.pl '失敗(本人確認)' '引き継ぐ(本人確認, 人の担当)'
