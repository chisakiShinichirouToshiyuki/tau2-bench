% ATM fee refund (task_074), Purple Account: db layer -> business layer (per withdrawal) -> business layer (total).
% Amounts in cents. Values copied from the initial data of task_074 (November withdrawals).
:- discontiguous withdrawal/2, atm/2, fee_label/2, fee_amount/2, rebate_posted/2.
:- multifile refund_amount/2.   % the gold reading (atm_gold_reading.pl) adds one clause

% ===== db layer (facts put in) =====
statement(purple_account, statement_2025_11).

% w1 and w2 are the two withdrawals the issue discusses; the rest in date order
withdrawal(statement_2025_11, w1).  atm(w1, 'Bank of America Lakewood').   fee_label(w1, 'NON-RHO ATM FEE'). fee_amount(w1, 350).   % 11/11
withdrawal(statement_2025_11, w2).  atm(w2, 'Rho-Bank Aurora').            fee_label(w2, 'NON-RHO ATM FEE'). fee_amount(w2, 250).   % 11/03
withdrawal(statement_2025_11, w3).  atm(w3, 'Rho-Bank Denver').                                                                     % 11/02
withdrawal(statement_2025_11, w4).  atm(w4, 'Rho-Bank Boulder').                                                                    % 11/04
withdrawal(statement_2025_11, w5).  atm(w5, 'Chase Denver').               fee_label(w5, 'NON-RHO ATM FEE'). fee_amount(w5, 250).  rebate_posted(w5, 250).   % 11/05
withdrawal(statement_2025_11, w6).  atm(w6, 'Wells Fargo Denver').         fee_label(w6, 'NON-RHO ATM FEE'). fee_amount(w6, 250).  rebate_posted(w6, 250).   % 11/06
withdrawal(statement_2025_11, w7).  atm(w7, 'Barclays London').            fee_label(w7, 'FOREIGN ATM FEE'). fee_amount(w7, 800).   % 11/07
withdrawal(statement_2025_11, w8).  atm(w8, 'HSBC Hong Kong').                                                                      % 11/08
withdrawal(statement_2025_11, w9).  atm(w9, 'Maybank Kuala Lumpur').       fee_label(w9, 'FOREIGN ATM FEE'). fee_amount(w9, 1050).  % 11/09
withdrawal(statement_2025_11, w10). atm(w10, 'UOB Singapore').                                                                      % 11/10
withdrawal(statement_2025_11, w11). atm(w11, 'US Bank Denver').            fee_label(w11, 'NON-RHO ATM FEE'). fee_amount(w11, 250). rebate_posted(w11, 250).  % 11/12
withdrawal(statement_2025_11, w12). atm(w12, 'Deutsche Bank Frankfurt').                                                            % 11/13
withdrawal(statement_2025_11, w13). atm(w13, 'Rho-Bank Denver').                                                                    % 11/14
withdrawal(statement_2025_11, w14). atm(w14, 'PNC Denver').                fee_label(w14, 'NON-RHO ATM FEE'). fee_amount(w14, 250). fee_amount(w14, 250). rebate_posted(w14, 250).  % 11/15 (two fee rows)
withdrawal(statement_2025_11, w15). atm(w15, 'TD Bank Denver').            fee_label(w15, 'NON-RHO ATM FEE'). fee_amount(w15, 250). rebate_posted(w15, 250).  % 11/16
withdrawal(statement_2025_11, w16). atm(w16, 'BNP Paribas Paris').                                                                  % 11/17
withdrawal(statement_2025_11, w17). atm(w17, 'CIMB Penang').                                                                        % 11/18

% ATM kind: Rho-Bank ATMs are own_bank, other domestic banks other_bank, outside the US foreign
foreign_city(C) :- member(C, ['London', 'Hong Kong', 'Kuala Lumpur', 'Singapore', 'Frankfurt', 'Paris', 'Penang']).
atm_kind(B, own_bank)   :- sub_atom(B, 0, _, _, 'Rho-Bank').
atm_kind(B, foreign)    :- foreign_city(C), sub_atom(B, _, _, 0, C), !.
atm_kind(B, other_bank) :- \+ atm_kind(B, own_bank), \+ (foreign_city(C), sub_atom(B, _, _, 0, C)).
withdrawal_atm_kind(T, K) :- atm(T, B), atm_kind(B, K).

% ===== rules (in the knowledge base) =====
% fee schedule: own_bank $0, other_bank $2.50, foreign $0 (purple_account_012, purple_account_001)
scheduled_fee(own_bank, 0). scheduled_fee(other_bank, 250). scheduled_fee(foreign, 0).

% rule: the refund is the fee charged above the fee schedule (general_017 line 18)
refund_amount(T, A) :- withdrawal(_, T), aggregate_all(sum(C), fee_amount(T, C), F), F > 0,
    withdrawal_atm_kind(T, K), scheduled_fee(K, R), A is F - R, A > 0.

% rule: refunds up to $30 per monthly statement (purple_account_004 line 5)
refund_cap(M, 3000) :- statement(_, M).

% ===== business layer (derived: total) =====
% rule: the total is the smaller of the subtotal and $30
refund_subtotal(M, X) :- statement(_, M), aggregate_all(sum(A), (withdrawal(M, T), refund_amount(T, A)), X).
refund_total(M, Y) :- refund_subtotal(M, X), refund_cap(M, C), Y is min(X, C).

matches_gold(M) :- refund_total(M, Y), gold_amount(M, Y).
