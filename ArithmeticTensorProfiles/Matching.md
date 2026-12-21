# Recovering and certifying a matching from tensor prices

Let $T$ be any nonzero tensor on $n$ labelled finite-dimensional vector spaces over a field. For $X$ a set of labels write $r(X)$ for its flattening rank against the complement and $p(X)=\log_2 r(X)$. A query places $X$ and its complement at two sites a unit apart. This is the two-location case of the integrated cut price in [Arithmetic Tensor Geometry Done Right, Chapters 2 and 4](https://perelmanai.github.io/atg/book.pdf). Indeed the interval of separating thresholds has length $|\cos\theta|$, whose integral over a half-turn is $2$, cancelling the normalization.

Call $T$ a matching product if it factors over a partial matching, with a matrix of rank two on each pair and a nonzero vector at every unmatched site. For such a tensor $p(X)$ counts crossing pairs, since flattenings are Kronecker products up to permutations. The converse problem is to recognize this model without a promise on the input.

**Theorem.** The following deterministic query bounds hold, with unrestricted computation.

1. Two rounds of $O(n)$ price queries suffice to return the matching or correctly reject an arbitrary tensor. Each answer may have absolute error strictly below $1/4$ bit. Even with exact prices and unlimited rounds, recovery on matching products takes $\Omega(n)$ queries in the worst case.
2. A single nonadaptive list of $O(n\log(n+1))$ exact rank queries suffices for the same recovery and rejection problem. In particular the queries that certify the answer can be chosen before the matching is known.

The second assertion uses the structure of tensor supports. Its proof does not assume that a general log rank is a graph cut function. Neither assertion claims a lower bound for recognition alone.

## Two rounds

The graph recovery step is classical. For example, [Bshouty and Mazzawi, Optimal Query Complexity for Reconstructing Hypergraphs](https://arxiv.org/abs/1001.0405) give nonadaptive additive reconstruction bounds. Internal edge counts are half the sum of degrees in the queried set minus half its crossing count. We include a direct proof for matchings to make the constants in the separation argument independent of any reconstruction theorem.

There is a list of $O(n)$ cuts separating every two partial matchings by their counts. To see this, subtract the two edge sets, cancelling common edges and retaining signs. The resulting $k$ edges form paths and even cycles, with $1\le k\le n$. Select at least $k/5$ edges forming an induced matching by repeatedly taking an edge and excluding all edges within distance two in the line graph. Each step excludes at most five edges including the chosen one.

Choose independent fair vertex bits for a cut. Condition on all bits outside the selected endpoints. The signed crossing count is a constant plus a sum of independent functions, one per selected pair. Each function on bits $x,y$ is a signed copy of $x+y-2xy$ plus affine terms. Its mixed difference is nonzero, so two of the four equally likely inputs give distinct values. In particular any atom of the sum has probability at most $3/4$.

For a sharper bound, designate two such inputs for each pair. Reveal which pairs hit their designated inputs and expose the other pairs completely. Among $s$ selected pairs, the number $L$ of hits is binomial with parameters $s,1/2$. Conditional on this exposure the sum is a constant plus a subset sum of $L$ positive weights with fair independent inclusion, by ordering the two outcomes for each hit. The subsets giving one value form an antichain. A random maximal chain meets it at most once, and hits a specified subset of size $j$ with probability $1/\binom Lj$. Hence the atom is at most $2^{-L}\binom L{\lfloor L/2\rfloor}=O(1/\sqrt{L+1})$ by Stirling's formula. Chebyshev gives $\Pr[L<s/4]\le 4/s$. Averaging gives collision probability at most $\min(3/4,C/\sqrt{k})$ for an absolute $C$.

There are at most $(2n^2)^k$ signed differences of size $k$. For $20n$ independent cuts, the union bound over $k\le\sqrt n$ is at most
$$
n(2n^2)^{\sqrt n}(3/4)^{20n}=o(1).
$$
For larger $k$ it is at most
$$
n(2n^2)^n(Cn^{-1/4})^{20n}=o(1).
$$
Exhaustive search thus finds a fixed list, using all cuts for the finitely many small exceptions. All cuts separate matchings because singleton and pair counts determine every edge.

In round one query this list and every singleton. Decode the unique matching whose counts agree within the stated error, rejecting if none exists. In round two query each proposed pair and require its price to be within $1/4$ of zero. These tests force the true singleton ranks to be one at unmatched sites and two at matched sites, since $\log_2 3-1>1/2$. Each proposed pair has true rank one against its complement. A partition into blocks each of rank one against the rest gives a product over the blocks. Indeed split off the first factor and observe that tensoring by this nonzero factor leaves all remaining block ranks unchanged. Induction proves the claim, and the singleton ranks give precisely the matrix ranks required. This also proves uniqueness.

For the lower bound restrict to perfect matchings on $2m=2\lfloor n/2\rfloor$ sites, with a possible extra singleton. Take local dimension two. There are $(2m-1)!!$ possibilities and each exact answer takes at most $m+1$ values. A decision tree must therefore have depth at least $\log((2m-1)!!)/\log(m+1)=\Omega(n)$.

## Nonadaptive certification by equality of supports

Choose $O(\log(n+1))$ sets $X$ realizing every binary pattern on every subset of at most four sites. Such a list exists since each specified pattern is missed by $t$ random sets with probability at most $(15/16)^t$ and there are $O((n+1)^4)$ patterns. Again exhaustive search suffices. Query all singletons, each $X$, and each $X\triangle\{i\}$.

Seek a partial matching giving all the observed ranks as powers of two with exponents equal to crossing counts. Reject if none exists. There is at most one candidate. Singletons reveal the matched sites, and toggling a matched site increases the count by one exactly when its partner was on the same side. The patterns distinguish any two possible partners.

We prove that passing forces a product. Replace each ambient space by the singleton support of $T$, the span of contractions against all the other factors. This preserves all ranks since $T$ lies in the product of these supports, as seen in adapted bases. Write $V_i$ for the reduced spaces and $U_A$ for the corresponding support on a block $A$, of dimension $r(A)$.

Fix a tested $X$ and let $B$ be the endpoints in $X$ paired outside it. For each $i\in B$,
$$
U_X\subseteq V_i\otimes U_{X\setminus\{i\}},\qquad
\dim U_X=2^{|B|}=2\dim U_{X\setminus\{i\}}.
$$
The inclusion follows by expanding the contractions in a basis at $i$. Since $\dim V_i=2$, it is equality. Thus $U_X$ is invariant under every endomorphism at each of these sites. Products of matrix units give all matrix units on $V_B=\bigotimes_{i\in B}V_i$. Applying them to an expansion in a basis of $V_B$ isolates each coefficient and places it in any basis position. Consequently $U_X=V_B\otimes W$, where $W$ is the span of the coefficients on $X\setminus B$. Dimension forces $\dim W=1$, also when $B$ is empty. Hence $X\setminus B$ has rank one against the rest.

Rank-one sets are closed under intersection. If $A$ has rank one, write $T=P_A\otimes Q_{A^c}$. The rank across $D$ is the product of the rank of $P$ across $A\cap D$ and the rank of $Q$ across $D\setminus A$. If it is one then both ranks are one, giving the assertion.

For each proposed pair take the intersection of $X\setminus B$ over all tested sets containing both endpoints. It contains the pair and excludes every other site by the pattern property. Hence each pair has rank one, and the block argument above finishes the proof. In fact patterns on at most three sites suffice throughout.

These are mathematical query bounds. They do not assert efficient decoding, a new graph reconstruction bound, or a classification of arithmetic feasibility.