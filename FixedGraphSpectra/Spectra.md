# One fixed graph can read every nondeterministic exponential-time spectrum

The input to each decision problem below is a single positive integer written in binary. All graphs, caps, denominators and thresholds are fixed. The graph may depend on the language. In particular **one** connected cubic graph of arbitrarily prescribed minimum girth suffices for an NEXP-complete problem. The limiting value is a known integer and even the numerator error is bounded by 47.

Write NE for nondeterministic time $2^{O(n)}$ and NEXP for the union of nondeterministic time bounds $2^{n^{O(1)}}$. Take any language $L$ in NE. For a binary string $x$ let $t(x)$ have binary expansion $1x1$. These are precisely the odd integers at least three, with leading zeroes of $x$ preserved.

## 1. Exact packing spectrum

For any minimum girth $g\ge3$ we construct $d\ge2$, a connected simple cubic graph $X$ of girth at least $g$, and an integer $Q$. Let $M_X(m)$ be the maximum total rank of orthogonal projections in dimension $m$ annihilating each other on edges. Zero projections are allowed. Over each of $\mathbb Q,\mathbb Q(i),\mathbb R,\mathbb C$ with standard forms the same formula holds. Set
$$
 s_x=8t(x)^d,\qquad B(m)=\min\{m,32+((m-8)\bmod16)\}.
$$
Use least nonnegative remainders. For $m\ge1$,
$$
 \delta(m)=Qm-M_X(m)=
 \begin{cases}
 24+j& m=s_x+j,\quad 0\le j<16,\quad x\in L,\\
 B(m)&\text{otherwise}.
 \end{cases} \tag{1}
$$
A second graph $H$ with cap $q\ge48$ gives exactly the same formula for these models and for arbitrary idempotent packings over every field of characteristic different from two. For idempotents require both ordered products zero on every edge. The graph $H$ has a partition into $q$ cliques.

In particular $1\le\delta(m)\le47$ and the supremum of $M_X(m)/m$ is exactly $Q$, never reached. At $s_x$ the two possible deficits are 24 for membership and 32 for nonmembership.

**Proof.** On unary input $t$, check whether $t=t(x)$ and run the machine for $L$ on $x$. Its time is polynomial in $t$. By the [grid theorem and table construction](Grid.md), a fixed finite system of word equations and commuting sign tables has positive loss in every nonzero solution, with loss one exactly in dimensions $t(x)^d$ for $x\in L$. The good idempotent is $I-B$ for the grid root $B$. These statements hold even in the nonsymmetric model in odd characteristic or characteristic zero. In the positive cases the good idempotent is coordinate in a rational permutation and sign witness.

Use the construction of [Clock, §3](../BoundaryProfilesAndQueries/Clock.md) with this system replacing its computation. We detail the comparison to ensure that no other dimension interferes. We use [FR, §§1–4](../MeasurementExtremaAndRankProfiles/rank.md) for the following facts.

* The auxiliary cyclic system has minimum loss one in odd dimension and two in positive even dimension. It has coordinate good idempotents at these minima.
* The eightfold lift takes the word identities and tables to commuting sign tables. A full realization restricts to eight equivalent copies on the base signs, and every witness needed here lifts with all base ranks multiplied by eight. Our word equations hold on the entire space, so only the unrestricted case of the controlled comparison is used.
* Encode each sign by a two-vertex clique and each table by a clique of its permitted rows, joining each row to all contradictory declarations. Full rank sums in every clique give the tables, and conversely joint eigenspaces give full clique packings.

For each system use 48 disjoint copies of its encoding. Add three singleton cliques for the grid, four for the cyclic system, each joined to the bad vertex of its own system in all copies. Pad by isolated vertices to the same clique count $q\ge48$. Take the complete join of the two resulting graphs and an independent set of size $q-1$. Align their clique lists to get the claimed partition of $H$.

By the join formula of FR §1, minimize loss by splitting the dimension between the three parts. The independent part costs one per dimension. It and the cyclic part attain $B(m)\le47$ by using either just the former or the largest odd $u$ with $8u\le m$ in the cyclic construction at size $8u$, filling the remainder independently. Thus in an optimal split each occupied system has a full copy, since otherwise its copies alone cost at least 48. Its size is a multiple of eight, and every added singleton has image in the full copy's good image. So the grid costs at least 24 times its base loss and the cyclic part at least 32 times its base loss. Two occupied systems, or a base loss greater than one, are impossible. All the surviving costs are attained by repeating identical witnesses and using their good projections at the singletons.

At $m=s_x+j$ with $j\ge0$, the baseline is $32+(j\bmod16)$ since $s_x\equiv8\bmod16$ and $s_x\ge72$. The cost $24+j$ beats it exactly for $j<16$. Such windows are disjoint. This proves (1) for $H$. In characteristic two the magic-square estimate of FR §4 costs at least a quarter of the dimension per copy, so the independent set alone is optimal. Taking the best field cannot improve (1).

For orthogonal packings apply NuShen's [Boundary Domains II, Theorem 8.1](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Boundary-Domains/II/paper.pdf#page=14). The conversion adds a fixed integer to the normalized score at every order. Add the same integer to $q$ to obtain $Q$. This proves the cubic assertion.

## 2. Three further readings

**Equal ranks and fitting.** On $H$ with $n$ vertices use the transfer graph of FR §1. Take a clique of $n$ private vertices, one per original vertex, each adjacent to all original vertices except its own, and a new vertex adjacent just to the original vertices. Let $D(r)$ be the least ambient dimension of a packing with all ranks $r$, or the least block fitting rank at block size $r$ on the complement. In the former case take real or complex orthogonal projections, and in the latter any fixed fitting field of characteristic different from two or the best field. FR §1 gives in all cases
$$
 D(r)=nr+\min\{m:qm-\delta(m)\ge r\}.
$$
Thus the unattained infimum of $D(r)/r$ is $n+1/q$, and
$$
 1\le E(r)=qD(r)-(qn+1)r\le q+46 .
$$
Indeed for the minimizing $m$, $E=qm-r\ge\delta(m)$, and if $m>1$ the preceding order fails, giving the upper bound. For $r_x=qs_x-24$,
$$
 D(r_x)=nr_x+s_x+1_{x\notin L}.
$$
The preceding order is too small even without loss, the indicated order works exactly on acceptance, and the next always works. This gives the same one-unit test for fractional Haemers approximants over the stated fields and for projective rank approximants.

**A single edge.** Apply [Bounded rank at one missing edge](../BoundaryProfilesAndQueries/Edge.md) to $H$. Its only witness requirement beyond the clique partition is that the slack projections can be placed on disjoint coordinate sets by independent permutations. Here their total rank is $\delta(m)\le m$ and at the displayed optimum all losses are coordinate losses at singletons or in the independent part. Thus the same proof gives feasible dimensions exactly $8m$ with minimum rank of the designated compression $4\delta(m)$. The threshold 96 reads membership at $8s_x$.

**Alternation conflicts.** By NuShen's [Boundary Domains I, Theorem 2.1](https://github.com/NuShen1337/Math/blob/2c8e1cd5915f674b67f8ca016aede3349c0ffa0a/Boundary-Domains/I/paper.pdf#page=5), the conflict graph of a fixed signed acyclic instance preserves the packing score of $X$ order by order. This applies to the packing parameter of the conflict graph, without identifying it with classical query complexity.

## 3. Complexity at a fixed graph

For any fixed finite field of odd characteristic the class of languages
$$
 \{x:M_H(8t(x)^d)\ge 8qt(x)^d-24\},
$$
as $H,q,d$ vary, is exactly NE. Even restricting to $q$-clique partitions with $1\le qm-M_H(m)\le47$ for every positive $m$ suffices. The inclusion into NE follows by guessing all idempotents and checking products and ranks in time polynomial in the dimension. The reverse inclusion is (1). The analogous fitting test $D(r_x)\le nr_x+s_x$ gives the same characterization by guessing a fitting matrix. These are characterizations by a family of fixed graphs, not claims of an efficient recognition procedure for the promises.

Choose $L$ to be bounded nondeterministic acceptance with input consisting of a machine, its input, and a unary parameter $h$ allowing $2^h$ steps, in a fixed self-delimiting encoding. Universal simulation has polynomial overhead in the step limit and input size, so this language belongs to NE. It is NEXP-complete under polynomial-time many-one reductions by taking $h$ to be a polynomial upper bound on the logarithm of the simulated time. Both maps $x\mapsto s_x,r_x$ are polynomial time on binary representations.

For this choice, even on **all** positive orders the tests $\delta(m)\le24$ and $E(r)\le24$ are NEXP-complete for every indicated model. So are the tests of equality to 24. To see the upper bound, below the first possible window use the explicit baseline. Above it, the packing test requires exactly an accepted start. For the equal-rank test compute $m=\lceil r/q\rceil$. The correction can be at most 24 only at this order, since $q>24$. Check whether $\delta(m)\le qm-r\le24$, adding $qm-r=24$ for equality. Outside the finite initial segment this again requires an accepted start. Checking the power and decoding $x$ takes polynomial time in the bit length, followed by the NE test. The single-edge and conflict readings inherit the packing test with the indicated scalings, rejecting infeasible dimensions. This upper bound uses the exact formulas, including over rational fields.
