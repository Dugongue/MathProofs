# Deciding whether any finite semialgebraic strategy exists

A real probe can carry a parameter chosen afresh at every node. Each leaf can return a real vector. A depth cap lets us search finite shapes, but how can the search tell when no cap will ever suffice?

**Theorem.** In the model of [continuous adaptive probes](../AdaptiveRealProbes/AdaptiveReal.md), the set of global designs admitting a finite correct strategy is effectively semialgebraic. No uniform cap on depth, price or parameter magnitude is required. If any design succeeds, one can compute the minimum worst-case price over all designs and obtain an optimal strategy with real algebraic parameters. These are mathematical proofs with an [executable implementation](Source.md).

For example let $x\in[0,1]$, allow all threshold questions $x\ge q$, and ask for a real $a$ within error $e\ge0$ of $x$. The exact successful design set is $e>0$. Every positive error is achieved by finitely many bisections, while a finite tree has only finitely many outputs. No single finite depth suffices throughout the successful set. On the open interval $(0,1)$ even asking only for an upper bound $x\le a<1$ fails at every finite depth. An analysis limited to individual indistinguishable worlds misses both failures.

## Problem and a compactness reduction

Fix the design $z$ temporarily. We require a nonempty semialgebraic world set $S$. A finite list of probe types and their semialgebraic parameter domains give an index set $Q$. A bit $B_q(x)$ is specified by a Boolean combination of polynomial sign tests. A finite list of reply types with semialgebraic domains gives a set $A$, and $G(x,a)$ specifies validity in the same language. The domains, legality, tests and validity can depend polynomially on $z$. Input coefficients are rational. Prices are fixed positive integers by probe type.

Write $b(x)=(B_q(x))_{q\in Q}$. In the compact product of discrete two-point spaces define

$$
K=\overline{b(S)},\qquad K_a=\overline{\{b(x):x\in S,\ \neg G(x,a)\}}.
$$

Then finite solvability is equivalent to

$$
\forall s\in K\quad\exists a\in A\quad s\notin K_a.
$$

Indeed, traverse any correct finite tree on $s$. The cylinder of words agreeing with the probes on that path contains no rejecting word for the returned answer, so misses its closure. Conversely for each $s$ take a basic cylinder containing $s$ and disjoint from one $K_a$. A finite subcover of $K$ exists. Scan the union of the finitely many coordinates in these cylinders. Every occurring transcript is in some cylinder and its associated answer works. Arbitrary choices on impossible transcripts complete the tree. This equivalence uses neither continuity in $x$ nor compactness of $S$ or $A$. The scan can cost more than an optimal adaptive strategy.

## Describing limit observations by finite flags

Collect the distinct monomials in the world coordinates appearing in legality, bits and validity, including the constant one. Write $F(x)\in\mathbb R^d$ for their values. For fixed design, probe and reply parameters every atomic comparison is a sign of some linear form on $F(x)$. We describe all simultaneous limiting signs, including exact zero signs. This is related to definability of types over the reals, for which see the discussion of the Marker–Steinhorn theorem in [Fact 26](https://arxiv.org/pdf/1911.06409#page=15). The following finite-dimensional construction supplies the required formulas directly.

Take a list $V=(v_1,\ldots,v_k)$ of orthonormal vectors with $1\le k\le d$. Write $a_i=\langle F(x),v_i\rangle$. Call the list realizable if for every $\epsilon>0$ there is an $x$ with

$$
F(x)=\sum_i a_i v_i,\qquad a_i>0,\qquad a_{i+1}<\epsilon a_i\quad(1\le i<k).
$$

Use the sign of the first nonzero entry of $(L(v_1),\ldots,L(v_k))$ for a linear form $L$, taking zero if all vanish. Apply all Boolean connectives to these signs. For a realizable list every finite collection of prescribed signs occurs at an actual point. For each nonzero leading entry the later terms are bounded by a geometric sum times the corresponding scale, so all signs hold for sufficiently small $\epsilon$. A prescribed zero is exact by the span condition.

Conversely suppose a sign assignment on all real linear forms is finitely realized. For each finite set of forms choose a realizing point and direct these choices by inclusion. Equivalently take an ultrafilter on points containing all the prescribed sign conditions, which exist jointly on every finite subfamily. Normalize $F(x)$ to unit length and take its limit along that ultrafilter on the compact sphere, obtaining $v_1$. This normalization is possible because of the constant coordinate. Project away $v_1$. If the residual is zero on a set in the ultrafilter, stop. Otherwise normalize the nonzero residual and take its limit $v_2$. Continue in successive orthogonal complements. At most $d$ steps are possible.

At stage $i$ the projection onto $v_i$, divided by the norm of the incoming residual, tends to one. The norm of the outgoing residual divided by that same norm tends to zero. Therefore all projections are positive and all required consecutive ratios are below any given $\epsilon$ on a set in the ultrafilter. The final residual vanishes there after intersection with the stopping set. This proves realizability and gives the prescribed signs by the preceding leading-entry calculation.

For closure of just the probe words one need not specify signs beforehand. For $s\in K$ take the sets of legal worlds agreeing with $s$ on finitely many probes. They have the finite intersection property. Extend them to an ultrafilter and apply the same construction. Every atomic sign has one value on a set in the ultrafilter. Thus we obtain precisely a realizable list satisfying legality with probe word $s$. Starting instead with worlds rejecting a fixed $a$ gives exactly $K_a$. The reverse inclusions follow by realizing any finite collection of signs, including the legality and rejection tests.

## A finite real formula

Let $H(V)$ mean realizability and legality, $B(V,q)$ the induced probe bit and $G(V,a)$ the induced validity predicate. The successful-design test, in addition to admissible design and nonempty worlds, is

$$
\forall V\quad H(V)\Longrightarrow
 \exists a\in A\quad\forall W\quad
 \left[H(W)\land\forall q\in Q\ (B(V,q)\leftrightarrow B(W,q))\right]
 \Longrightarrow G(W,a).
$$

The scope of the existential answer includes the entire universal test over $W$. A different list may have the same word while giving a different validity sign. Accounting for all such lists is essential.

Lengths and types are finite disjunctions or conjunctions. The span equation can be replaced by $\|F(x)\|^2=\sum_i a_i^2$ for orthonormal lists. Everything is now in the ordered-ring language. Apply [real quantifier elimination](../RealObservationCharts/RealCharts.md) leaving the design variables free. This proves the theorem on successful designs. If the resulting set is nonempty, increase the budget geometrically from zero until the bounded synthesis procedure succeeds. That procedure tests every smaller budget too and gives an optimal tree. A positive answer guarantees termination of this search. A negative answer terminates it before any enumeration.

## The scalar shortcut

In one world coordinate there are only five forms to consider. Use an ordinary point $x=c$, approach from either side of a finite $c$, or tend to either infinity. Indeed the ultrafilter has a limit in the extended line. At a finite limit exactly one of equality, approach from below or approach from above is selected. The first nonzero Taylor coefficient in the chosen direction determines the sign. At an infinite limit use the leading coefficient with the appropriate parity. Conversely every such description realizes any finitely many of its signs, using an ordinary sufficiently close point. This shortcut avoids vector quantifiers and still retains isolated equality cases.

There is no complexity guarantee for either version. Real elimination over several flags may become very large. The unbounded conclusion concerns the existence of a finite tree, with no claim about arbitrary infinite protocols or a uniform price as designs vary.


## A multivariable reduction before building flags

If every probe involves the world only through a single common monomial $T(x)$, first project to $s=T(x)$. The program detects this when all nonzero world exponent vectors in the probes are positive integer multiples of one primitive vector. Probe polynomials then use the corresponding powers of $s$. Legality is existence of a legal preimage. A reply is valid if it works on **every** legal preimage. Eliminate those quantifiers before applying the scalar shortcut. Each transcript preserves its whole set of possible replies and all its prices. This also covers $\mathbb R^2$ with queries of the form $x_1x_2\ge q$ even when legal sets or answers are not functions of the product alone.

