# A uniform cutoff for primitive groups in the subgroup permanent problem

**Theorem.** Let $G$ be a primitive group of degree $n\ge29$ which does not contain the alternating group $A_n$. For any subfamily $\mathcal F\subseteq G$ and any Hermitian positive semidefinite $A$ of order $n$,
$$
       \sum_{g\in\mathcal F}\prod_{i=1}^n|a_{i,g(i)}|
                         \le\operatorname{per} A .
$$
In particular every subgroup of $G$ satisfies Lieb's generalized matrix-function inequality. The result holds also at degrees 25 through 28 with one possible exception, the degree-28 action of $\mathrm{Sp}_6(2)$ on cosets of the minus-type orthogonal group. No optimality of the cutoff is claimed.

By [the fifth-power capacity theorem](Radial.md) it suffices to find a base for $G$ of size at most $n/5$. Indeed a uniform translate is determining for $\mathcal F$ and uses each point with probability at most $1/5$. Here a base is a set whose pointwise stabilizer is trivial.

We use [Moscatiello and Roney-Dougal, Theorems 1 and 4.3](https://arxiv.org/pdf/2106.01219#page=18), with base-two logarithms. Their large-base class consists of groups
$$
       A_m^r\ \trianglelefteq\ G\ \le\ S_m\wr S_r
$$
in product action on $r$ coordinates of $k$-subsets of an $m$-set. In this note the group-theoretic input includes the classification results used in their theorems.

## Outside the large-base class

For $n\ge35$ their Theorem 1 gives $b(G)\le\lceil\log_2 n\rceil+1\le n/5$. To check the rounding, this holds first through 64, and on each subsequent interval $2^{j-1}<n\le 2^j$ use $5(j+1)\le2^{j-1}$ for $j\ge7$.

For $25\le n\le34$ their Theorem 4.3 gives $b(G)<\log_2 n+1$ apart from the binary affine cases, the specified symplectic actions and the natural Mathieu cases. This strict inequality suffices by integrality on $25\le n<32$ and on $32\le n\le34$. Here the affine exception has degree 32 and base size six. The Mathieu exceptions have degrees at most 24.

The minus-type symplectic action in dimension $2d$ has degree $2^{2d-1}-2^{d-1}$, giving only 28 in this interval. Indeed use the minus-type quadratic form $Q$ over the binary field given by $d-1$ hyperbolic planes and one anisotropic plane, with polar form $B$. The difference between its zero and one counts is $2^{d-1}(-2)$ by multiplication over planes. All forms with the same polar form have shape $Q+B(v,\cdot)$, and translation by $v$ shows that precisely those with $Q(v)=0$ have the same zero count as $Q$. Each of these is in the orbit by the symplectic map $x\mapsto x+B(v,x)v$. The stabilizer is the orthogonal group. This proves the asserted degree without enumerating actions.

## Large-base actions

By complements take $1\le k\le m/2$ and write $N=\binom{m}{k}$, so $n=N^r$. Equality $k=m/2$ with $m>2$ gives an invariant nontrivial partition by complementary pairs in each coordinate, excluded by primitivity. For $m=2$ and $n\ge25$, simultaneous complementation of all coordinates commutes with the action and its pairs give a nontrivial invariant partition. Thus $m\ge3$ and $k<m/2$.

On one coordinate there is an ordered list of at most $m-1$ distinct $k$-subsets distinguishing the underlying $m$ letters by membership. While two letters have equal membership patterns, add a subset containing one but not the other. This increases the number of pattern classes at each step. The list is a base for the full $S_m$ on subsets and has length at least two.

For $r=1$, $k=1$ is excluded by hypothesis. If $k\ge3$ then $m\ge7$ and $N\ge\binom m3\ge5(m-1)$. If $k=2$ then $m\ge8$. For $m\ge10$ we have $N\ge5(m-1)$. At $m=9$, take the six edges of three vertex-disjoint paths on three vertices. At $m=8$, use the five edges of a three-vertex path and a four-vertex path, leaving the last vertex isolated. In both lists all incidence patterns are different and the lengths meet the required bound.

For $r\ge2$ start with the list in one coordinate repeated identically down every column, making each row one point of the product action. Append $\lceil\log_2 r\rceil$ rows, entering the first or second subset of the list according to a different binary string for each column. A pointwise stabilizer must act trivially by the internal $S_m$ in each column by the initial rows. The final rows then force the column permutation to be trivial. The base size is at most
$$
             m-1+\lceil\log_2 r\rceil.
$$
For $r=2$, $m\ge5$ since $m<5$ would give $k=1$ and $n<25$. Now $5m\le m^2\le n$. For $r\ge3$ use $5(m+r-2)\le m^r\le n$, immediate at $m=r=3$ and preserved by increasing either parameter.

This proves the theorem. The argument requires transitivity only in the ambient group. It does not classify large imprimitive groups outside such ambient actions, or split characters of alternating groups.
