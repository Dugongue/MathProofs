# Minimizing nonzero transitions of equivalent weighted automata

[Kiefer, Marušić and Worrell, Section 7, p. 24](https://lmcs.episciences.org/3224/pdf#page=24) raise minimization by the number of transitions. We treat nonzero scalar transition entries in ordinary multiplicity automata, with arbitrary signs and unrestricted finite state dimension. Equivalence is on **all** words or trees. The proof also gives hardness when no increase in dimension is permitted.

**Theorem.** Given an explicit automaton and a binary budget, deciding existence of an equivalent automaton within budget is

* complete for the existential theory of the reals over the reals, with rational input,
* polynomial-time equivalent to polynomial feasibility over the rationals for rational realizations,
* computably enumerable complete over the integers, and
* NP-complete over each fixed finite field.

This holds for words and for tree automata with explicitly listed scalar transitions and explicit arities (in unary), including unbounded arity. For words count nonzero entries of all letter matrices, with or without endpoint supports. For trees count nonzero transition coefficients, with or without the readout and nullary supports. The alphabet may grow. The hardness construction uses only unary letters and one leaf for trees. The problem does not ask for the cheapest arithmetic circuit evaluating a transition.

## Forcing a change of basis even in larger machines

Work over a field or the integers. First consider a list of $d$ by $d$ matrices $T$ and a bound $K$ for the **total** number of nonzero entries after a simultaneous similarity by an invertible matrix over the same ring. A list can include repetitions. We reduce this decision to transition minimization. It suffices to use polynomially bounded $K$, since $K$ at least the total table size is trivial.

Use columns and apply letters in reading order. In dimension $d$ start at $e_1$ and read with $e_1^\top$. Include unreplicated letters $e_i e_1^\top$ reaching each standard basis column, and $e_1 e_i^\top$ testing each coordinate. Assign these roles distinct names. Their total cost including endpoints in any basis is bounded by $H=2d^3+2d$. Use $W=H+1$ separately named copies of each matrix in the list. Finally include $L=WK+H+1$ additional identity letters. Set budget
$$
 Ld+WK+H .
$$
A successful basis immediately gives this upper bound.

In any equivalent realization of dimension $D$, collect the reached columns as $P$ and testing rows as $Q$ by using the same one-letter prefixes and suffixes. Then $QP=I_d$. For every identity letter $M$, $QMP=I_d$. Thus each such letter has at least $d$ nonzeros by rank (use the fraction field if necessary). At least one must have exactly $d$, since $L>WK+H$. Fix that $M$. Its nonzeros occupy distinct rows and distinct columns. Let $J$ be the $D$ by $d$ coordinate inclusion for its occupied rows. Write $MP=JU$. Then $(QJ)U=I_d$, so $S=QJ$ is invertible over the ring and $U=S^{-1}$.

For the implementation $N$ of **any** copy of a list letter $T$, equivalence on the sandwich gives $QM N M P=T$. Write $MNJ=JV$. Then
$$
 V=S^{-1}TS.
$$
Forming $V$ selects columns of $N$ and selects, scales and reorders rows. It cannot increase support. Thus all copies are charged for the same basis even if the candidate introduced arbitrarily many extra states. If its list cost in this basis exceeds $K$, its total cost is at least $Ld+W(K+1)$, a contradiction. The argument works unchanged for unary trees with the sole leaf as initial vector.

## Arithmetic in a simultaneous basis

It remains to construct the list. Use a system of scalar variables over the ring with affine linear constraints of bounded arity and product equations $xy=z$. This is a universal presentation for polynomial feasibility by introducing arithmetic gate variables. Affine constraints may be arranged as constants, single-input affine maps and two-input affine maps, allowing intermediate registers. The reduction below also uses specified ring constants.

For each register $x$ take a two-dimensional block. For any needed ordered pair $(x,y)$ take a separate three-dimensional block. We force a basis up to column permutation and unit scalings. In these blocks respectively it has the form
$$
 e_1,\ (x,1)^\top,\qquad
 e_1,e_2,\ (x,y,1)^\top .
$$
The coordinate symbols $e_i$ are local to their blocks. Matrices described from one block to another act as zero elsewhere.

First require each block projector to cost its rank. An idempotent of rank $k$ with exactly $k$ entries is a coordinate projection. Its occupied rows and columns are separately distinct, so its image over the fraction field is the coordinate subspace on those rows. It fixes that subspace and has no remaining nonzeros. Since the projectors sum to the identity and annihilate each other, the basis splits into blocks. In a block of dimension $h$, require each map $e_i e_h^\top$ for $i<h$ to have support one. Its image line must be a basis line. Over the integers the corresponding primitive basis vector is $\pm e_i$, and the last basis vector then has last coordinate a unit. Over fields the same normalization is immediate. Permutation and unit rescaling do not change support costs. Thus the displayed shapes hold with coordinates still to be tied together.

From the pair block with last vector $(u,v,1)^\top$ map $(a,b,c)$ to $(a,c)$ in register $x$ and separately to $(b,c)$ in register $y$. Each map costs at least two and equality forces $u=x,v=y$, respectively. More generally the map
$$
 (a,b,c)\longmapsto (\alpha a+\beta b+\gamma c,c)
$$
into register $z$ costs $1+[\alpha\ne0]+[\beta\ne0]$ plus $[\alpha x+\beta y+\gamma\ne z]$ once tied. Brackets denote indicators. This handles constants and all affine constraints. Use a dummy register if necessary.

## Products without spurious savings

For $xy=z$ take the tied pair $(x,z)$ and map $(a,b,c)$ to $(b,a)$ in register $y$. The first two images are $(0,1),(1,0)$ and the last is $(z,x)$. Thus the support cost is
$$
 2+[x\ne0]+[y\ne0]+[z\ne xy].
$$
A zero operand can pay for an erroneous equation. We remove this ambiguity as follows.

Let $m$ be the number of product equations. Over characteristic zero use $l=2m+1$ distinct shifts $t=1,\ldots,l$. For every equation and shift build registers by affine constraints for
$$
 x_t=x+t,\quad y_t=y+t,\quad z_t=z+t(x+y)+t^2.
$$
Use the product map only on these shifted triples. The residual $z_t-x_ty_t$ is independent of $t$. Across all maps at most $2m$ operand indicators vanish, whereas one failed equation incurs $l$ penalties. Consequently total product cost is at most $4lm$ exactly when all equations hold. Over a fixed finite field use every field element once as a shift. Exactly two indicators per equation vanish counting multiplicities, even for equal operands. Take threshold $4lm-2m$ where $l$ is the field size. The same equivalence holds.

Group the matrices in order as projectors, basis-line maps, pair ties, affine maps and shifted products. Each of the first four groups has its stated summed lower bound conditional on success of earlier groups. Starting with multiplicity one on products, choose each preceding group multiplicity to be one plus the sum of the already weighted thresholds of the later groups. The budget $K$ is the sum of the weighted bounds and product threshold. A first violation costs more than the entire available saving on later groups. All multiplicities are polynomial because there are only five groups. Conversely any solution supplies the displayed bases and meets the budget.

## Upper bounds and completeness

If the budget covers the supplied automaton accept. Otherwise it is polynomial even when encoded in binary. The number of nullary symbols and states is given explicitly. Retain states incident to nonzero positive-arity coefficients in a successful candidate, at most $(a+1)K'$ for maximum arity $a$ and transition budget $K'$. The discarded states can affect only nullary trees or the empty word. Their contribution can be stored in a single isolated coordinate by assigning the missing scalar values to its leaf entries and reading it with coefficient one. If endpoints are charged, a nonzero discarded contribution already used at least one readout and each required leaf had a nonzero discarded entry. Thus no charged cost increases. Use the analogous initial and final scalars for words.

For bounded arity guess candidate entries symbolically, with binary selectors for nonzero positions, requiring unselected entries to vanish. Selectors solve $b^2=b$ and an ordinary Boolean addition and comparison circuit checks their total against the budget even in positive characteristic. Use at most the original dimension if dimension increase is prohibited.

To impose equivalence take the direct sum of the two machines with transitions acting componentwise and readout the difference. In total dimension $D$ introduce $D$ vectors annihilated by this readout. Require all nullary vectors to lie in their span and every transition on each tuple of these vectors to lie in the span, using existential coefficients. This is polynomial size for fixed arity. Multilinearity proves sufficiency by induction. Conversely take a basis of the span of all tree values and pad by zeros. This span is closed by multilinearity and has such a basis also over the integers, since subgroups of finite free abelian groups are free of at most the ambient rank. Unary trees give the word test.

**Unbounded arity.** Give the candidate at most the budget many positive-arity scalar slots, using one-hot indicators for coordinate indices and a weight for each slot. One may allocate a budget-sized list per symbol and bound the total number of enabled slots with selectors, allowing unused slots and repeated entries. A realized tensor has no more nonzeros than enabled slots. Conversely a sparse tensor has such a description. Coordinate selection uses the dot product with the indicator vector. Nullary and endpoint arrays still have polynomial size. The preceding dimension bound remains polynomial since arities are explicit.

Here is how to avoid exponentially many closure tests. Fix one arity-$k$ transition of the direct sum with $s$ listed slots including both machines. Omit zero transitions with no slots. Let $w_j$ be the proposed generators of the invariant module. For child position $i$ and generator $w_j$, form a length-$s$ vector $v_{ij}$ whose entry at slot $l$ is the input coordinate selected by that slot at that child. Starting with the all-ones vector, successive componentwise multiplication by these vectors computes the monomials in the slots. A final linear map $F$ sends each slot to its weight times its specified output basis vector.

At each step $i=1,\ldots,k$ guess a list of $s$ vectors of length $s$. Require its span to contain every componentwise product of a preceding list member with each $v_{ij}$ at that step, using the singleton initial list at step zero. Require $F$ of every last-list member to lie in the invariant span. These are polynomially many existential span tests. They imply closure on all tuples by induction. Conversely if closure holds, use at every step a basis of the span of the actual prefix products and pad with zeros. At most $s$ generators suffice even over the integers by freeness of subgroups. This proves the upper reduction also for unbounded arity with sparse input.

Thus the upper reduction uses polynomial equations throughout. Rational input constants can be cleared over the rationals and reals. For the matching real hardness, comparisons $p>0$ and $p\ge0$ can be replaced by $pu^2=1$ and $p=u^2$ respectively. Disequality uses an inverse witness. After pushing negations to atoms combine zero tests by sums of squares and products for conjunction and disjunction. Use fresh local witnesses and circuit variables. For fixed finite fields use Boolean circuits with $x^2=x$, multiplication and $1-x$. Over the integers apply [Davis–Putnam–Robinson–Matiyasevich](https://arxiv.org/abs/2309.14987) with four squares. This proves all claims.

No statement here concerns nonnegative or stochastic automata. In particular the basis changes and the polynomial encodings can use negative weights.
