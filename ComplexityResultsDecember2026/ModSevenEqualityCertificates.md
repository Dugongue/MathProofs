# Exact zero-certificate complexity of congruence modulo seven

**Status:** self-contained mathematical reduction plus exact finite-state certificate; no Lean kernel certificate. For n>=1 let E_{7,n}(x,y)=[x=y (mod 7)] on the 2n separate bits of x,y in [0,2^n). Define w(n)=2n-C_0(E_{7,n}). Then

    w(1)=0;
    w(n)=2  for n in {2,4,5};
    w(n)=4  for n>=6 with n mod 21 = 18;
    w(n)=3  in every remaining case.

A certificate fixes some coordinates of a zero-input so that every completion remains a zero-input. C_0 is the maximum, over zero-inputs, of the minimum number fixed. The accompanying [exact certificate](ModSevenEqualityCertificate.md) verifies the finite step.

## Signed-flip reduction

Fix a zero-input (x,y), and write u=x-y mod 7, with u nonzero. A free x_i bit has signed flip (1-2x_i)2^i mod 7; a free y_i bit has signed flip -(1-2y_i)2^i mod 7. The free subcube remains zero precisely when -u is absent from all subset sums of its signed flips.

Each flip is a unit in Z/7Z. Subset sums of any six units cover that group: adjoining a unit strictly enlarges any proper subset-sum set, since a proper set cannot be invariant under translation by a generator. Thus a safe subcube has at most five free bits.

Let c_g be the count of signed flips equal to g in {1,...,6}, capped at five. The largest safe free-face size h(u,c) is determined by u and c: enumerate all available multisets of at most five flips, compute their subset sums, and select the largest size whose subset sums avoid -u. The input's minimum certificate cost is 2n-h(u,c).

## Exact reachable-state recurrence

Start with S_0={(0,(0,0,0,0,0,0))}. At position i=n, set a=2^i mod 7 and choose x_i=b, y_i=d independently in {0,1}. Advance state (u,c) to

    u' = u+(b-d)a mod 7,
    c' = cap_5(c + unit_{(1-2b)a} + unit_{-(1-2d)a}).

This recurrence yields the exact reachable state set S_{n+1}. Hence

    w(n)=min{h(u,c):(u,c) in S_n, u!=0}.

The certificate script uses exhaustive integer residue sets, with no approximation or random search. It checks all displayed offsets for n=1,...,45 and the exact set identity S_24=S_45, each of cardinality 3317. Powers of two modulo seven have period three, and 21 is a multiple of three. Therefore the transition sequence after n=24 is identical to that after n=45, giving S_{n+21}=S_n by induction for all n>=24. The checked values n=24,...,44 cover a full 21-step state period and match the formula; checked values n=1,...,23 cover the initial range. This proves the formula for every n.

The one-side values s_1=C_1=D=2n follow at (x,y)=(0,0), because every individual bit flip changes the congruence. The finite-state result does not assert uniform efficiency when the modulus varies or claim literature priority.
