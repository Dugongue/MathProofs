# A geodesic count of halting degree on one abelian Cayley graph

Let $`G_n=G^{\boxtimes n}`$ be the ordinary strong power of a connected simple graph. Define $`b_n(G)`$ as the largest size of a set in $`G_n`$ on which every distinct pair has the same number of shortest paths. Neither that number nor the distances are prescribed.

**Theorem.** Using the fixed game of [Dave Goel, Theorem 1.1](https://hexagonmath.org/pdf/2612.03670v1#page=2), there is a finite undirected Cayley graph $`G`$ on an abelian group of exponent $`15`$, of diameter three and chromatic number three, for which

```math
\deg_T\left(\lim_n b_n(G)^{1/n}\right)=\mathbf 0'.
```

For all sufficiently large $`n`$, every maximizing set has pairwise distance three. The graph admits a partition into triangles and satisfies

```math
\alpha(G_n)=(|V(G)|/3)^n.
```

Thus the ordinary Shannon capacity here is an integer. The noncomputable quantity uses uniform geodesic multiplicity. The construction leaves open whether an individual ordinary capacity has halting degree.

## Realization of integral constraints

On a finite alphabet $`A`$ of size $`a\ge2`$ let $`w:A^2\to\mathbb Z^k`$ be symmetric with zero diagonal. Let $`D_n`$ be the largest size of a family in $`A^n`$ such that every pair $`x,y`$ satisfies

```math
\sum_{i=1}^n w(x_i,y_i)=0.
```

Call this condition balance. Concatenation implies that $`D_n^{1/n}`$ converges to its supremum. We construct a graph of the stated kind and an integer $`K`$ with two properties.

1. In $`G_n`$ the largest size of a set with all distinct pairs at distance three and exactly $`K^n`$ shortest paths per pair is $`D_n`$.
2. Every set counted by $`b_n(G)`$ of size greater than $`\max\{3^n,(n|V(G)|+1)^2\}`$ already satisfies the conditions in part 1.

In particular if the balance rate exceeds three then $`b_n(G)=D_n`$ for every sufficiently large $`n`$. This realization uses no undecidability input.

### Differences of letters

Let $`H`$ be the zero-sum hyperplane in $`\mathbb F_5^a`$, and put $`S=\{e_i-e_j:i\ne j\}`$ for the coordinate vectors $`e_i`$, after identifying $`A`$ with the index set. A set in $`H`$ whose nonzero differences all belong to $`S`$ is contained in a translate in $`\mathbb F_5^a`$ of $`\{e_i\}`$ or $`\{-e_i\}`$. In fact translate one point to zero. Two different remaining points $`e_i-e_j,e_r-e_s`$ differ by a member of $`S`$ exactly when $`i=r`$ or $`j=s`$, by comparing coordinates modulo five. A family of distinct ordered pairs sharing a first or second index pairwise must have one index in common on the same side throughout. This also gives the assertion for sets of size at most two.

Choose multiplicatively independent positive rationals $`r_1,\dots,r_k`$ whose numerators and denominators are one modulo $`24`$, so close to one that

```math
\rho(e_i-e_j)=\prod_{\nu=1}^k r_\nu^{w_\nu(i,j)}
\ \in (1/2,2).
```

For example take successive fractions $`(1+N)/(1+2N)`$ with $`N`$ a sufficiently large multiple of $`24`$ and of all earlier numerators and denominators. All those integers greater than one are pairwise coprime. Symmetry gives $`\rho(s)=\rho(-s)`$.

### A Cayley neighborhood specified by rows

Use the group

```math
\Gamma=H\times\mathbb F_3\times\mathbb F_3^m\times T,\qquad
T=\mathbb F_3^d,\qquad L=|T|.
```

Here $`d`$ is a large fixed even integer and $`m`$ will be chosen sufficiently large afterwards. Some binary strings $`v\in\{0,1\}^m`$ are assigned a label $`u_v\in H`$ and a subset $`T_v`$ equal to $`T`$ or $`\{0\}`$. Call these full and singleton rows respectively. Unassigned strings give no row. Take the closed neighborhood of zero to be

```math
B=\{0\}\cup\bigcup_v\{\pm(u_v,1,v,t):t\in T_v\}.
```

Distinct vertices are adjacent when their difference is in $`B`$. The second component gives a proper three-coloring. We will use full rows of label zero, giving an element of order three in $`B`$. Its cyclic subgroup and all its cosets are triangles. The color classes have size $`|\Gamma|/3`$, so the claimed independence numbers follow by taking products of a color class and of the triangle partition.

Write $`W(g)`$ for the number of ordered triples in $`B^3`$ summing to $`g`$, allowing zero steps. Identify $`H`$ with its first-factor copy. No nonzero $`h\in H`$ is a sum of two elements of $`B`$. Opposite signs would require identical binary strings and identical last components, canceling also the first components.

Put $`N_B=\sum_v |T_v|`$. Then for $`h\in H`$,

```math
W(h)=\mathbf 1_{\{h=0\}}(1+6N_B)
+\sum_v |T_v|^2
\left(\mathbf 1_{\{3u_v=h\}}+\mathbf 1_{\{-3u_v=h\}}\right).
\tag{1}
```

Indeed a triple with a zero step contributes only at zero. Besides the all-zero triple there are six orders for each pair of opposite nonzero steps together with zero. Otherwise all signs must agree by the second component. Three binary strings whose sum is zero in $`\mathbb F_3^m`$ are identical, so the triple must use one row. Its first two last components determine the third. For $`g\notin H`$, $`W(g)`$ is divisible by three. Cyclically rotating the three steps has no fixed point there, since $`3b\in H`$ for every $`b`$.

### Prescribing the counts

Choose a representative $`h`$ of each pair $`\{h,-h\}`$ of nonzero elements of $`H`$. Write $`b=|S|/2`$ and $`J=(|H|-1)/2`$. Fix $`L=3^d>100(J+1)`$ with $`d`$ even. Set $`M=2^m`$. Choose $`K`$ in $`[M,2M]`$ divisible by all denominators of the $`\rho(s)`$ and satisfying

```math
K\equiv1\pmod 3,\qquad (1-6b)K\equiv1\pmod 8.
```

These are compatible by the Chinese remainder theorem and such a choice exists for all sufficiently large $`m`$. For representatives $`h\in S`$, give label $`h/3`$ to

```math
\left\lfloor K\rho(h)/L^2\right\rfloor
```

full rows and to the remainder of $`K\rho(h)`$ modulo $`L^2`$ in singleton rows. For each representative outside $`S`$ use $`8\lfloor K/(8L^2)\rfloor`$ full rows of label $`h/3`$ and no singletons. Multiplication by three is invertible in $`H`$.

Let $`N`$ be the sum of row sizes so far. It is at most $`2JK/L+JL^2<K/12`$ for sufficiently large $`m`$. Since $`L\equiv1\pmod8`$ and $`\rho(h)\equiv1\pmod8`$ in the ring of rationals with odd denominator, we have $`N\equiv bK\pmod8`$. Thus $`K-1-6N`$ is positive and divisible by eight. Add

```math
\left\lfloor\frac{K-1-6N}{6L+2L^2}\right\rfloor
```

full rows of label zero. The remaining amount is divisible by eight since $`6L+2L^2`$ is. Use that remaining amount divided by eight in singleton rows of label zero. By (1),

```math
W(0)=K,\qquad W(s)=K\rho(s)\ \ (s\in S),\qquad
3\mid W(g)\ \ (g\notin S\cup\{0\}).
\tag{2}
```

Here the last congruence within $`H`$ follows from using only full rows outside $`S`$ for nonzero representatives. Each $`W(h)`$ with $`h\in H`$ exceeds one for large $`m`$.

The prescribed rows fit. There are at most $`N`$ rows with nonzero labels, at most $`K/(2L^2)`$ full rows of label zero, and a bounded number of singleton rows of label zero. Their total is less than $`M`$. For each full label prescribed, the number of full rows of that label is at least $`\eta M`$ for some $`\eta>0`$ independent of $`m`$, by the formulas and $`K-1-6N>K/2-1`$. The labels present on full rows include zero and one element of each pair of opposite nonzero elements of $`H`$.

### Arranging diameter three

We can assign the rows to binary strings so that every element of $`\Gamma`$ is a sum of three members of $`B`$. For a target $`(h,0,0,t)`$ use one full row with $`3u_v=\pm h`$ and the appropriate common sign. The three last components can then realize any $`t`$.

For the other targets it suffices, by negating if needed, to cover $`(h,0,z,t)`$ with $`z\ne0`$ and $`(h,1,z,t)`$ with $`z`$ arbitrary. In the first case seek three full rows indexed by $`x,y,v`$ with

```math
x+y+v=z,\qquad u_x+u_y+u_v=h.
```

In the second case seek

```math
x+y-v=z,\qquad u_x+u_y-u_v=h.
```

Repeated indices are allowed and last components remain free. The signs of the step labels in each of these two equations need some care, since only one label in each opposite pair has been guaranteed. We may instead split each prescribed number of full rows for a nonzero representative as evenly as possible between $`h/3`$ and $`-h/3`$. Formula (1) and every count are unchanged. This makes **every** label available on at least $`\eta' M`$ full rows for some fixed $`\eta'>0`$.

For either equation on binary indices and each $`z`$, there are at least $`(3/2)^m/9`$ candidate triples with pairwise disjoint sets of indices. Indeed choose a random solution by choosing a uniform binary triple independently in each coordinate subject to its ternary equation. For the plus equation there are two possibilities at residue zero and three at each other residue. The minus equation reduces to a plus equation by complementing the last bit and shifting the target. For each of the three indices any specified string has probability at most $`(2/3)^m`$. A maximal disjoint collection of $`q`$ triples uses at most $`3q`$ indices and every solution touches one of these, so $`1\le9q(2/3)^m`$.

Place the full rows randomly as follows. Independently at every index assign each label full status with probability $`\delta`$ per label, and leave the index empty otherwise, with $`0<\delta<\min\{\eta'/2,1/(2|H|)\}`$. The probability of exceeding any prescribed number tends to zero by the variance bound for a binomial random variable and a union bound over the fixed set $`H`$. For each candidate triple, the probability of having full labels satisfying its equation in $`H`$ is at least $`\delta^3`$. Even when indices repeat, the coefficients after grouping sum to three or one, so some coefficient is invertible modulo five. There is therefore a suitable assignment to its at most three indices. Disjoint candidates are independent. The probability of missing any equation is at most

```math
2|H|3^m(1-\delta^3)^{(3/2)^m/9},
```

which tends to zero. There is a placement with no shortages in the remaining inventory and no missing equations. Complete it to the prescribed counts arbitrarily on unused indices. This proves the upper diameter bound. The earlier two-step exclusion for $`H`$ gives equality.

### Exact recovery and free geodesic counts

In the strong power the closed-neighborhood matrix is the tensor power of that of $`G`$. Its cube counts walks of three steps allowing stays, with entry

```math
W_n(x,y)=\prod_{i=1}^n W(y_i-x_i).
```

The distance is the maximum coordinate distance, since one may pad shorter paths with stays. At distance three every counted walk is a shortest path.

Map $`i`$ to $`e_i-e_1`$ in $`H`$. Distinct letter images are at distance three. Equations (2) and multiplicative independence show that balanced words have mutual entry $`K^n`$. Conversely in any family with all distinct-pair entries $`K^n`$, every coordinate difference lies in $`S\cup\{0\}`$ since $`3\nmid K`$. In each coordinate the projected family thus lies in one coset of $`H`$ and, after translation within the ambient vector space, in a signed copy of the coordinate vectors by the difference observation above. Reading off their indices preserves distinctness. Symmetry removes the signs, and multiplicative independence in (2) gives balance. This proves part 1.

Suppose the common geodesic count is one. In an abelian Cayley graph a unique shortest path has all its steps equal, since interchanging two distinct steps would yield another walk of the same shortest length. This applies also in the strong power. At distance three the displacement would belong to $`H^n`$, where all three-step counts exceed one by (1) and the choice of rows. At distance one or two the displacement is a step or twice a step, so some coordinate has nonzero second component. Thus projection to the $`n`$ second components separates the family, bounding its size by $`3^n`$.

Now suppose the common count is $`c>1`$. All distances are two or three. Write $`U_n`$ for the square of the closed-neighborhood matrix of $`G_n`$ and $`D=|B|`$. Its diagonal is $`D^n`$ while the diagonal of $`W_n`$ is $`K^n`$, with $`D<K`$ by (1). On the family form matrices $`P,Q`$ by taking entrywise logarithms of $`U_n,W_n`$ and subtracting $`\log c`$ from each entry. For $`U_n`$ take the logarithms on a single coordinate first, filling zeros with arbitrary finite values, and sum over coordinate projections before the subtraction. This gives the correct logarithm at every positive entry. The same sum works without fillers for $`W_n`$.

Both ranks are at most $`R=n|\Gamma|+1`$ since each coordinate matrix has at most $`|\Gamma|`$ distinct rows. The entrywise product of $`P,Q`$ is diagonal since one walk count equals $`c`$ on each distinct pair. Its rank is at most $`R^2`$ by multiplying rank-one expansions. If the family is larger than $`R^2`$, the constant diagonal of this product must be zero, giving $`c=D^n`$ or $`c=K^n`$.

A pair at distance two has $`U_n`$ entry strictly below $`D^n`$ because the two closed neighborhoods, each of size $`D^n`$, are different. Hence all distances are three. Then $`Q`$ is itself diagonal with constant diagonal, and the rank bound forces $`c=K^n`$. This proves part 2.

## The fixed input

Take as letters the accepting question-answer records of the game of Goel's Theorem 1.1. For each player $`j`$ let $`X_j,Y_j`$ denote that player's question and answer bits. Set

```math
w_j(u,v)=\mathbf 1_{\{X_j(u)\ne X_j(v)\}}-\mathbf 1_{\{Y_j(u)\ne Y_j(v)\}}.
```

In a balanced family, equal question strings for a player give equal answer strings, since balance preserves Hamming distance. The resulting partial strategies extend to deterministic strategies. Distinct words give distinct joint questions. Hence $`D_n`$ is at most the maximum winning question count $`M_n`$.

The lower construction in [Goel, Section 4.2](https://hexagonmath.org/pdf/2612.03670v1#page=9) preserves these same distances. After fixing the action and colors, the players swapping the generator strings and the masked strings use fixed coordinate permutations and their inverses. The transport of $`X_g`$ to $`Y_g`$ and every probe report also permute positions. Fixed question strings have fixed reports across the family, and the bonus bits are copied. Thus every family used for that lower bound is balanced. The trivial action alone gives at least $`q^n`$ choices from bonus bits with $`q>8`$. The [matching upper bound in Section 4.3](https://hexagonmath.org/pdf/2612.03670v1#page=10) gives

```math
\sup_n D_n^{1/n}=\sup_n M_n^{1/n}=\lambda.
```

For $`m_0`$ players the winning probability is $`M_n/2^{m_0n}`$. The repetition exponent is $`m_0-\log_2\lambda`$, so $`\lambda`$ has the degree stated in that preprint by computable changes of variable in both directions. Since $`\lambda>3`$, the realization gives $`b_n(G)=D_n`$ eventually, proving the theorem.

There is also a delay consequence. For every total computable positive integer function $`F`$, for all sufficiently large $`j`$, no $`1\le n\le F(j)`$ has $`|n^{-1}\log_2 b_n(G)-\log_2\lambda|\le2^{-j}`$. For all sufficiently large lengths this follows immediately from $`b_n(G)=D_n\le M_n`$ and [Goel, Corollary 4.1](https://hexagonmath.org/pdf/2612.03670v1#page=10). The finitely many earlier lengths have a positive minimum error since $`\lambda`$ is noncomputable.
