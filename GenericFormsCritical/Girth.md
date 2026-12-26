# Generic Koszul exactness through prescribed degrees

Let $S=k[x_1,\ldots,x_n]$ with its usual grading, where $k$ is an infinite field of arbitrary characteristic. Fix a list of positive degrees $d_1,\ldots,d_r$. A statement about general tuples of these degrees holds on a nonempty Zariski open subset of the product of the corresponding spaces of forms. Over a finite field the results hold at the generic point or after extension to an infinite field.

Write $E(T)$ for the following assertion about general tuples $f$. For every sublist $J$,
$$
 H_p(K(f_J;S))_t=0\qquad(p>0,\ 0\le t\le T).
$$
Here a basis element of the Koszul complex indexed by a subset $I$ has internal degree $\sum_{i\in I}d_i$. We take $T$ to be a nonnegative integer.

## Two consequences

1. Fix $2\le d\le T$. With $m=\binom{T-1}{d-1}$, the assertion $E(T)$ holds for any list with
$$
 d_i\ge d,\qquad r\le\binom{\lfloor n/m\rfloor}{d}.
$$
Thus for every fixed horizon the number of forms can be of order $n^d$. In particular, if $d$ is fixed and $r=o(n^d)$, every fixed horizon is eventually attained.

2. Fix positive integers $A,d$ and let $N=\lfloor n/(8A)\rfloor$. Suppose $N\ge8A$ and put
$$
 b=\min\{d,\lfloor N/(8A)\rfloor\}.
$$
Then $E(Ad)$ holds whenever
$$
 d_i\ge d,\qquad r\le\left(\frac{N}{2Ab}\right)^{b/2}.
$$
For example, for fixed $A$ and $d\ge\lfloor n/(64A^2)\rfloor$, one may take $r=2^{\lfloor n/(64A^2)\rfloor}$ once $n\ge64A^2$. For forms of degree $d$ this includes the contributions of all Koszul terms through homological degree $A$.

Both conclusions give Fröberg's prediction through the stated degree. Indeed, the Euler characteristic in each degree gives
$$
 \sum_{t=0}^T\dim_k(S/(f_J))_t\,z^t
 \equiv \frac{\prod_{i\in J}(1-z^{d_i})}{(1-z)^n}
 \pmod {z^{T+1}}.
$$
The coefficients up to $T$ are nonnegative, and after a zero they remain zero up to $T$ because the quotient is standard graded. Hence truncation at the first nonpositive coefficient gives the same answer in this range. Also, multiplication by $f_i$ modulo $(f_j:j\in J)$ for $i\notin J$ is injective in every source degree $u\ge0$ with $u+d_i\le T$. A relation in degree $u+d_i$ is a sum of Koszul relations by the assertion for $J\cup\{i\}$, so its coefficient at $i$ belongs to $(f_j:j\in J)$.

## Local criterion

Partition the variables into $N$ nonempty blocks of sizes $m_g$ indexed by $1\le g\le N$. For each $i$, choose a vector $a_i\in\mathbb N^N$ of nonnegative entries with $|a_i|=\sum_g a_{ig}=d_i$. Suppose that for every $\alpha\in\mathbb N^N$ of weight at most $T$ and every $g$,
$$
 \#\{i:a_i\le\alpha,\ a_{ig}>0\}\le m_g, \tag{1}
$$
where the inequality of vectors is coordinatewise. Then $E(T)$ holds.

**Proof.** Give each variable in block $g$ multidegree $e_g$. First restrict generator $i$ to the full vector space of forms of multidegree $a_i$. Their product parameter space is affine and irreducible. Fix $\alpha$ as in (1). Only indices with $a_i\le\alpha$ can occur in a Koszul basis element contributing to this strand, since the coefficient space in any multidegree with a negative coordinate is zero. Call these indices active.

In each block $g$, assign distinct variables $x_{g,i}$ to all active indices with $a_{ig}>0$. This is possible by (1). Specialize every active form to
$$
 M_i=\prod_{g:a_{ig}>0}x_{g,i}^{a_{ig}}.
$$
The active monomials have disjoint sets of variables. They form a regular sequence in every order, since if a monomial multiple $uM_i$ is divisible by an earlier monomial $M_j$ then already $M_j\mid u$. Membership in a monomial ideal is checked term by term. Consequently every sublist of active forms has exact Koszul complex in positive homological degrees. This last fact also follows by tensoring over $k$ the two-term injective multiplication complexes on the separate variable sets and adjoining the remaining variables. The chosen strand for any sublist coincides with its strand for the active part alone.

Exactness at a given positive term is open. The sum of the two adjacent ranks is at most the dimension of the term, and equality is an open condition by minors. All strand dimensions are fixed in this parameter space. Thus each $\alpha$ gives a nonempty open set of simultaneous exactness, even though the variable assignments may depend on $\alpha$. Finitely many such open sets have nonempty intersection. Summing the strands of each total degree now gives a witness for the ordinary graded assertion. The same rank argument in the unrestricted spaces of homogeneous forms proves $E(T)$. $\square$

## Bounded supports and power substitution

Take integers $1\le b\le d\le T$ with all $d_i\ge d$. Put
$$
 q=\lfloor d/b\rfloor,\qquad s=\lfloor T/q\rfloor.
$$
Choose $r$ subsets $B_i\subseteq\{1,\ldots,N\}$ of size $b$, allowing repetition. Require that in every set $U$ of at most $s$ vertices, each vertex belongs to at most $m$ of the indexed subsets contained in $U$. If $mN\le n$, then $E(T)$ holds.

Indeed, use $N$ blocks of size at least $m$. Put weight $q$ at every vertex of $B_i$, adding the residual $d_i-bq$ at one of these vertices, and zero elsewhere. Any index active at $\alpha$ is supported inside $U=\{g: \alpha_g\ge q\}$, of size at most $s$. This gives (1).

Taking all distinct $b$-subsets works with $m=\binom{s-1}{b-1}$ by counting those containing one vertex. Taking $b=d$ gives the first consequence above. If there are fewer than $d$ blocks, its bound permits only the empty list. As another example, for $b=2$ and $d\ge2$ the bound becomes
$$
 r\le\binom{\lfloor n/(\lfloor T/\lfloor d/2\rfloor\rfloor-1)\rfloor}{2}.
$$
For fixed $d\ge2$, a list of length $O(n)$ thus admits a horizon of order $\sqrt n$ by taking a sufficiently small constant in front of $\sqrt n$.

One may also combine several choices of $b$ and $q$. For example, if $r_j$ forms have degree $j$ for $1\le j\le T$, take
$$
 m=\sum_{1\le j\le T: \ r_j>0}\binom{T-1}{j-1}.
$$
Provided $m>0$ and $r_j\le\binom{\lfloor n/m\rfloor}{j}$ for every $j\le T$, assigning distinct $j$-subsets within each degree gives (1) by adding the separate bounds. Forms of degree above $T$ play no role.

## Sparse supports

With $b,q,s$ as above, suppose $b\le s\le N$, $mN\le n$ with $m\ge1$, and
$$
 \binom Ns\binom r{m+1}
 \left(\frac{\binom sb}{\binom Nb}\right)^{m+1}<1. \tag{2}
$$
Then $E(T)$ holds. Choose the $r$ supports independently and uniformly among $b$-subsets. For a fixed $s$-set and a fixed list of $m+1$ distinct indices the probability that all those supports lie in the set is the last factor of (2). The union bound gives a choice with at most $m$ supports in any $s$-set. Every smaller set extends to one of size $s$, so the bounded support criterion applies.

For the second consequence take $m=8A$, $T=Ad$ and the stated $N,b$. Since $q\ge d/(2b)$, we have $b\le s\le2Ab\le N/4$. Write $R=N/s\ge4$. Then $r\le R^{b/2}$ and $\binom sb/\binom Nb\le R^{-b}$ by multiplying the successive ratios. The left side of (2) is bounded by
$$
 (eR)^s R^{-b(m+1)/2}<1,
$$
because $e<R$ and $2s\le4Ab<b(m+1)/2$. This proves the stated exponential range. $\square$

## Relation to earlier results

For fixed common degree and sufficiently many variables, [Boij, Dannetun and Lundqvist](https://arxiv.org/abs/2605.03872v2) treat the range through $2d-1$, and [Vojdanovski](https://hexagonmath.org/2610.00195v1) reports the range through $2d$ for all generator counts. In a different limit, with the number of variables fixed and the minimum degree sufficiently large, [Ganz](https://hexagonmath.org/2612.06320v1) reports an interval extending beyond $2d$, including a mixed-degree result below $2^{n-1}$ generators and a full-series result for large counts under characteristic hypotheses. The criteria here allow an arbitrary prescribed multiple of the minimum degree with explicit restrictions on the number of generators. They leave open the unrestricted Fröberg conjecture.
