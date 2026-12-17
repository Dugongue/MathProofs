# Explicit symbolic regularity slopes

Write $\omega(J)$ for the largest degree of a minimal homogeneous generator of a nonzero proper homogeneous ideal $J$ in a standard polynomial ring and $\operatorname{reg}J$ for its Castelnuovo–Mumford regularity as a module. All weights here count symbolic order. The two conclusions below depend respectively on [Powers](Powers.md) and [Complexes](Complexes.md).

## Answers

* For either the nonzero symplectic pairing ideal or the nonzero unrestricted product ideal, $\omega(I^{(f)})=2f$ and $\operatorname{reg} I^{(f)}=2f+O(1)$.
* For the complementary-rank prime $P_r$ with $0<r<t$, put $s=t-r$ and

```math
 D=\max\big(\{2\}\cup\{r+1:m\ge r+1\}\cup\{s+1:n\ge s+1\}\big).
```

Then $\omega(P_r^{(f)})=Df$ for **every** $f\ge1$, and $\operatorname{reg} P_r^{(f)}=Df+O(1)$. Here $Y,Z$ have positive outer dimensions $m,n$. The two endpoint coordinate primes have both values equal to $f$.

In particular all these normalized regularities converge to the specified integers. The constants can depend on the format and field. The claim concerns the slope, not equality of regularity and generating degree at each order. Compare [Hoang and Tam](https://arxiv.org/abs/2612.20514) on asymptotic symbolic regularity and Noetherianity.

## Upper bound

For the unrestricted ideals use the ordinary power result, so degree-one Rees generators have polynomial degree two. For $P_r$ the symbolic Rees algebra needs only the pairings in weight one and each positive-weight minor in its **maximum** weight. In fact a minor of size $r+j$ used at weight $i<j$ expands along $r+i$ rows into minors of size $r+i$ times polynomial coefficients by Laplace expansion. The dual assertion holds for $Z$. Thus tagging individual factors below their maximum weight introduces no extra generators. Each necessary generator of bidegree $(d_i,w_i)$ satisfies $d_i\le D w_i$ because $(r+j)/j\le r+1$ and likewise for $s$. This proves the generating-degree upper bound.

For the regularity bound present the symbolic Rees ring as a quotient of a polynomial ring over the original polynomial ring $S$, adjoining one variable for each such positive-weight generator. Use a finite bigraded free resolution over that polynomial ring. In symbolic weight $f$ the component of a shifted free module with shift $(a,b)$ is a free $S$-module with shifts

```math
 a+\sum_i d_i u_i\le a+D(f-b),\qquad \sum_i w_i u_i=f-b .
```

Taking that strand is exact. The resulting possibly nonminimal resolution bounds regularity by $Df$ plus a fixed constant. This proof works also with $D=2$ in the unrestricted cases.

## Sharpness

For the unrestricted ideals all generators of the ordinary power have degree $2f$ and the power is nonzero. For complementary ranks, if $D=r+1$ is contributed by the first matrix, specialize $Z$ to zero and $Y$ to a generic $(r+1)$-square block padded by zeros. The image ideal is exactly $(\det^f)$ in that block by the weighted formula. Thus no set of generators in smaller degrees can suffice. Use the same argument for $s+1$. If neither matrix contributes a positive minor weight, the symbolic ideal is simply the ordinary power of the pairing ideal by the formula. The endpoints follow from the linear resolution of powers of a coordinate ideal (or the usual stable monomial ideal resolution). Finally regularity is at least the maximal minimal generating degree by the zeroth term of a minimal resolution.

## Smallest degrees as a separate consequence

In the complementary-rank case let $\alpha_f$ be the least degree of a nonzero element of $P_r^{(f)}$. It is the minimum cost to write $f$ as a sum of positive integer weights, with repetition allowed, using the following list of (weight, cost) pairs:

```math
 (1,2),\quad (j,r+j)\ (1\le j\le\min(m,t)-r),\quad
 (j,s+j)\ (1\le j\le\min(n,t)-s).
```

Indeed each product is nonzero in the polynomial ring and every element is a sum of such products with coefficients. Consequently the Waldschmidt constant is the smallest cost-to-weight ratio in the list. The lower bound is immediate and repeating a minimizing factor, filling the bounded remainder with weight-one factors, gives the matching limit. The same list thus distinguishes the smallest-degree slope from the largest-generator slope.
