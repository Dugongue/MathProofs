# Shannon capacity with an average budget on tensor cuts

[ProofAtlas 275](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json) asks for a uniform algorithm approximating the Shannon capacity of any finite graph. We give such an algorithm under either of two average budgets. A separate bound on every tensor rank is unnecessary. We show exactly what extra uniformity would settle the unrestricted question, and prove that even a budget proportional to the logarithm of the alphabet size cannot work in general.

The starting points are [Alon and Lubetzky on the initial powers](https://arxiv.org/abs/cs/0608021), their [modular construction](https://arxiv.org/abs/math/0608083), and the polynomial evaluation construction in *A square-root gap after any fixed prefix of the independence series*. We include the argument needed from that construction. For an approach through finite automata see [Meiburg](https://arxiv.org/abs/2403.10985). The budgets below concern the code tensor itself. All logarithms in the rate formulas are binary.

## 1. Two computable rates

For a nonempty simple graph $G$ with $q$ vertices let $a_n=\alpha(G^{\boxtimes n})$. A code is a nonempty set of words for which each distinct pair has some coordinate with distinct nonadjacent entries. Put $c=\log\Theta(G)=\sup_n n^{-1}\log a_n$.

Take a rooted full binary tree on $n$ labeled leaves, one per coordinate. Both edges out of its root are charged. A single leaf has no charge. In either model let $R$ be the reward and $D$ the sum of the edge charges.

* **Rank model.** Use a tensor with support a code, with arbitrary nonzero weights on its support. Its reward is the logarithm of the support size. Each edge costs the logarithm of the matrix rank of the flattening across its cut. Use a specified finite field, the reals or the complex numbers.
* **Entropy model.** Take a complex unit vector supported on a code. Its reward is the Shannon entropy of its squared coefficient magnitudes. Each edge costs the entropy of the squared singular values across its cut. These sum to one. This is just a way of measuring a classical code with complex amplitudes. The channel and decoding criterion stay classical.

Let $C(B)$ be the supremum of $R/n$ with $D/n\le B$ in the chosen model. Define $L_m(B)$ by taking the convex hull of all points $(D/n,R/n)$ of lengths at most $m$ and maximizing the second coordinate with first coordinate at most $B$.

**Theorem 1.** For every integer $h\ge1$ and $B\ge0$,

$$
 L_{2^h}(B)\le C(B)\le L_{2^h}(B)+B/h,\qquad
 C(B)\le\log a_1+B/2. \tag{1}
$$

The coefficient $1/2$ is best possible in both models. For rational $B$ the rates are uniformly computable. In fact they are nondecreasing, concave and $1/2$-Lipschitz. For the rank model a budget $B$ permits a geometric mean of the edge ranks up to $2^{nB/(2n-2)}$ at length $n>1$.

## 2. Splitting and recombining codes

A cut gives two smaller codes by fixing the complementary letters on each side. In the rank model, for a flattening of rank $r$ choose a column with maximum support $u$ and a row with maximum support $v$. A basis of $r$ columns covers every occupied row, so the support has size at most $ruv$. The two slices thus lose at most $\log r$ of combined reward. Every remaining edge rank can only decrease under a fixed slice.

In the entropy model, for each side sample the complementary word from its marginal, then take the normalized conditional vector. With $X,Y$ the outcomes on the two sides, the expected new total reward is

$$
 H(X\mid Y)+H(Y\mid X)=H(X,Y)-I(X;Y).
$$

By [Holevo's bound](https://cs.uwaterloo.ca/~watrous/TQI/TQI.double.5.pdf), $I(X;Y)$ is at most the cut charge. Indeed measuring one side prepares an ensemble of pure states on the other with average state the corresponding reduced density matrix. Every retained edge charge decreases in expectation or stays fixed. All measured coordinates lie on one side of that edge, so the reduced density matrices on the opposite side average to the old one. Use entropy concavity and equality of the two entropies of a pure state across a cut.

In either procedure remove the split edge, discard empty branches and suppress unary vertices. Each retained edge can be represented by a distinct original edge with its cut restricted to the remaining leaves. These comparisons also hold if some cuts have the same restriction. One may keep the original edges marked until all splits are done, using zero for a cut with an empty side. Applying the argument conditionally at each split bounds expected total losses by the sum of the initial charges on the chosen edges.

Split at the root and repeat inside each child. At each binary split the two child cuts in the current tree have equal charge. The reward loss is bounded by half their sum. Each original edge pays once, in expectation in the entropy model, and a single letter has reward at most $\log a_1$. This proves the second bound of (1).

Next classify edges by depth of the child modulo $h$. One class has cost at most $D/h$. Remove it. Each remaining component has at most $2^h$ original leaves since a run of $h$ consecutive depths includes a removed edge. The expected aggregate reward on the pieces is at least $R-D/h$ and their expected total cost is at most $D$. Weight the resulting points by their leaf counts divided by $n$, and average over outcomes. This gives the upper estimate in (1).

Conversely take tensor products on disjoint coordinates, attaching the component roots to a new binary tree. Products preserve the code condition. All new cuts separating whole factors have rank one and entropy zero. Costs and rewards add. Rational proportions of total length are realized by replication. Arbitrary proportions are approached using a vanishing proportion of a zero-cost one-letter code for slack if necessary. At zero budget use only zero-cost factors. This proves the lower estimate and concavity. The one-letter optimum gives $C(0)=\log a_1$, so the second bound and concavity imply the Lipschitz assertion. The same argument applies to every $L_m$.

## 3. Effective finite optimization

In the rank model enumerate finite supports, trees and rank profiles. For finite fields use exhaustive search. Over the reals or complex numbers, exact support and rank are polynomial conditions on entries and minors, decidable by real quantifier elimination, separating real and imaginary parts when needed. The cost per letter is the logarithm of an integer divided by a positive integer. Equality of costs and comparisons with rational budgets reduce to integer powers. Thus finite hull optimization is effective by considering single points and line segments.

In the entropy model enumerate independent sets and trees and allow zero coefficients within each listed set. This gives finitely many compact spheres. Their two functions are effectively uniformly continuous. For instance reduced matrices are polynomial in real and imaginary parts, their ordered eigenvalues satisfy the Hermitian eigenvalue perturbation bound, and $-x\log x$ extends effectively continuously to zero. One can use $-x\log x\le 2\sqrt x$ near zero and a derivative bound away from it. Normalized rational grids therefore give arbitrarily fine effective nets. Round the costs and rewards of net points to nonnegative rationals, including the one-letter optimum to the same precision at exact cost zero. If the resulting set approximates the point set within $\delta$ in both directions in maximum norm, so do their convex hulls. At budget $B+\delta$ the approximate optimum lies between $L_m(B)-\delta$ and $L_m(B+2\delta)+\delta$. The Lipschitz bound controls the remaining error, including at zero.

Choose $h$ so that $B/h$ is below half the desired error, then approximate the finite hull to the other half. No practical search size is asserted.

**Corollary.** In either model, uniform computability in problem 275 is equivalent to the existence of a computable integer budget $B(q,t)$ such that every graph on $q$ letters satisfies

$$
 C(B(q,t))\ge c-2^{-t}.
$$

Indeed each finite code with uniform amplitudes achieves its full log size at finite cost. If $c$ is computable, search for a finite code within a strict tolerance, then take a maximum budget over the finitely many labeled graphs. A balanced tree costs at most $n\lceil\log n\rceil\log q$ in total by summing the subtree leaf bounds at each depth. Conversely use (1) and the given budget. Passing between the log and ordinary capacity is effective on $[1,q]$. The budget search without the assumed algorithm remains open.

## 4. Sharpness of the one-letter estimate

For large $s$ take distinct primes $p,p'$ between $\sqrt s$ and $4\sqrt s$, both strictly above $\sqrt s$, by Bertrand's postulate. Form a disjoint union of two graphs on binary strings of length $s$. In each graph join distinct words if the corresponding prime divides their Hamming distance. The length-two words carrying the same string once in each component form a code of size $2^s$, since $pp'>s$. Its diagonal tensor has $R=s$ and $D=2s$ in both models using equal nonzero magnitudes where applicable.

In the component at $p$, the matrix with entries $1-\operatorname{dist}(x,y)^{p-1}$ over the prime field is one on the diagonal and zero on distinct nonadjacent pairs. Its rank bounds independence and is at most $\sum_{j\le p-1}\binom{s}{j}$ by multilinear expansion in $x$ for fixed $y$. The same applies at $p'$. Hence $\log a_1=O(\sqrt s\log s)=o(s)$. The ratio $(R-2\log a_1)/D$ tends to $1/2$. By taking products with one-letter codes at zero cost, the same slope is approached at every fixed positive budget as the graph varies.

## 5. Large cost is sometimes necessary even per alphabet bit

For arbitrarily large $h$ there are graphs on $q$ vertices with a code of length $m=3\cdot 2^h-1$ and rate above $(\log q)/4$, but **every** code tensor of any length with rate at least $(\log q)/5$ in either model satisfies

$$
 D/n\ge (h/6)\log q. \tag{2}
$$

Thus no universal constant times $\log q$ permits approximation even to fixed small relative error in log capacity. The balanced-tree cost of the displayed length-$m$ witness is within an absolute factor of (2). In particular the $B/h$ error in (1) has the correct order uniformly over graphs and budgets. To see the last assertion put $B=\lceil\log m\rceil\log q$ and use the short-code bound below.

Here are details of the graph construction. Fix $k=2^h$, $d=k$, $D_0=2d-1$ and $m=k+D_0$. Give each $k$-subset $S$ of $[m]$ its own prime $p_S$. Fix $D_0/(D_0+1)<a<1$. Let $M_S$ be the least power of $p_S$ at least $L^a$, with $L$ a large integer.

For any fixed constant $C_0$, eventually no nonzero integer polynomial $f$ of degree below $D_0$ and coefficient norm at most $C_0L$ can have each $f(i)$ divisible by some $M_{S(i)}$ with $i\in S(i)$. Otherwise pass to a fixed assignment along an unbounded sequence. The groups of indices assigned to each prime have size at most $k$. Removing any one group leaves at least $D_0$ evaluations.

Choose a minimal-dimensional rational subspace of coefficient vectors with such examples for unbounded $L$. In integral lattice coordinates of dimension $t$, let $r_S$ be the rank of the evaluations assigned to $S$ on this subspace. Removing any group leaves spanning forms by interpolation. Thus $\sum r_S\ge t+1$ by removing a positive-rank group. At each prime use $r_S$ independent assigned evaluations completed by coordinate forms to an independent system. At infinity use coordinates. The product of all the corresponding absolute values is

$$
 O(L^{t-a\sum r_S})=O(L^{-\epsilon})
$$

for some $\epsilon>0$. The integral coordinates have norm $O(L)$ and must be unbounded since a fixed nonzero polynomial cannot vanish at all the evaluation points. For $t=1$ the product formula already gives a contradiction, since all forms are nonzero rational multiples of the coordinate. For $t>1$ the [finite-place Subspace Theorem](https://pub.math.leidenuniv.nl/~evertsejh/dio2011-padicsubspace.pdf) puts the vectors in finitely many proper subspaces, contradicting minimality.

Choose an integer $Q$ large depending on $k$ and put $b=1+(Q-1)\sum_{j=0}^{d-1}m^j$. Form a disjoint union of $m$ graphs on the strings $\{0,\ldots,b-1\}^L$, so $q=mb^L$. In component $i$ join distinct strings if some $M_S$ with $i\in S$ divides their squared Euclidean distance $z$.

At a length $j\le k$ fix the sequence of components and take one $S$ covering them all. The matrix testing $M_S\mid z$ fits each selected component, meaning it has diagonal ones and zeros on distinct nonedges. Over the field of $p_S$ elements this test is

$$
 \binom{z+M_S-1}{M_S-1}\pmod {p_S}.
$$

Indeed reduce the exponent of $(1+X)^{z+M_S-1}$ modulo $M_S$ for the coefficient of $X^{M_S-1}$ using $(1+X)^{M_S}=1+X^{M_S}$. The integer matrix has rank over that field at most its rational rank before reduction. Expansion in one string bounds the latter by $U_S=\binom{L+2M_S-2}{2M_S-2}$. Tensoring the fitting matrices gives an identity submatrix on each code in this component sequence. Summing over sequences gives $a_j\le(m\max_S U_S)^j$. As $L$ grows with all other parameters fixed, $\log U_S=O(L^a\log L)$. In particular $L_k(B)\le(\log q)/30$ for every budget once $L$ is large enough.

For a long code send $L$ polynomials of degree below $d$ with coefficients in $\{0,\ldots,Q-1\}$. At coordinate $i$ send their evaluations at $i$ in component $i$. For two messages the sum of squares of the polynomial differences is a nonzero polynomial of degree below $D_0$ with coefficients $O_{d,Q}(L)$. The divisibility obstruction above separates them. Thus the code has size $Q^{dL}$. The ratio of its rate to $\log q$ tends to $(d/m)\log Q/\log b$, above $1/4$ for large enough fixed $Q$. Now (1) gives (2). This existence argument provides no computable uniform cutoff on $L$ from the Subspace Theorem.

## 6. Finite checks

The accompanying [checks](Checks.md) use the Universal Engine to count codewords by constrained graph optimization and verify a mixed square basis for the equality tensor of a two-use pentagon code. The latter is the order-three tensor obtained by adding a message label to each transmitted pair. Relabeling the second output aligns the two symbol indices. The checks also test the sharpness construction and the tree splitting inequality on small supports. They establish finite instances only.

**Exact two-use example.** For the pentagon $G=C_5$ the finite hull in both models satisfies

$$
 L_2(B)=1+\left(\tfrac12\log 5-1\right)\min\{B/\log 5,1\}.
$$

Indeed two adjacent rows of a code in the square contain, together, at most two words since their second symbols must form an independent set with no repetitions. Summing cyclically gives size at most five. Equality forces every adjacent sum to be two, so each row contains one word by oddness. The same holds for columns. Thus any size-five support is a permutation, and the rank cost per letter is $\log 5$. In the entropy model the cost per letter is the entropy of the word distribution, twice the rate. In either case these points lie below or on the line joining the zero-cost product code to the uniform five-word code $(i,2i\bmod 5)$. All smaller supports have rate at most one. Convex mixing attains the formula.

## 7. Faster truncation under a maximum rank bound

In the rank model suppose instead that every edge rank is at most $r\ge1$. Write $C_r$ for the supremum of the rates and $U_m$ for the best rate among lengths at most $m$ with the same constraint. For every integer $b\ge1$,

$$
 U_{2b-1}\le C_r\le U_{2b-1}+\frac{\log r}{b}.
$$

While the remaining rooted tree has at least $2b$ leaves, choose a deepest vertex whose descendants include at least $b$ leaves. Each child subtree has fewer than $b$ leaves, so the selected block has between $b$ and $2b-1$ leaves, and it is proper. For $b=1$ take a single leaf. Cut the block off using Section 2, then continue in the remainder. Restriction preserves the maximum rank bound, including after suppressing unary vertices. At most $n/b$ cuts are needed, each costing at most $\log r$. All resulting pieces have rate at most $U_{2b-1}$. This proves the claim. The statement concerns matrix rank, since the expectation estimate for entropy alone need not preserve a hard constraint in every branch.
