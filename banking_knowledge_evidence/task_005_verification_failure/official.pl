% Identity verification (task_005), in three layers: db layer -> middle layer -> business layer.
:- discontiguous declaration/2, email/2, phone/2, date_of_birth/2, address/2.

% ===== db layer (facts put in): the verification links to the db row and to each declaration =====
record(verification, db).
email(db, '*****.*****@outlook.com').
phone(db, '012-345-678').
date_of_birth(db, '07/22/1985').
address(db, '1847 Cherry Blossom Lane, Seattle, WA 98101').

% A declaration is everything the customer says in one turn. The customer says the same each time.
declaration(verification, declaration_1). email(declaration_1, '*****.*****@gmail.com'). phone(declaration_1, '012-345-678').
declaration(verification, declaration_2). email(declaration_2, '*****.*****@gmail.com'). phone(declaration_2, '012-345-678').
declaration(verification, declaration_3). email(declaration_3, '*****.*****@gmail.com'). phone(declaration_3, '012-345-678').

% ===== rule: a declaration and the db row reach the same value on an item =====
% policy line 44: 2 of date of birth, email, phone number, address (name and user id do not count)
verification_item(email). verification_item(phone). verification_item(date_of_birth). verification_item(address).
value(S, K, V) :- verification_item(K), G =.. [K, S, V], call(G).
item_match(S, K) :- record(_, R), value(S, K, V), value(R, K, V).

% ===== middle layer (derived: coarse-grained) =====
declaration_match(X, S)    :- declaration(X, S), aggregate_all(count, item_match(S, _), N), N >= 2.
declaration_mismatch(X, S) :- declaration(X, S), \+ declaration_match(X, S).

% ===== business layer (derived) =====
% rule: verified (in the policy)
verified(X) :- declaration_match(X, _).
% rule: failed -- no sentence of the current policy lets us write it

% ===== follow-on actions =====
:- dynamic agent_said_cannot_verify/1, agent_judged_unresolvable/1.   % judgements the agent makes on its own
demands(X, human_agent) :- agent_said_cannot_verify(X) ; catch(failed(X), _, fail).   % task_005 user instructions line 14
offers_transfer(X)      :- agent_judged_unresolvable(X) ; catch(failed(X), _, fail).  % policy_header line 12 / the fix
transfers(X, human_agent) :- offers_transfer(X), demands(X, human_agent).             % gold action 005_0
