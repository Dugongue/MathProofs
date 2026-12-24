# How many products need independent factors?

A prequadratic system (PQ) has a linear part $`Ax\le b`$ in nonnegative integers and atoms $`x_i\le x_jx_l`$. Write $`N`$ for its binary length and $`n`$ for its dimension. Call a product **balanced** if on every vector of the linear recession cone

```math
r\ge0,\qquad Ar\le0
```

its factor coordinates are either both positive or both zero. Two linear feasibility tests suffice, normalizing a positive coordinate to at least one. Two affine ratio bounds $`y\le Kz+B`$ and $`z\le Ky+B`$ suffice for balance. Thus $`y=2z`$ is allowed even with unbounded differences. This extends the bounded-difference case of [Cantone, Theorem 15](https://arxiv.org/html/2612.34346v2). We may designate any set of exceptions outside which balance holds.

## The witness bound

**Theorem 1.** With $`k`$ exceptions a satisfiable instance has a solution of bit length at most $`2^k\,\mathrm{poly}(N)`$. If all exceptions share a common factor variable, the bound is polynomial independently of their number.

**Proof.** Keep an original solution $`v`$ throughout. Include nonnegativity in the linear rows. Let $`R`$ be the product of the coefficient 1-norms of the rows, each rounded up to at least one, excluding right sides. Let $`H`$ be the analogous product including right sides. Primitive integral extreme rays have coordinates at most $`R`$, by the cofactor formula on independent tight rows and Hadamard's inequality. Set $`C=1+nR`$.

While a remaining exceptional product $`x\le yz`$ has a factor $`y`$ with $`s=v_y<C`$, add the linear conditions

```math
y=s,\qquad x\le sz
```

and remove this product. Recompute the bounds. The equality uses two unit coefficient rows. Thus $`R'\le R(1+s)`$ and $`C'\le C^2`$. Also $`H'\le H(1+s)^3`$. Summing the geometric series for the logarithms gives $`\log(2H)+\log C\le 2^k\,\mathrm{poly}(N)`$. Balance persists on the smaller cones.

For the final linear polyhedron write

```math
v=u+\sum_{j=1}^a m_j r_j,\qquad a\le n,\quad m_j\in\mathbb N,
```

with integral feasible $`u`$ bounded coordinatewise by $`U=(n+1)H`$ and primitive recession rays $`r_j`$. Indeed decompose $`(v,1)`$ in the pointed homogenized cone using at most $`n+1`$ independent primitive generators. Those with positive last coordinate have multipliers at most one. On the others remove the integer parts of their multipliers. The remainder is integral and has the asserted bound by the same minor estimate. The zero-last-coordinate generators are rays of the recession cone.

Replace $`m_j`$ by $`\min(m_j,T)`$ for $`T=\max(U,C)`$. The new vector satisfies the linear part and only decreases coordinates. Its maximum is at most $`U+nRT\le CT`$. Each coordinate that drops remains at least $`T`$. For a balanced product, a ray causing one factor to drop causes both to drop. For a surviving exception both original factors were at least $`C`$, so both still are. Thus whenever a factor drops the product remains at least $`CT`$. Otherwise the original inequality suffices. The eliminated products hold by their linear replacements.

For the common-factor assertion, call that factor $`Y`$. Until $`Y`$ is fixed, give it priority if small. Each new coefficient of potentially large magnitude occurs in the column of $`Y`$ alone. Use instead the product $`R`$ of the column 1-norms rounded up to at least one, which also bounds every ray minor. If $`S`$ is the largest frozen value so far, or zero initially, then $`C\le 2^{\mathrm{poly}(N)}(1+S)`$, since the other columns have only original or unit contributions. The bit length of the running maximum increases by at most a polynomial at each step. If $`Y`$ is fixed, linearize all remaining exceptions at once. All coefficients and right sides now have polynomial bit length, as do the required minor bounds. The same clipping argument finishes the proof. $`\square`$

Both the restriction to logarithmically many exceptions and the common-factor restriction are NP-complete, since linear integer feasibility alone is NP-hard.

## A matching versus a star

**Theorem 2.** The exponential dependence on $`k`$ is attained up to polynomial factors. Moreover PQ is NEXPTIME-complete even when the exceptional factor pairs form a matching and all exceptional atoms have a common **left side**. Every other product may have explicit ratio bounds with any fixed rational ratio $`\rho>1`$.

**Proof.** Choose a fixed positive integer $`A`$ with $`1+1/A\le\rho`$. Write $`P_0=A`$ and $`P_{i+1}=P_i(P_i+1)`$. Use the following normalization of Cantone's Egyptian fraction construction for height $`d`$.

```math
p_0=A,\quad p_i\ge A,\quad q_i=p_i+1,\quad
p_{i+1}\le p_iq_i,\quad
X=p_d,\quad X\le q_i y_i,\quad
A(1+\sum_{i<d}y_i)\le X .
```

The steps run over $`0\le i<d`$, with the lower bound also on $`p_d`$. Induction gives $`p_i\le P_i`$. Dividing the last inequality by $`AX`$ gives

```math
1/A\ \ge\ 1/p_d+\sum_{i<d}1/q_i
\ \ge\ 1/P_d+\sum_{i<d}1/(P_i+1)=1/A .
```

Equality forces every $`p_i=P_i`$ and $`y_i=P_d/q_i`$, which are integral and realize the system. The recurrence products are balanced by explicit ratio bounds, and the other pairs are disjoint. Already $`P_d\ge2^{2^{d-1}}`$ for $`d\ge1`$.

For arithmetic bounded by $`B=P_h`$ use height $`d=h+1`$, so $`B^2=p_{h+1}-B`$. Choose a fixed integer $`L>1`$ with $`(L+1)/(L-1)\le\rho`$. For $`0\le a,b\le B`$ introduce four bounds with linear definitions for the factors, over independent signs $`\sigma,\tau\in\{-1,1\}`$.

```math
u_{\sigma\tau}\le(LB+\sigma a)(LB+\tau b),\qquad
\sum u_{\sigma\tau}=4L^2 B^2,\qquad
\sum \sigma\tau u_{\sigma\tau}=4c .
```

The unsigned sum saturates all four bounds, and the signed sum forces $`c=ab`$. The extension is unique. All factors are between $`(L-1)B`$ and $`(L+1)B`$, so impose both ratio inequalities explicitly. This replaces every bounded exact multiplication without adding any exceptions. Linear conditions are unchanged. The [table construction](Tables.md) gives the required bounded arithmetic with $`h`$ polynomial in the source length. Membership follows from Theorem 1. $`\square`$

## Intermediate scales

**Theorem 3.** For every fixed positive integer $`s`$, restrict the exceptional count to at most $`\lceil\log_2(N+2)\rceil^s`$. The problem is complete under polynomial many-one reductions for

```math
\bigcup_{c\ge1}\mathrm{NTIME}\big(2^{c\lceil\log_2(n+2)\rceil^s}\big),
```

where $`n`$ here denotes source input length. Hardness retains the matching and common left side. With bound $`N^\epsilon`$ for any fixed positive rational $`\epsilon`$, the problem is NEXPTIME-complete.

**Proof.** Guess and check the witness from Theorem 1. For hardness take a fixed machine with time bound $`2^p`$ where $`p=O(\log^s(n+2))`$ and $`p\ge\lceil\log_2(n+2)\rceil`$. The tableau and canonical arithmetic in [Tables](Tables.md) have description polynomial in $`n+p`$ and all arithmetic values before compilation have bit length $`2^{O(p)}`$. Hence $`h=O(p)`$ suffices. Adding distinct unused linear variables fixed to zero pads the output to length at least $`(n+2)^D`$ for a sufficiently large constant $`D`$, meeting the bound without changing balance or counts. For $`N^\epsilon`$ use any polynomial $`p`$ and increase $`D`$ accordingly. The displayed classes are strictly increasing by the nondeterministic time hierarchy theorem, using an intermediate exponent $`\lceil\log_2(n+2)\rceil^s\lceil\log_2\log_2(n+4)\rceil`$ to dominate all constant multiples at level $`s`$. $`\square`$
