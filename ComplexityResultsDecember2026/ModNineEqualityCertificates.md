# Exact zero-certificate complexity of congruence modulo nine

**Status:** self-contained reduction plus exact finite-state certificate; no Lean kernel certificate. For n>=1 let E_{9,n}(x,y)=[x=y (mod 9)] on the 2n separate bits of x,y in [0,2^n). Put w(n)=2n-C_0(E_{9,n}). Then

    (w(1),w(2),w(3),w(4),w(5))=(0,2,4,3,2).

For every n>=6, w(n)=5 when n mod27=24; w(n)=3 when n mod27 belongs to {1,5,10,14,17,21,25}; and w(n)=4 otherwise. The accompanying [exact certificate](ModNineEqualityCertificate.md) verifies the finite step.

A zero-certificate fixes input coordinates so that every completion remains a zero-input. C_0 is the maximum, over zero-inputs, of the minimum number fixed.

## Signed flips and state recurrence

At a zero-input write u=x-y mod9, with u!=0. A free x_i bit has signed flip (1-2x_i)2^i mod9; a free y_i bit has signed flip -(1-2y_i)2^i mod9. The free face remains zero exactly when -u is absent from all subset sums of its signed flips.

Every flip is a unit in Z/9Z. Subset sums of any eight units cover the group: adjoining a unit strictly enlarges a proper subset-sum set, since a proper set cannot be invariant under translation by an additive generator. A safe face therefore has at most seven free bits.

The possible signed residues are U={1,2,4,5,7,8}. Let c_g count the flips of residue g, capped at seven. Let H(u,c) be the greatest available multiset size at most seven whose subset sums avoid -u. Exhaustive finite enumeration computes H exactly. For a complete input with state (u,c), the minimum zero-certificate cost is 2n-H(u,c).

Start S_0={(0,0)}. At position i=n set a=2^i mod9, choose x_i=b,y_i=d independently, and advance to

    u'=u+(b-d)a mod9,
    c'=cap_7(c+unit_{(1-2b)a}+unit_{-(1-2d)a}).

This yields the exact reachable set S_{n+1}, and

    w(n)=min{H(u,c):(u,c) in S_n, u!=0}.

The script verifies all 87 values w(1),...,w(87) against the displayed formula, and verifies the exact equality S_33=S_87, with 8,423 states in each. Powers of two mod9 have period six, and 54 is a multiple of six, so the transition sequence after steps 33 and 87 is identical. Induction yields S_{n+54}=S_n for every n>=33. The checked values n=33,...,86 cover the full 54-step state period and match the displayed 27-periodic formula; values n=1,...,32 cover the initial range. Therefore the formula holds for every n.

This certificate is exhaustive over finite integer states, with no approximation or random search. It does not claim a uniform efficient algorithm when the modulus varies or a literature priority result. At (x,y)=(0,0), all 2n bit flips change the congruence, so s_1=C_1=D=2n.
