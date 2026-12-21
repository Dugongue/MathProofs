# Exact zero-certificate complexity of congruence modulo five

**Status:** self-contained mathematical reduction plus exact finite-state certificate; no Lean kernel certificate. For n>=1 let E_{5,n}(x,y)=[x=y (mod 5)] on the 2n separate bits of x,y in [0,2^n). Its zero-certificate complexity is

    C_0(E_{5,1})=2;
    C_0(E_{5,n})=2n-1  if n>=2 and n mod 10 is 1, 5, or 8;
    C_0(E_{5,n})=2n-2  for all other n>=2.

A certificate fixes some coordinates of a zero-input so that every completion remains a zero-input. C_0 is the maximum, over zero-inputs, of the minimum number fixed. The accompanying [exact certificate](ModFiveEqualityCertificate.md) verifies the finite step.

## Signed-flip reduction

Fix a zero-input (x,y), write u=x-y mod 5, so u is nonzero. A free x_i bit has signed flip g_i=(1-2x_i)2^i mod 5; a free y_i bit has signed flip h_i=-(1-2y_i)2^i mod 5. The free face stays zero precisely when -u is absent from all subset sums of its signed flips.

Every signed flip is a unit in Z/5Z. Subset sums of any four units cover the group: starting with {0}, adjoining a unit strictly enlarges a proper subset-sum set, since a proper set cannot be invariant under translation by a generator. Thus a safe face has at most three free bits.

For a complete input, let c_g be the count of signed flips equal to g in {1,2,3,4}, capped at three. The largest safe free-face size h(u,c) is determined exactly by u and c: enumerate all multisets of at most three residues available under c, compute their subset sums, and retain the largest size avoiding -u. The input's minimum certificate cost is 2n-h(u,c).

## Reachable-state recurrence

At n=0 take S_0={(0,(0,0,0,0))}. At position i=n, let a=2^i mod5 and choose bits b=x_i,d=y_i independently in {0,1}. From state (u,c), advance to

    u' = u+(b-d)a mod5,
    c' = cap_3(c + unit_{(1-2b)a} + unit_{-(1-2d)a}).

This gives exactly the reachable state set S_{n+1}. Hence, for n>=1,

    C_0(E_{5,n})=2n-w(n),
    w(n)=min{h(u,c):(u,c) in S_n, u!=0}.

The accompanying Python script uses integer residues and exhaustive finite sets; it contains no numerical approximation or probabilistic search. It verifies the thirty offsets w(1),...,w(30) against the displayed formula, and the exact set identity S_10=S_30, with 101 states in each. Since 2^i mod5 has period four and 20 is a multiple of four, the same transition sequence applies after n=10 and n=30. Induction gives S_{n+20}=S_n for every n>=10. The verified values n=10,...,29 cover one entire 20-step state period and agree with the displayed 10-periodic formula. The verified n=2,...,9 values match that formula as well. This establishes the formula for every n.

## Scope

The proof is exhaustive but finite and runtime-independent after the recorded state-set identity. It does not assert a uniform efficient algorithm when the modulus varies, nor a priority claim. The one-side values D=C_1=s_1=2n follow at (x,y)=(0,0), since every individual bit flip changes the congruence.
