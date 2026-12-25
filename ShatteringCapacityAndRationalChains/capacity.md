# A quadratic tradeoff for hidden Shannon capacity

## Statement

For a finite nonempty simple graph $F$ let $R_s(F)=\alpha(F^{\boxtimes s})^{1/s}$ and $\Theta(F)=\sup_{s\ge1} R_s(F)$. Two words in a strong product clash if at each position they agree or are adjacent. A code is a set of pairwise nonclashing distinct words. All logarithms are binary.

**Theorem.** Put $\lambda=\log N$. For every sufficiently large integer $N$ and every integer $h\ge1$ with $A=h+\log\lambda\le\lambda/10^4$, set $u=\sqrt{\lambda A}$. There is a chain of connected graphs on the same $N$ vertices, each obtained from the preceding one by removing a single edge, with the following properties.

1. There is a common independent set $I$ of size $b=2^{\lceil15u\rceil}$. The first graph has capacity $b$. The last graph has a code of rate at least $2^{\lambda/2-u}$ at some length $h<m\le128\lambda$. The capacity ratio is at least $2^{\lambda/2-17u}$.
2. For any $s\le h$ positive, any sequence of $s$ graphs from the chain and any auxiliary graph $B$ satisfying
   $$
   \bar\chi_f(B[Z])\le 2^u\alpha(B[Z])\qquad(\varnothing\ne Z\subseteq V(B)),
   $$
   the maximum code size in their strong product with $B$ is $b^s\alpha(B)$. Every code of size strictly greater than $b^s\alpha(B)-3b/4$ lies in $I^s\times V(B)$. Hence the actual lists above that cutoff agree. Here $\bar\chi_f$ is the fractional clique cover number. Every graph on at most $2^u$ vertices qualifies.
3. The best rates through length $m$, namely $P_m(F)=\max_{1\le j\le m}R_j(F)$, along the chain come within one of every real number in $[b,2^{\lambda/2-u}]$. The capacities have the same coverage property, possibly at different steps.

In particular, for fixed $0<\varepsilon<1/2$ one may take $h=\lfloor (\varepsilon/32)^2\log N\rfloor$ for all sufficiently large $N$. The ratio exceeds $N^{1/2-\varepsilon}$, and the auxiliary order allowance is at least $N^{\varepsilon/32}$. Indeed $u/\lambda\to\varepsilon/32$. With no auxiliary graph, the unique optimal code in every short product is $I^s$.

The key step in the argument is a strict minority test on the changed edges of a branch. It replaces simultaneous success at every incident edge by one positively associated event per branch. The cost in the logarithm of the short-code bound drops from a term of order $d^2h$ to one of order $dh$, for branch degree $d$. This improves the sufficient prefix length from cubic to quadratic in the exponent loss in the comparison with Premkrishna's theorem below. His additional equality of Lovász numbers is not asserted here.

## 1. An incidence system

Let
$$
d=\lfloor\sqrt{\lambda/A}\rfloor,\quad M=64d^2h,\quad m=2M,\quad
k=\left\lfloor\frac{\lambda-\log(2m)}d\right\rfloor,\qquad L=2^k.
$$
Thus $d\ge100$, $m\le128\lambda$, $k\le2u$, and $d+\log(2m)\le2u$ for all sufficiently large $N$, uniformly in $h$. In particular $k\ge1$.

There is a $d$-regular bipartite multigraph on two classes of $M$ labels each such that every set of $a\le h$ labels spans fewer than $2a$ edges for $a>0$. Take $d$ independent uniform perfect matchings. For a fixed set, any $2a$ selected matching slots on its left have probability at most $(a/M)^{2a}$ of all hitting its right, by sampling without replacement within each matching. The probability of any violation is at most
$$
\sum_{a=1}^h {2M\choose a}{da\choose 2a}(a/M)^{2a}
\le \sum_{a=1}^h (e^3 d^2 a/(2M))^a<1.
$$
All parallel edges receive distinct names. Write $E$ for the edge set.

If label $v$ is used $n_v$ times in a list of length $s\le h$, then
$$
\sum_{vw\in E}\min(n_v,n_w)\le 2s.
$$
Indeed each positive integer level $i$ contributes the number of edges spanned by $\{v:n_v\ge i\}$, and the sizes of these sets sum to $s$.

## 2. A strict minority rule

Assign independent fair bits to pairs $(e,\{x,y\})$ for $e\in E$ and distinct $x,y\in[L]$. Each left endpoint reads the bit itself, and the right endpoint reads its complement. The graph $X_v$ at label $v$ has one vertex for each assignment of letters to its $d$ incident edges. Distinct vertices are adjacent if, among the edges on which their assignments differ, strictly fewer than half of the readings are one. Reading a tie as nonadjacency is essential.

There is always a code of size $L^{md/2}$ in the product of all branches, one of each. Assign a letter to each edge and use that letter at both ends. If two assignments differ, each changed edge contributes one in total across its ends. If the words clash, every label incident to a change sees strictly fewer ones than half its changes. Summing gives strictly fewer ones than the number of changed edges, a contradiction.

## 3. One orientation per edge

A template has $s\le h$ rows, each labeled by a vertex of the multigraph, with any subset of its incident edges retained. The product uses the strict minority rule restricted to the retained coordinates in each row. Empty rows have a single possible value. Suppose every edge present is used at only one of its endpoints over all rows. Repetition at that endpoint is arbitrary.

For a tuple of letters its support is the set of pairs $(e,x)$ appearing in its retained slots. Set $T=\lceil 4^h\lambda^4\rceil$. With positive probability no such template contains a code of size $T$ with pairwise disjoint supports.

To prove this, fix a template and $T$ candidate tuples with disjoint supports. For a pair of tuples, every retained coordinate differs. In a row with $r>0$ slots the chance of a strict minority of ones is at least $1/4$. For odd $r$ it is $1/2$, and for even $r\ge2$ the central binomial probability is at most $1/2$ by the successive ratio $(r+1)/(r+2)$. Empty rows clash automatically. Orient each random variable by the sole endpoint used in the template. The clash events of all rows are decreasing in these independent variables, even with repeated rows and letters. Thus their intersection has probability at least $4^{-s}$. For completeness, two decreasing indicators have nonnegative covariance by induction on the number of bits. Condition on the last bit and apply induction, then use that the two conditional means are both decreasing functions of that bit. Iterating on intersections gives the product bound.

Distinct unordered pairs of candidate tuples use disjoint sets of random variables. Indeed each pair of symbols on a named edge identifies the two tuples by disjointness of supports. Consequently the probability of a code is at most $\exp(-4^{-h}{T\choose2})$. There are at most $h(m2^d)^h$ templates and at most $L^{dhT}$ ordered choices per template. The natural logarithm of the total count is $O(\lambda^2 T)$, whereas $4^{-h}{T\choose2}\ge\lambda^4 T/3$ for large $N$. This proves the assertion. Fix a realization with this property.

Any such template with $t$ slots has code size at most
$$
(T(dh)^2)^t.
$$
For $t=0$ this holds directly. Otherwise a maximal disjoint-support subfamily of a code has fewer than $T$ tuples. Every tuple meets its union of supports, of size below $Tt$. Group tuples according to a chosen meeting symbol and a slot containing it. There are at most $Tt^2$ groups. Within each group delete that fixed slot. This preserves the code injectively, because a common letter contributes neither a change nor a reading. Induction proves the bound.

## 4. From templates to the whole graph

For a product of $s\le h$ branches, fix the letters at every occurrence of the less frequent endpoint of each edge, breaking ties arbitrarily. This partitions any code into at most $L^{2s}$ classes by Section 1. Within a class, deleting the fixed slots again preserves every separation and leaves a template with one orientation per edge. Its code bound gives
$$
\alpha(X_{v_1}\boxtimes\cdots\boxtimes X_{v_s})
\le L^{2s}(T(dh)^2)^{ds}.
$$

Write $Y$ for the complete join of all branches and a padding clique of order $N-b-mL^d$. This order is positive since $mL^d\le N/2$ and $b<N/2$. A complete join adds all edges between distinct parts. Partition codes according to the part used at each position. Padding positions can be deleted within each class since they cannot separate words. Thus
$$
\alpha(Y^{\boxtimes s})\le ((m+1)L^2 (T(dh)^2)^d)^s\le 2^{12us}.
$$
Indeed $\log(m+1)\le u$, $2k\le4u$, and $\log(T(dh)^2)\le 2h+6\log\lambda+1\le7A$ since $dh\le\lambda$. Also $dA\le u$.

Join $Y$ completely to the edgeless set $I$. This is the final graph. Start instead with the same join with $Y$ made a clique, and remove the extra edges one by one. All graphs stay connected. The first graph has a partition into $b$ cliques by placing all outside letters with one member of $I$, so every power has rate $b$. The last graph has $R_m\ge L^{d/2}\ge 2^{\lambda/2-u}$ by Section 2. This proves the first assertion.

## 5. Stability and interpolation

Take a code in any product as in the second assertion. For $y\in I^s$ write $A_y$ for its auxiliary letters over $y$. Each word with a nonempty set $S$ of outside positions sends charge $b^{-|S|}$ to every $y$ agreeing with the word off $S$ in the first $s$ positions. Its total charge is one. Let $Z_y$ consist of auxiliary letters of words charging $y$. They must each be distinct from and nonadjacent to every element of $A_y$, since the join prevents separation there. Hence $|A_y|+\alpha(B[Z_y])\le\alpha(B)$, with the empty graph assigned independence number zero.

For any fixed $S$ and clique in $B[Z_y]$, the charging words with that outside set and auxiliary letter in that clique project injectively to a code on $Y^{\boxtimes |S|}$. Covering fractionally by cliques (nonnegative weights summing to at least one at each vertex) bounds the entire charge at $y$ by
$$
2^u\alpha(B[Z_y])\big((1+2^{12u}/b)^s-1\big)
\le 2h\,2^{-2u}\alpha(B[Z_y])\le\tfrac14\alpha(B[Z_y]).
$$
Here $h2^{-3u}\le1$ and $e^z-1\le2z$ on $[0,1]$. Every charged string therefore loses at least $3/4$ against its budget $\alpha(B)$. One outside word charges at least $b$ strings. Summing proves the second assertion, including attainment by using all strings with one fixed maximum auxiliary code.

Finally, let $F'$ be obtained from $F$ by deleting one edge and mark one of its endpoints. Partition a length-$s$ code on $F'$ by the set of positions occupied by that endpoint. Deleting those positions gives a code on $F$ because the remaining alphabet avoids the endpoint. Thus
$$
\alpha((F')^{\boxtimes s})\le\sum_{j=0}^s {s\choose j}\alpha(F^{\boxtimes j})\le (1+\Theta(F))^s,
$$
where the zeroth power has one vertex. For every $s\le m$ the same estimate holds with $P_m(F)$ in place of $\Theta(F)$. Thus both $\Theta$ and $P_m$ are nondecreasing along the chain with jumps at most one. Taking the first step at which each quantity reaches a prescribed target gives the third assertion.


## Sources and scope

- Shrish Premkrishna, [A polynomial gap in Shannon capacity hidden for logarithmically many powers](https://github.com/ShrishPremkrishna/shannon-capacity-logarithmic-prefix/blob/main/paper/logarithmic-prefix.pdf), December 21, 2026, Theorem 1.1 and Sections 4, 6–9. The sparse incidence system, the opposite endpoint construction and the use of supports follow this approach. The branch adjacency rule, its correlation proof and the resulting parameter balance differ. The paper is distributed under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/).
- Noga Alon and Eyal Lubetzky, [The Shannon capacity of a graph and the independence numbers of its powers](https://arxiv.org/abs/cs/0608021), 2006, for disjoint supports in random graph powers.
- [Computability of Shannon capacity after a long sequence of exact powers](https://itsdavis.com/solved-conjectures/results/shannon-capacity/initial-powers/), Solved Conjectures, for charging in complete joins.
- David Ganz, [The arithmetic of Shannon capacity and the delay of zero-error gains](https://hexagonmath.org/2612.02558v1), Sections 17 and 23, and [Universal inequalities for zero-error codes, Shannon capacity and field bounds](https://hexagonmath.org/2612.03090v1), Section 5, for stability under auxiliary products and counting repeated roles.

All construction and probability estimates used here are proved above. The theorem gives a sufficient prefix scale. No optimality or exhaustive priority claim is made.
