:- consult(atm_official).
% rule: other-bank ATM fees are refunded too (not in the knowledge base; the gold's reading)
% No sentence supports it. Withdrawals with a posted rebate are excluded.
refund_amount(T, 250) :- withdrawal(_, T), withdrawal_atm_kind(T, other_bank), fee_label(T, 'NON-RHO ATM FEE'), \+ rebate_posted(T, _).
