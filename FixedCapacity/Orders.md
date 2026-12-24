# The common information of optimal spectral points

For any nonempty finite simple graph $`G`$ we give a fixed finite list of auxiliary graphs. Comparisons of products of these graphs suffice to recover the value of every spectral point on $`G`$. Each comparison is between graphs having **the same independence numbers in every power**, even the same unique maximum codes under a natural identification. No numerical spectral values are read.

The result has a converse about information common to every optimizer. In particular a fixed $`G`$ has Shannon capacity of halting degree if and only if every admissible comparison table at an optimum computes the halting set. The extraction procedures in this hypothesis need not be uniform. We prove the converse by an effective compactness argument. We do not establish this hypothesis for a particular graph.

## Setup

A spectral point $`f`$ assigns a real to every finite graph, is additive for disjoint union, multiplicative for strong product, sends the one-vertex graph to one, and is monotone for maps preserving distinct nonadjacent pairs. Thus $`1\le f(X)\le |V(X)|`$ for nonempty $`X`$. Write $`E_m`$ for the edgeless graph of order $`m`$, $`\vee`$ for join, and $`X^n`$ for strong power. By [Zuiddam's spectrum theorem](https://arxiv.org/abs/1807.00169) and [the join identity of Vrana, recalled in Lemma 4.2](https://arxiv.org/pdf/2512.05357#page=5),

```math
\Theta(G)=\sup_n \alpha(G^n)^{1/n}=\min_f f(G),\qquad
f(X\vee Y)=\max(f(X),f(Y)).
```

Here $`n`$ in the supremum ranges over positive integers. We call $`f`$ optimal for $`G`$ if, for every rational $`\epsilon>0`$, some independent set in some $`G^n`$ has size greater than $`(\max(0,f(G)-\epsilon))^n`$. This is equivalent to attaining the displayed minimum.

## A finite list and binary comparisons

Fix integers $`t\ge1`$, $`e\ge0`$ and $`k>2(t+e)`$. For each $`G`$ there are $`k`$ triples $`(A_i,B_i,C_i)`$, all $`3k`$ graphs connected of diameter two, all of the same order and with a common labeled independent set of size $`M`$.

1. In an arbitrary product of length $`n`$ using at most $`t`$ distinct indices, the unique largest independent set is the product of the labeled sets. Moreover, a code containing a word outside the labeled sets in $`j>0`$ positions has size at most $`M^n-(M/2)^j`$.
2. For every spectral point $`f`$, at all but at most $`t`$ indices we have simultaneously

```math
f(A_i)=f(B_i)f(G),\qquad f(C_i)=2f(B_i).
```

Consequently it suffices to observe the following comparisons for integers $`p\ge0`$, $`q\ge1`$,

```math
f(A_i^q\boxtimes B_i^p)
\quad\text{versus}\quad
f(C_i^p\boxtimes B_i^q). \tag{1}
```

The bit indicates which side is larger, with either bit permitted at equality. For each $`p,q`$ allow even $`e`$ arbitrary wrong bits, on indices that can vary from question to question. A strict majority still gives the correct comparison of $`\log_2 f(G)`$ with $`p/q`$ whenever these two numbers are different. Bisection on $`[0,|V(G)|]`$ with closed intervals works also at ties. This recovers $`f(G)`$ to arbitrary precision. The smallest version of the result uses nine auxiliary graphs, with $`t=1,e=0,k=3`$.

### Construction

We give the argument to make explicit why the graphs stay fixed as $`p,q`$ vary. It uses the modular intersection method of [Alon](https://web.math.princeton.edu/~nalon/PDFS/shann3.pdf) and the use of distinct characteristics for different sets of channels by [Alon and Lubetzky](https://arxiv.org/abs/math/0608083).

Set $`g=\max(2,|V(G)|)`$. For a large integer $`b`$, take as vertices all $`2^b`$ ways to choose one element from each of $`b`$ disjoint pairs. Denote the chosen sets by $`D_x`$. To each $`t`$-subset $`J`$ of $`[k]`$ assign a different prime $`\ell_J>\sqrt b`$. By repeated use of Bertrand's postulate we can take $`\ell_*=\max_J\ell_J=O_k(\sqrt b)`$. Form the matrix over the corresponding prime field

```math
F_J(x,y)=1-(b-|D_x\cap D_y|)^{\ell_J-1}.
```

The diagonal is one and any off-diagonal entry is nonzero for at most one $`J`$, since the positive difference is at most $`b`$ and two primes have product greater than $`b`$. The rows are linear combinations of square-free monomials in the $`2b`$ indicators of $`D_y`$ of degrees below $`\ell_*`$. Thus all ranks are bounded by

```math
R=\sum_{h=0}^{\ell_*-1}\binom{2b}{h},\qquad \log R=O_k(\sqrt b\log b).
```

Define $`X_i`$ by joining distinct vertices $`x,y`$ when $`F_J(x,y)\ne0`$ for some $`J`$ containing $`i`$. For every $`t+1`$ indices the diagonal words give an independent set of size $`2^b`$ in their product. Choose $`b`$ sufficiently large that $`M=2gR`$ satisfies $`M^{t+1}<2^b`$. Therefore for every $`f`$, at most $`t`$ indices have $`f(X_i)\le M`$. Take

```math
A_i=E_M\vee(X_i\boxtimes G),\quad
B_i=E_M\vee X_i,\quad
C_i=E_M\vee(X_i\boxtimes E_2).
```

Pad the smaller graphs to equal order by adding universal vertices, all joined to one another. This does not change any spectral value since the added vertices can all be sent to a single old letter by a map preserving distinction. The joins give diameter two. Assertion 2 now follows by the join identity.

For assertion 1 fix $`J`$ containing all indices used. For a nonbaseline part before padding, $`F_J`$ tensored with an identity of the appropriate order has diagonal one and zeros on distinguished pairs. Its rank is at most $`M/2`$. Factor this matrix into row and column vectors in dimension $`M/2`$. For each added universal vertex use any one old nonbaseline pair of vectors. Embed all these vectors in the first half of $`M`$ coordinates, and assign the $`M`$ standard basis vectors on both sides to the baseline letters in any order. Tensoring over the positions gives a pairing equal to the identity on every code. Hence its code rows are linearly independent.

For the specified word, order the baseline letters at each position it uses one so that its letter lies in the last half of the basis. Consider the $`(M/2)^j`$ basis indices agreeing there and using the last half at all other positions. Every code row with any nonbaseline letter vanishes on these indices. The pure baseline words at those indices are confusable with the specified word and so are absent. All code rows vanish on the indicated coordinates. The dimension bound gives assertion 1.

## What every optimizer reveals

A table records just the bits (1) for all $`i,p,q`$, with arbitrary tie choices and at most $`e`$ errors per $`p,q`$, for **one** optimal $`f`$. Its oracle answers individual bit queries. The value oracle for a real means rational approximations of arbitrary prescribed accuracy. For a single real one may equivalently use its binary expansion, with a fixed convention at dyadics. A computable real has degree zero.

**Theorem.** Let $`a=\Theta(G)`$. For every set of integers $`D`$,

```math
D\le_T a\quad\Longleftrightarrow\quad
D\le_T T\ \text{for every admissible table }T.
\tag{2}
```

Moreover there are two admissible tables $`T_0,T_1`$ such that the sets computable from both are exactly the sets computable from $`a`$. There is also an admissible table $`T_*`$ for which every total integer function computable from $`T_*`$ is bounded pointwise by a total function computable from $`a`$.

For a computably listed sequence of graphs we also use the domination assertion whenever one oracle $`Z`$ gives simultaneous approximations to the capacities. A joint table in this case contains one admissible table per graph, allowing independent choices of optimal points. The dominating functions may use $`Z`$.

### Compactness argument

We give the details for a single graph. The proof uses the basis ideas of [Jockusch and Soare](https://doi.org/10.2140/pjm.1972.40.605). Write $`Z`$ for an oracle representing $`a`$. The class of tables is nonempty and effectively closed relative to $`Z`$. Indeed list the finite graphs and represent each $`f(X)`$ by a binary expansion scaled to the interval $`[0,|V(X)|]`$, allowing both expansions at dyadics. Interleave all the bits in a single stream. The equations and weak inequalities defining spectral points are closed with effectively detectable strict violations. All the finite graph maps in the definition of monotonicity can be listed. Optimality is the additional closed equation $`f(G)=a`$ relative to $`Z`$. For a proposed table, more than $`e`$ incorrect strict comparisons at the same $`p,q`$ also give an open violation. The joint class of streams and tables is therefore effectively closed relative to $`Z`$.

Projecting away streams preserves this property. A table prefix is impossible if and only if its whole cylinder times the space of streams is covered by finitely many enumerated open violations, by compactness. Coverage by any finite collection of binary cylinders is decidable by refinement to a common length. In particular emptiness of any of the resulting closed classes can be detected relative to $`Z`$ if it occurs.

We now work with two nonempty relatively effectively closed subclasses of the table class, initially the whole class on each side. For each pair of oracle programs in turn, allow them also to use $`Z`$. If some input diverges on any member on either side, restrict that side to divergence at that input. This retains a nonempty relatively effectively closed subclass. Otherwise both programs are total on their respective classes. If they can disagree across the two classes, restrict both classes to cylinders witnessing disagreement. In the remaining case they give a single common function computable from $`Z`$. Indeed at each input one can recognize a constant output by finding a finite cover of the first class by cylinders witnessing that output, together with enumerated violations. Each restricted class has a finite description relative to $`Z`$, although the sequence of choices need not be effective.

Compactness gives a surviving table on each side. If two programs on these tables compute the same total function, the stage considering them must have been in the constant-output case. Consequently the common function is computable from $`Z`$. Conversely every table supplies $`a`$ by majority and bisection. This proves the two-table assertion and (2).

For the domination assertion use just one descending sequence of classes, handling one program at a time. Restrict to divergence at one input whenever possible. Otherwise the program is total throughout the current class. At each input search relative to $`Z`$ for a finite cover by cylinders of convergence and excluded cylinders. The maximum of the finitely many outputs in that cover gives a bound. Compactness again produces a table meeting all these conclusions. For the sequence version, interleave the streams and table bits over the graph indices and impose the optimality equation separately for each index. The same compactness and domination arguments apply.

## Consequences for the fixed-graph question

* Every capacity is lower semicomputable by the finite-power formula, hence computable from the halting set. Thus (2) with $`D`$ the halting set gives a necessary and sufficient condition for halting degree. An implication from **every** table to halting suffices even if different proofs use different reductions on different tables. Conversely if the graph has this degree, one uniform reduction works on all its tables.
* A real $`a=\Theta(G)`$ is computable if and only if there is an admissible table such that every total integer function it computes admits a computable upper bound. The forward direction is the domination assertion. For the reverse, the table supplies $`a`$, so on input $`j`$ one can find a length $`n`$ with $`\alpha(G^n)^{1/n}>a-2^{-j}`$ by testing strict inequalities to increasing precision in parallel. A computable upper bound on these lengths suffices to approximate $`a`$ by the best root through that bound.
* The corresponding uniform computability criterion holds for a sequence by using the graph index as an additional input in this last argument. Thus it applies also to the list of all graphs.

It matters that the condition in (2) ranges over **all** optimizers. For example, [Ganz, Section 10.2](https://hexagonmath.org/pdf/2612.03090v1#page=42) constructs a product of known integer capacity for which a spectral coordinate on minimizing points ranges over an entire nondegenerate interval. Choosing a coordinate of halting degree there makes an individual optimizing spectral point compute halting. It gives no such conclusion about the product capacity.
