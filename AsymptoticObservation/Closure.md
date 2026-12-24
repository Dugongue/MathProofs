# One map versus two on a matching

Take a disjoint union $`G`$ of finite nonempty cliques. Denote its alphabet by $`V`$, its set of cliques by $`E`$, and the clique of $`a`$ by $`\pi(a)`$. A map $`f:V\to V`$ is required to preserve confusability, meaning that it sends each clique into one clique. Endpoints may coalesce. This is an endomorphism after adding loops.

For a finite family $`\mathcal F`$ of such maps let $`I_n`$ be the maximum size of an independent code in $`G^{\boxtimes n}`$ closed under applying any $`f\in\mathcal F`$ to all positions simultaneously. Closure is a condition on the code as a whole. Independence means there is at most one representative of each label word in $`E^n`$. Concatenation gives supermultiplicativity. We use the upper exponential base $`\limsup I_n^{1/n}`$ initially and prove existence of a limit in the cases below.

**Theorem.** For one map the base is an effectively determined nonnegative integer and the limit exists. For two maps there is a fixed finite matching with base of Turing degree $`0'`$ using [Goel, Theorem 1.1](https://hexagonmath.org/pdf/2612.03670v1#page=2) as input. One map is a permutation preserving the matching and the other satisfies $`g^3=g^2`$. The limit exists in this example. Alternatively one can use finitely many commuting maps whose pairwise compositions, including squares, are the same constant.

Without closure the base on every such graph is simply $`|E|`$. All powers in the theorem are ordinary strong powers. The additional code requirement is essential to the conclusion.

## One map

Write $`\phi:E\to E`$ for the map induced by $`f`$. A label trajectory has height $`H`$, the time first reaching a cycle, and period $`L`$, its eventual least period. On a tuple of labels these are the maximum of the heights and the least common multiple of the periods. Only finitely many pairs occur, independently of tuple length.

Call $`(H,L)`$ feasible when some nonempty word $`u`$ of letters has a label word with these parameters and
```math
 f^{H+L}(u)=f^H(u).
```
Here exponents denote iteration and the operation on words is diagonal. Feasibility is a finite test since retaining one occurrence of each distinct letter preserves the parameters and this equality. Any member of a closed independent code witnesses feasibility because the two displayed iterates have the same labels.

Define integers on letters recursively by
```math
 F_0(a)=1,\qquad
 F_{t+1}(a)=\sum_{e\in E}\max_{\pi(b)=e,\ f(b)=a}F_t(b),
 \qquad
 B_{H,L}=\sum_{e\in E}\max_{\pi(a)=e,\ f^L(a)=a}F_H(a),
```
with empty maxima zero. Then
```math
 \lim_{n\to\infty} I_n^{1/n}=\max_{(H,L)\ {\rm feasible}} B_{H,L}.
```

To prove this, first allow different representatives at different times. For a fixed terminal letter $`a`$, grow a tree of predecessors to depth $`t`$ with one representative per label at each level. Its maximum number of leaves at depth $`t`$ is $`F_t(a)`$. At the next level one may choose one preimage per label, and the further predecessor labels at equal depths are disjoint across different choices of parent label because $`\phi`$ is a function. This gives the recurrence, including branches that cannot be extended. A forest with terminal representatives fixed by $`f^L`$ therefore has optimum $`B_{H,L}`$. The same recurrences on words of length $`n`$ factor into products of the single-letter recurrences. Indeed each maximizing fiber is Cartesian and all factors are nonnegative, and the sums over label words then factor as well. The forest optimum is $`B_{H,L}^n`$.

Partition any closed code by the parameters of its label words. Iterating the words in one part through time $`H`$ yields a forest as above, merging equal nodes at equal times. Independence forces identical representatives for identical label words. Thus $`I_n`$ is bounded above by the sum of $`B_{H,L}^n`$ over feasible pairs.

Conversely, choose a feasible witness $`u`$ of length $`c`$. Prefix every optimal forest leaf of length $`n`$ by $`u`$ and include all forward iterates. At equal times up to time $`H`$, the forest condition ensures independence. At later equal times distinct terminal labels cannot merge since $`\phi`$ is bijective on its periodic points. At unequal times equality of prefix labels requires both times at least $`H`$ and congruent modulo $`L`$. The prefix letters themselves then agree, and every terminal representative is fixed by $`f^L`$, reducing the comparison to equal times. This gives $`I_{n+c}\ge B_{H,L}^n`$ for every $`n`$. If no pair is feasible every positive length has zero size. This proves the formula in all cases.

## Two maps

Let $`A`$ be a nonempty finite alphabet with $`m\ge1`$ pairs of binary columns $`P_i,Q_i:A\to\{0,1\}`$. Let $`W_k`$ be the largest number of words in $`A^k`$ on which equality of the whole $`P_i`$ column implies equality of the whole $`Q_i`$ column, for every $`i`$. Put $`W_0=1`$ and $`\lambda=\lim W_k^{1/k}=\sup_{k\ge1} W_k^{1/k}`$ by concatenation.

Construct a matching with the following edge labels.

* There is an edge for each $`(j,a)`$ with $`0\le j\le m`$ and $`a\in A`$. Its two endpoints are redundant copies of $`a`$ in phase $`j`$. Fix the first as canonical.
* There are edges tagged $`(B_i,p)`$ for $`1\le i\le m`$ and $`p\in\{0,1\}`$, whose two endpoints are indexed by $`q\in\{0,1\}`$.
* There is one additional edge with canonical endpoint $`z`$. The last two kinds together have $`d=2m+1`$ labels, called auxiliary labels.

Let $`s`$ cycle the phases preserving $`a`$ and the endpoint index, and fix all auxiliary vertices. Let $`g`$ send phase zero to its canonical copy, each phase $`i>0`$ to endpoint $`Q_i(a)`$ of edge $`(B_i,P_i(a))`$, and every auxiliary vertex to $`z`$. These are maps of the required kind with $`g^3=g^2`$.

**Exact formula.** For closure under $`s,g`$ one has
```math
 I_n=\sum_{k_*+k_0+\cdots+k_m=n}
 \binom{n}{k_*,k_0,\ldots,k_m} d^{k_*}\prod_{j=0}^m W_{k_j},
 \qquad \lim I_n^{1/n}=d+(m+1)\lambda.
```
For the upper bound partition by the position sets of the phases and the auxiliary positions. To isolate phase $`j`$, rotate it to zero and apply $`g^2`$. This leaves its canonical letters and sends all other positions to $`z`$. Rotate the retained letters to phase $`i`$ and apply $`g`$. If two retained words agreed in their $`P_i`$ columns and disagreed in their $`Q_i`$ columns these final words would be distinct representatives of the same label word, impossible. Thus on each phase set there are at most $`W_{k_j}`$ underlying words. The auxiliary labels have at most $`d^{k_*}`$ choices. Original labels determine representatives, giving the upper bound.

For the lower bound fix **one** optimal family $`C_U`$ for each position subset $`U`$, in its induced order, using the same family for every phase. For every $`i,U`$ define a function on binary strings on $`U`$ by
```math
 h_{i,U}(P_i(w))=Q_i(w)\quad(w\in C_U),
```
extending arbitrarily elsewhere. This is well defined by admissibility.

For every position partition use arbitrary independent choices from $`C_U`$ on each phase set $`U`$, in canonical copies. Choose auxiliary labels freely. On the exact set $`V_i`$ tagged $`B_i`$, take the endpoint string $`h_{i,V_i}(p)`$ for the chosen string $`p`$ of binary labels. On the additional edge use $`z`$. These prescriptions give exactly one representative per selected label word. Rotation preserves the family. Under $`g`$ all old auxiliary positions become $`z`$, so the new $`B_i`$ positions are **exactly** the former phase $`i`$ set. The chosen functions therefore give precisely the required representatives, and phase zero stays canonical. The family is closed and attains the sum.

For the limit, $`W_k\le\lambda^k`$ gives the upper bound. For any $`0<\eta<\lambda`$ there is a constant $`c>0`$ with $`W_k\ge c\eta^k`$ for all $`k`$. Apply the multinomial theorem and let $`\eta`$ increase to $`\lambda`$.

## Commuting maps

Keep just phase zero and the auxiliary edges. For each $`i`$ take a map $`f_i`$ testing the phase-zero letters directly by $`(P_i,Q_i)`$ as above and sending all auxiliary vertices to $`z`$. Every composition $`f_if_j`$ is constant at $`z`$. The same count gives
```math
 I_n=\sum_{k=0}^n\binom nk d^{n-k} W_k,\qquad
 \lim I_n^{1/n}=d+\lambda.
```
Indeed testing the phase-zero positions erases the auxiliary data, giving the upper bound. The same functions $`h_{i,U}`$ give simultaneous closure for the lower bound, since after any test only its own tag and $`z`$ remain.

## The degree and its location

Use the finite alphabet of winning question-answer tuples of Goel's fixed game. Take each player's question and answer as the two binary columns. An admissible family determines deterministic answers on all occurring question strings for each player, extendible arbitrarily elsewhere. No two of its members have the same joint question word. Conversely the winning plays of a deterministic strategy form such a family. Thus $`W_n`$ equals the maximum winning count. If $`B`$ is the number of joint questions and $`v_n`$ the optimal winning probability, then
```math
 W_n=B^n v_n,\qquad \lambda=B\lim_n v_n^{1/n}.
```
The external game theorem gives degree $`0'`$ for this last base, preserved by both invertible affine formulas above. The finite identities and the one-map classification are independent of that input. In particular, for any table the constrained bases here are computably approximable from below, so the example reaches the halting upper bound.

This also yields a connected vertex-transitive graph of diameter two. Join two identical matchings completely across the two sides and act identically within each side. Inclusion of one side and forgetting the side both preserve nonconfusable pairs and commute with the maps. Thus all closed code sizes are unchanged. Without closure the same comparisons give the original integer base.
