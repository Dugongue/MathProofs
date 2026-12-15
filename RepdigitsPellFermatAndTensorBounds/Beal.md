# When generalized Fermat equations can share one solution shape

Consider an array of $k$ rows of integers $e_{ri}\ge2$, with three columns. In each row seek **positive integers** satisfying

$$
 x_{r1}^{e_{r1}}+x_{r2}^{e_{r2}}=x_{r3}^{e_{r3}}.
$$

The bases may differ between rows. Can the three powered terms have the same proportions in every row? Can they even be identical? These two questions have sharp obstruction sizes **three** and **five** respectively. For independent random exponents the first probability decays exponentially in the row count, while the second decays faster than every geometric progression. In the first model, almost all successful large arrays allow a common Pythagorean shape.

The variable-exponent questions in *Pillai, Fermat–Catalan and Beal with every exponent unknown, under the announced abc inequality* motivate treating exponents as input. Here coefficients are one and we allow a common factor of the bases. No abc bound enters. R. F. Ryan already classified existence for a single signature with nonzero **signed** integer bases in [Integers 24 (2024), A48](https://math.colgate.edu/~integers/y48/y48.pdf). Our subject is simultaneous positive solutions, their obstructions, frequencies and complexity. No priority claim is intended.

**Status.** Theorems 1–3 are conditional on the signed rational Catalan theorem of OpenAI, [*Beal’s conjecture and primes of order three*](https://github.com/openai/math/blob/d8a83e95f2784780115951f4e26343f0de305676/preprints/Beals-conjecture-and-primes-of-order-three-December-14-2026/paper.pdf), December 14, 2026. The only input from that manuscript is that two signed nonzero rational powers with exponents at least two, other than the exponent pair $(2,2)$, can add to one only as $9-8=1$, with respective exponents two and three. The argument below is informal and has not been formally verified.

## 1. A complete test, including the lifts

A shape is the triple $A=(A_1,A_2,A_3)$ obtained by dividing the powered terms by their gcd. Its entries are pairwise coprime since $A_1+A_2=A_3$. Index the three unordered pairs by $12,13,23$ in that order. Compute edge labels by one of the following rules.

* **Shared shape.** $g_{ij}=\operatorname{lcm}_r\gcd(e_{ri},e_{rj})$.
* **Shared terms.** $E_i=\operatorname{lcm}_r e_{ri}$ and $g_{ij}=\gcd(E_i,E_j)$.

**Theorem 1.** Either problem succeeds exactly when its label triple satisfies at least one of these six tests.

1. Only the edge $12$, only $13$, or only $23$ may carry a label greater than one. This gives three tests.
2. The labels divide $(2,2,2)$ coordinatewise.
3. The labels divide $(3,2,1)$ or $(3,1,2)$ coordinatewise.

Moreover all the shapes and lifts can be described explicitly.

**Proof.** For a single row $e$, an integral lift $tA$ exists exactly when each $A_i,A_j$ is a pair of perfect $\gcd(e_i,e_j)$-th powers for every edge. Indeed for any prime $p$ the condition is

$$
 v_p(t)\equiv-v_p(A_i)\pmod {e_i}\qquad(1\le i\le3).
$$

The generalized Chinese remainder theorem requires agreement modulo the pairwise gcds. At most one valuation on the right is nonzero. Hence these conditions are exactly as asserted. Taking least nonnegative residues modulo $L=\operatorname{lcm}_i e_i$ gives a unique smallest $t_0$ supported on the primes of $A_1A_2A_3$. All lifts have $t=t_0s^L$ with $s$ a positive integer, and taking positive roots recovers the bases uniquely. For shared shape apply this separately to each row and combine the divisibility requirements on each valuation. For shared terms, a positive integer is a power with each exponent in a column exactly when it is an $E_i$-th power. This proves both label rules.

With at most one nontrivial edge of label $d$ the two endpoints can be any coprime positive $d$-th powers. The third term is their sum or positive difference as required. For no nontrivial edge use $d=1$. With two or three nontrivial edges all labelled two, the shapes are precisely the primitive Pythagorean triples of squares, including $(9,16,25)$.

Otherwise choose two nontrivial edges with one label larger than two. Divide the additive relation by the term at their common vertex. Each of the other two terms divided by this denominator is a rational power of the corresponding edge label, since both entries are such powers. If the common vertex is the right side, both summands are positive, impossible by the quoted theorem. If it is a left summand, the right side divided by it is 9, and the other left summand divided by it is 8. Coprimality forces the common vertex to carry 1. The labels on the edges to 9 and 8 must be 2 and 3 respectively. The third edge must have label one since 8 and 9 have no common power exponent greater than one. Both patterns work, with unique shapes $(1,8,9)$ and $(8,1,9)$ respectively. This exhausts the cases. $\square$

Thus the number of possible shapes is zero, one or infinite. In the Pythagorean case infinitely many arise from $(m^2-1,2m,m^2+1)$ by squaring the coordinates for even $m\ge2$. The single-edge case has infinitely many by fixing one endpoint at one. Both tests take polynomial time on binary exponents because every lcm has bit length bounded by the sum of the input bit lengths. Explicit witnesses can take exponential space in the input length. For $(3,N,N)$ with $N=2^h$ the right term in any shape is at least $2^N$, and the shape $(2^N-1,1,2^N)$ attains that minimum.

## 2. Sharp finite obstructions

**Theorem 2.** Every infeasible array has an infeasible subarray of at most three rows for shared shape and at most five rows for shared terms. Neither constant can be decreased.

**Proof.** View a label as the collection of the prime powers greater than one dividing it. A requirement on edge $ij$ is one such prime power. A failed test with at least two occupied edges has the following small witnesses.

* A requirement outside the allowed set $\{2,3\}$ on edge $12$ or outside $\{2\}$ on either other edge, together with any requirement on a different edge, suffices.
* Otherwise a failure requires 3 on $12$. If two or more edges are occupied, failure now requires 2 on at least two different edges, since a single edge carrying 2 away from $12$ would be allowed. Take these three requirements.

For shared shape every requirement is supplied by one row. For shared terms each is supplied by at most two rows, one per endpoint. In the second case both requirements of 2 can be supplied by three rows total, one even entry in each column, and the 3 needs at most two more.

For sharpness in the first model use $(3,3,5),(2,5,2),(5,2,2)$. Every pair succeeds but together they require $(3,2,2)$. For the second use

$$
 (3,7,11),\quad (5,3,11),\quad (2,7,11),\quad (5,2,11),\quad (5,7,2).
$$

The auxiliary primes are confined to individual columns. All five rows together require $(6,2,2)$. Removing either 3 leaves only requirements of 2. Removing an even entry leaves 3 on $12$ and a single edge requiring 2, which is always allowed. $\square$

## 3. Random exponents

Sample all entries independently and uniformly from $2,\ldots,N$. First let $N\to\infty$ at fixed $k$, and call the resulting success probabilities $S_k$ and $T_k$ for shared shape and terms. Define

$$
 B=\prod_p(1-3p^{-2}+2p^{-3}),\qquad
 A=\prod_p(1-2p^{-2}+p^{-3}),\qquad C=27B/16.
$$

**Theorem 3.** As $k\to\infty$,

$$
 S_k=C^k+O(A^k),\qquad A<C,\qquad
 T_k\sim 3\prod_p\left[(1-1/p)^k+(1-1/p)^{2k}-(1-1/p)^{3k}\right],
$$

and $T_k^{1/k}\sim e^{-\gamma}/\log k$ with Euler's constant $\gamma$.

**Proof.** The limiting local events are independent over primes by the Chinese remainder theorem. The omitted primes above $P$ affect these tests with probability $O(k^2\sum_{p>P}p^{-2})$, uniformly in $N$, by a union bound over pairs of entries in different columns. For any fixed prime the tests use only divisibility by bounded prime powers. These facts justify the limits, including finite unions and intersections.

In a single row, pairwise coprimality has probability $B$, by allowing at most one multiple of each prime. A specified isolated column has probability $A$, by excluding primes dividing it and another column. The all-square test requires pairwise coprimality at odd primes and at most one multiple of four at 2. Hence the factor $1/2$ at 2 in $B$ becomes $27/32$, giving $C$. Either exceptional test has probability

$$
 D=B\cdot\frac{19}{16}\cdot\frac{49}{45}.
$$

Indeed at $p=2,3$ one designated pair may additionally share $p$ to minimum valuation exactly one, with the third column prime to $p$. This adds $(1-1/p)(p^{-2}-p^{-4})$ to the local factor. Now

$$
 D/B<A/B=\prod_p\left(1+\frac1{(p-1)(p+2)}\right)<27/16.
$$

The first two prime factors already prove the lower inequality. For the upper one multiply the factors through 7 and bound the remaining product by $\exp((1/7+1/8+1/9)/3)$, using partial fractions and summing over all integers from 8 on. The result is less than $1.646$. For a fixed test in the shape problem all rows must pass that test. The union bound therefore gives $C^k\le S_k\le C^k+3A^k+2D^k$. In particular the conditional probability of admitting a common Pythagorean shape tends to one exponentially fast.

For the terms problem put $u_p=(1-1/p)^k$. A given prime is absent from an entire column with probability $u_p$. A specified isolated column thus has probability $I_k=\prod_p(u_p+u_p^2-u_p^3)$. Intersections of two distinct isolation events, and each of the three other tests, require that at most one column contain any given prime $p\ge5$. Each such event has probability at most $J_k=\prod_{p\ge5}(3u_p^2-2u_p^3)$. Thus $|T_k-3I_k|\le 6J_k$.

For $p\le2k$ the factor of $I_k$ lies between $u_p$ and $2u_p$. For $p>2k$ the loss from one is $(1-u_p)(1-u_p^2)\le 2k^2/p^2<1/2$. By the Chebyshev bound $\pi(x)=O(x/\log x)$, summing over dyadic intervals gives $\sum_{p>2k}p^{-2}=O(1/(k\log k))$. Consequently

$$
 \log I_k=k\sum_{p\le2k}\log(1-1/p)+O(k/\log k)
 =-k(\log\log k+\gamma+o(1))
$$

by [Mertens' product theorem](https://wiki.math.ntnu.no/_media/ma3150/2019v/chebyshev_mertens.pdf). Bounding the factors of $J_k$ by $3u_p^2$ up to $2k$ and one thereafter gives $\log J_k\le-2k\log\log k+O(k)$. Thus $J_k=o(I_k)$, as desired. $\square$

## 4. Sharing ratios can make a hard decision easy

**Theorem 4.** Allow array entries to be named variables taking values in $\{3,5\}$, with repeated names and constants allowed. Count assignments of these exponents, ignoring the number of possible bases. With independent row solutions, decision is NP-complete and counting is #P-complete under polynomial-time Turing reductions. Requiring a common shape or common terms puts both tasks in polynomial time.

**Proof.** A row is feasible precisely when it is not monochromatic. This follows either from Theorem 1 or directly from Fermat's Last Theorem and the one-edge lift. Thus the complexity statement here does not depend on the new rational Catalan result. Write $R$ for this ternary relation and identify 3 and 5 with false and true. The constraint $R(x,x,y)$ implements negation. A clause $a\lor b\lor c$ is equivalent to the existence of a fresh bit $s$ satisfying $R(a,b,s)$ and $R(\neg s,c,0)$. Indeed if $a=b$ the first forces $s=\neg a$, and otherwise choose $s=0$. This reduces 3-SAT. For counting, put $R(x_u,x_v,0)$ on each graph edge. True vertices form exactly a vertex cover, giving hardness by [Provan and Ball](https://doi.org/10.1137/0212053). Guessing just the bits and checking the rows proves membership in both classes.

In a successful row the equal pair gives the unique occupied edge, labelled 3 or 5. Common shape forces the same equal pair in every row. Indeed if two different edges have the same label, all three entries are powers of that exponent, contradicting Fermat’s Last Theorem. For different labels, the common endpoint is a fifteenth power, and the other endpoints are a cube and a fifth power. This gives a nonzero solution with exponents a permutation of $(3,5,15)$, excluded by Ryan’s Theorem 1 cited above since two pairwise gcds exceed one, the total gcd is one and all three exponents are odd. For each of three choices impose equality on that pair and inequality to the remaining entry in every row. These are affine equations over the two-element field. For a nonempty array the three cases are disjoint, so add their counts obtained by Gaussian elimination. For common terms a mixed column would share a prime with each other column, impossible. Thus every column is constant and only six nonmonochromatic patterns need checking. Any unused variables contribute free bits. $\square$
