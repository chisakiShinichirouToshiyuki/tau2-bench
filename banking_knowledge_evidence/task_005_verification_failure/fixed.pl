:- consult(official).
% rule: failed after 3 failed attempts (not in the current policy; proposed)
% A declaration that does not match on 2 items is a failed attempt. 3 failed attempts: verification has failed.
failed(X) :- aggregate_all(count, declaration_mismatch(X, _), F), F >= 3.
