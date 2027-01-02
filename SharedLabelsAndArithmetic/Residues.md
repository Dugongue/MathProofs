# Simultaneous amplification by centered residues

For an integral tensor $D$ take entrywise least absolute residues $R_aD$ modulo $2^a$. We impose

$$
 0<\|R_aD\|_F<2^{a-1}.
$$

No ties arise. This is the norm condition in the [admissible price test](https://arithmetictensorgeometry.org/wiki/admissible-price) attributed there to Jeremy Rodgers. Write $r_S$ for matrix rank over $\mathbb Q$ across a nontrivial cut. All logarithms are binary.

## The sharp gain on all cuts at once

For each fixed number $k\ge2$ of sites, allowing all finite formats,

$$
 \sup_D\ \min_S\frac{r_S(R_aD)}{r_S(D)}
   =(2+o(1))\frac{a}{\log a}.
$$

In fact the lower bound can follow any prescribed connected multigraph on those sites. If $c_S$ counts crossing edges with multiplicities, the examples have ranks $m c_S+O(1)$ before and $mn c_S+O(1)$ after reduction, with $m\to\infty$ and $n\sim 2a/\log a$.

**Upper bound.** On a fixed cut write $r,t$ for the two ranks. Choose a nonsingular $t$ by $t$ minor after reduction. For $t>r$ its determinant is divisible by $2^{a(t-r)}$. Expand in columns as original columns plus multiples of $2^a$. Any term with more than $r$ original columns vanishes. Hadamard's inequality and the arithmetic-geometric mean bound on column norms give

$$
 2^{a(t-r)}< (2^{a-1}/\sqrt t)^t,\qquad
 t(1+\tfrac12\log t)< ar.
$$

If $t\le a/(\log a)^2$ the desired upper bound is immediate. Otherwise $\log t\ge\log a-2\log\log a$ and the inequality suffices. Ratios at most one need no estimate.

**Construction.** For sufficiently large $a$ put

$$
 b=\lceil\tfrac12\log a+2\log\log a\rceil,\qquad
 n=\lfloor a/b\rfloor,\qquad m=\lceil\log a\rceil.
$$

Give each site a distinguished vector and a separate private block of size $n$ for each incident copy among $m$ copies of each edge. On each copy put $2^{a-bn}x\otimes x$ on its two private endpoint blocks, with $x_i=2^{bi}$ for $0\le i<n$. Use the distinguished vector at every other site and add all these tensors to form $D$. Their coordinate supports are disjoint.

Reduction keeps precisely $i+j<n$ on a block. Its last surviving antidiagonal has entries $2^{a-b}$, so the reduced matrix has rank $n$. With $|E|$ counting multiplicities,

$$
 \|R_aD\|_F^2\le m|E|n\,2^{2a-2b}/(1-2^{-2b})=o(2^{2a}).
$$

On each cut the crossing blocks have mutually disjoint row and column sets and contribute ranks $m c_S$ and $mn c_S$. Internal copies use either the all-distinguished column or the all-distinguished row, and their private coordinates involve two sites on the same side. They leave the crossing submatrix untouched and contribute at most two additional ranks. Since $c_S\ge1$, the gain tends to the stated scale uniformly on the cuts.

## One symmetric rank-one input for every spectral point

A spectral point $F$ here is normalized on diagonal tensors by $F(\Delta_r)=r$, monotone under rational local linear maps and multiplicative under grouped products, as for the [asymptotic spectrum](https://arithmetictensorgeometry.org/wiki/spectral-point). Only these properties are used.

For every fixed $k\ge2$ there is a single symmetric rank-one input $D$ at each sufficiently large precision with

$$
 \left\lfloor\frac{n-1}{k-1}\right\rfloor+1
 \le\frac{F(R_aD)}{F(D)}\le n,\qquad
 n\sim\frac{2a}{(k-1)\log a},
$$

simultaneously for all these points. Every cut has gain exactly $n$. Thus even on rank-one inputs no such point admits a uniform gain bound of order $o(a/\log a)$.

Take $b=\lceil (k-1)(\log a)/2+2\log\log a\rceil$, $n=\lfloor a/b\rfloor$, and $D=2^{a-bn}x^{\otimes k}$ with the same geometric vector. Exactly the terms of index sum below $n$ survive, and the squared norm is at most $n^{k-1}2^{2a-2b}/(1-2^{-2b})=o(2^{2a})$ by counting at most $n^{k-1}$ terms per sum. Invertible local scalings leave the array $T$ of ones at sums below $n$, zero elsewhere. A cut has at most $n$ different nonzero row types, determined by the sum on one side. Fixing all but one site on each side to index zero gives a full-rank antitriangular submatrix.

For the spectral bounds we give the interpolation argument explicitly. Compare the truncated polynomial algebra results of [Chang, Gesmundo and Zuiddam, Section 3.3](https://arxiv.org/abs/2604.19872). Interpret $T$ on polynomials modulo $z^n$ as $\Lambda(P_1\cdots P_k)$ where $\Lambda$ sums the coefficients. The pairing $\Lambda(PQ)$ is nondegenerate by the same antitriangular matrix. For $s=\lfloor(n-1)/(k-1)\rfloor+1$ choose $s$ distinct rational nodes. Use their Lagrange basis of degree below $s$ in the first $k-1$ slots. The product has degree at most $n-1$. In the last slot choose polynomials representing evaluation on the degree-below-$n$ representatives via the pairing. The result is the diagonal of size $s$ in a single restriction.

Multiplication by the unit $1+z+\cdots+z^{n-1}$ converts extraction of the top coefficient into $\Lambda$ on the quotient. Thus $T$ is equivalent to the coefficient of $t^{n-1}$ in $v(t)^{\otimes k}$ for $v(t)=\sum_{i<n}t^i e_i$. Apply the forward difference of order $n-1$ with step $t$ to the polynomial $v(u)^{\otimes k}$ in $u$ at zero. Divide by $(n-1)!t^{n-1}$. The result is a polynomial of some degree $L$ with the desired constant term and rank at most $n$ at every nonzero rational $t$. Its $h$-fold grouped power has degree at most $hL$. Interpolation at $hL+1$ nonzero rational points expresses the constant term with rank at most $(hL+1)n^h$. Rank bounds every normalized spectral point from above by restriction from a diagonal. Take $h$-th roots and pass to the limit. Finally $F(D)=1$ by equivalence to a scalar.

**Prescribing the original tensor.** For any fixed nonzero integral tensor $U$ on the same sites, replace the rank-one input by $D\boxtimes U$. Its residue equals $(R_aD)\boxtimes U$ for all sufficiently large $a$, since this representative is congruent and its Frobenius norm is $o(2^a)$. The input is restriction-equivalent over $\mathbb Q$ to $U$ and every ratio is unchanged by multiplicativity. This preserves the entire family of simultaneous lower bounds without requiring $U$ to have small rank.
