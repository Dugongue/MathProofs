# All finite projective levels from one scalar function

**Theorem.** There exists a single computably smooth $f:[0,1]\to[0,1]$ of every Gevrey order greater than one, all of whose levels have Hausdorff dimension zero, with the following property. Define

$$
C=\{x:f'(x)=f''(x)=0\},\qquad
S_1=\{t:f^{-1}(t)\text{ is uncountable}\},\qquad
S_{n+1}=f(C\setminus S_n).
$$

For each $n\ge1$, $S_n$ is lightface $\Sigma^1_n$ and realizes every lightface $\Sigma^1_n$ predicate on binary tapes by effective continuous changes of input. On the compact power set $K$ of [Basis](Basis.md) the changes of input can be taken computably smooth of every Gevrey order greater than one. The recurrence itself has no varying parameters.

In particular the [probability above iterated hyperjumps](Towers.md) has a realization already at the second level. The individual degrees from [Uniform access](Truth.md) occur by varying the finite number of iterations. Only measurable instances are used for probabilities.

## The logical operation

For tapes $a,z$ put $P(a,z)=0a_1z_1a_2z_2\ldots$. Use a universal analytic predicate $A$ of one tape. It parses a finite number of such leading-zero pairings, collecting the tapes $a$ until reaching $1^{e+1}0y$. It then uses the index $e$ of a tree on $y$ and the collected tuple in their specified order. Acceptance means existence of a path. Failure to complete the parser rejects. This is analytic by the finite-prefix tree representation in [Basis](Basis.md). The integer index can encode the arity and the required permutation.

Starting from $A$, the operation

$$
B(z)\longmapsto \exists a\ \neg B(P(a,z))
$$

realizes every projective level in succession at inputs $1^{e+1}0y$. Indeed a $\Sigma^1_{n+1}$ assertion is an existential real followed by the negation of a $\Sigma^1_n$ assertion. Expanding these steps leaves an analytic predicate on the finite tuple of tapes at the bottom. Use its tree index. This also gives a universal relation on integers at each level, so the levels cannot be lowered effectively by the diagonal argument in [Basis](Basis.md).

## A compact domain with many scales

Use the weights $w_i$ and interpolation step $H$ of [One contracting game](SmoothGame.md). For $j\ge1$ put

$$
v_j(z)=w_{4^j}+\sum_{i\ge1}z_iw_{4^j(i+1)} .
$$

The first summand separates the layers. They are pairwise disjoint and approach zero. For each $j\ge1$ put in $C$ precisely the following points of layer $j$, prescribing the indicated values.

$$
v_j(P(a,z))\longmapsto v_{j+1}(z).
$$

Include $0\mapsto0$. These pieces are computably compact. For a fixed output in layer $j+1$ the points of $C$ mapping to it will be exactly the displayed family with fixed $z$.

For a starting piece $C_0$ inside $[1/2,1]$ we need values $v_1(z)$ whose sections are uncountable exactly when $A(z)$. Represent $A$ by a closed path condition on $z$ and a sequence of natural numbers. Use a binary string with odd digits carrying $z$ and even digits carrying a record. For every witness entry $k$ write $1^k0$ in the record followed by one freely chosen bit. At the $i$th delimiter check the first $i$ witness entries and the first $i$ parameter bits against forbidden finite patterns listed through step $i$ that fit these lengths. There are enough parameter bits since there is at least one record digit per entry. At the start of any entry one may instead put ones forever.

A violation has a finite witness. Extendibility is decidable for finite prefixes by checking completed delimiters, finishing any pending free bit and terminating with ones. Every infinite sequence of completed entries passes exactly when it supplies a path. With $z$ fixed there are just countably many terminal records. One infinite witness allows a Cantor set of free bits.

Embed the allowed strings $b$ at $1/2+\sum_i b_iw_i$ and prescribe value $v_1(z)$. This completes the compact set $C$ and its prescribed data. Every piece has Hausdorff dimension zero by the weight tails and so does their countable union. On the final interval from $\max C$ to 1 add the endpoint 1 to $C$, with a value outside every layer, say $1/2$. This harmless endpoint is included in the definition of $C$ from now on.

## Interpolation that detects the domain exactly

Two points on the same piece first differing at weight $w_i$ are separated by at least $w_i/2$. Their prescribed values differ by at most $2w_{i+1}$. For $C_0$ this follows from $4(k+1)>2k-1$. For layer $j$, if the first changed digit of the child tape is at position $l$, the first changed retained digit $k$ satisfies $2k+1\ge l$. Hence $4^{j+1}(k+1)>4^j(l+1)$. The estimate between distinct positive layers follows from their first marker, and also holds in comparison with zero. The finitely many gaps between the base region, the positive layers as a whole and the extra endpoint require only a larger constant.

For each gap of length $d$ use $H_d$, the step rescaled from its left to right endpoint. Add the following increment to the sum of all gap contributions starting at $f(0)$, with $\Delta$ the prescribed right minus left value.

$$
\Delta H_d+4e^{-\exp(1/d)}H_d(1-H_d).
$$

The endpoint estimates give $|\Delta|\le C_0^*\exp(-\exp(1/d))$. The [derivative estimates](SmoothGame.md) therefore apply also to the quadratic term. For value convergence, the sum of lengths of the gaps is at most one, so the contribution of lengths below $\eta$ is bounded by a constant times $\sup_{0<d\le\eta}\exp(-\exp(1/d))/d$. This tends effectively to zero. The prescribed data are Lipschitz on $C$ by the same two-point estimates. Telescoping across finitely many gaps leaves an error bounded by the Lipschitz constant times the remaining total length, tending to zero because $C$ is null. Thus the series takes the prescribed values. On each gap it stays nonnegative and below one, by the endpoint bounds and $e^{-e}<1/2$.

For explicit effectivity, within each piece enumerate gaps by branching binary prefixes and obtain endpoints by taking extreme permitted continuations. The branch decisions for the base were given above, and the other pieces have unrestricted tails after the leading bit. Interpiece endpoints are likewise computable. Large layer numbers and long prefixes have explicit decreasing bounds on interval lengths. These give a finite list outside which all gaps are as short as desired. All positive derivatives vanish on $C$. In a gap the expression is a nonconstant quadratic in a strictly increasing step with positive interior derivative. Any critical point there has nonzero second derivative. Consequently the simultaneous zero set of the first two derivatives is exactly $C$. Each level acquires at most two additional points per gap, so its Hausdorff dimension remains zero.

## Reading the levels

The construction gives

$$
v_1(z)\in S_1\iff A(z),\qquad
v_{j+1}(z)\in S_{j+1}\iff\exists a\ [v_j(P(a,z))\notin S_j].
$$

Uncountability of a closed level is analytic. A witness is a binary system of nested rational closed intervals of diameters tending to zero, with disjoint children, each meeting the level. Existence follows by repeatedly splitting an uncountable relatively open piece into two such pieces. Points having some neighborhood meeting it in only countably many points form a countable set by a countable basis. Conversely each infinite path gives a different point. Compact interval intersection with a level is arithmetic by effective uniform approximation. This proves the upper bound for $S_1$. Each subsequent image adds one existential real over a complement with an arithmetic side condition, giving the matching upper bound.

Finally prescribe $g(y)\mapsto v_n(1^{e+1}0y)$ on the original power Cantor set. The gap bounds in [SmoothGame](SmoothGame.md) for initial states apply with even faster output tails, giving the claimed smooth changes of parameter. The analytic endpoint for $f$ is impossible. A nonconstant real analytic function on a neighborhood of a compact interval has finite levels by isolation of zeros, and a constant function violates the dimension requirement.
