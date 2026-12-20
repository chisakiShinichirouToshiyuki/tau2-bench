#!/bin/sh
# Usage: run_queries.sh <file.pl> '<goal>' ...   Prints every answer of each goal, or false, or the error.
f=$1; shift
for q in "$@"; do
  echo "?- $q."
  swipl -q -g "catch((findall(G,(G=($q),call(G)),L), (L==[] -> writeln(false) ; forall(member(X,L), (print(X), nl)))), E, print_message(error,E)), halt" "$f" 2>&1
done
