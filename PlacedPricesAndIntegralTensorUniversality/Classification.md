# Two-location prices classify partial integral restriction

Let $T$ be a fixed nonzero integral scalar tensor on $n$ labelled sites, viewed as a multilinear form on finite free lattices. At site $i$ choose a list of arbitrary integer vectors. A partial restriction specifies a finite set of entries of the resulting array, each equal to a given integer. A vector at a given list position is reused in all observations using that position. No sums, inequalities or named input vectors are supplied. We classify the decision problem as the prescriptions vary for this fixed $T$.

For a subset $S$ place its sites at 0 and the remaining sites at 1, grouping indices at a common location. The resulting bit cost is
$$
c(S)=\log_2\operatorname{rank}_{\mathbb Q} T_{S\mid S^c}.
$$
Set the empty and full costs to zero. This is independent of the choice of normalized placed spectral price. At two locations a matrix of rank $r$ is locally equivalent over the field to a diagonal of size $r$, with price $\log_2 r$ at distance one. We use the placement conventions of OpenAI, *Euclidean geometry in the asymptotic spectrum of tensors* (24 November 2026). Arithmetic realizability always uses the original integer lattices.

## Theorem A. A complete price test

The following conditions are equivalent.

1. Partial integral restriction of $T$ is decidable.
2. Every singleton costs at most one bit, and every singleton of cost one has a distinct partner $j$ with $c(\{i,j\})=0$.
3. Up to a nonzero integer scalar, $T$ factors into primitive integral unary forms and rank-two matrices on **disjoint pairs** of sites.
4. The polynomial of $T$ over $\mathbb Q$ has no irreducible factor meeting three sites and no two-site factor of matrix rank greater than two.

In all other cases the problem is computably enumerable complete, under computable many-one reductions. This includes every genuinely multipartite tensor on at least three sites, meaning rank greater than one across every nontrivial bipartition. Zero is a separate trivial case. To apply the test one need only compute integer ranks, with no numerical logarithms.

### Interaction blocks

Write $F$ for the multilinear coordinate polynomial in distinct variable blocks. In a factorization, each factor is multihomogeneous. Indeed for any block the lowest and highest degrees add under multiplication in a domain. Since $F$ has degree one in each block, its irreducible factors partition the sites. Gauss's lemma gives primitive integer factors times integer content. A cut costs zero exactly when it separates no factor. The forward implication follows by factoring the rank-one flattening over the rationals and using uniqueness, and the reverse follows by multiplication.

There is also a local test for membership in one block. Join sites $i,j$ when some contraction fixing all other slots at integral vectors has matrix rank at least two. If they lie in different factors all such matrices have rank at most one. Within an irreducible factor $f$ choose partial derivatives $f_i,f_j$ in these slots that are not identically zero. Then
$$
f f_{ij}-f_i f_j\ne0
$$
as a polynomial, since $f$ cannot divide either nonzero derivative by its block degree, and it is prime. The expression is a minor obtained by testing the variable slot vectors and the corresponding unit directions. Other factors multiply it by their squares. A nonzero polynomial has a nonzero evaluation on an integer grid of unbounded size. Thus the interaction graph is exactly a union of cliques, one per factor.

In particular the price test is equivalent to the factorization test. A singleton of zero cost is a unary factor. A positive singleton inside a zero-cost pair must belong to a two-site factor with its partner. Its rank is two precisely at unit cost. This proves the equivalences among 2–4.

### Decidable side

For a fixed product on disjoint sets of sites each observation is a product of independent factor observations times the content. Reject an incompatible content. For a nonzero required product, branch over finitely many ordered signed divisor tuples. For a zero product, select one factor that must vanish. The resulting instances on the separate blocks are independent after checking consistency of repeated cells. Unary primitive forms are surjective. The rank-two matrix procedure is given at the end of [the foundation chapter](Foundation.md). This step is specific to integer realizations.

### Arithmetic side

If a singleton costs more than one bit, the mode rank is at least three. The [mode-rank theorem](Foundation.md) applies. Otherwise every nontrivial mode has rank two. If 2 fails, some factor meets at least three sites. Choose any three in it. By the interaction argument, for each pair one of its rank-two minors is nonzero for some contraction. As a function of the vectors **outside** the triple, the condition that the corresponding pair still admits such a minor is a nonempty Zariski open condition. Concretely keep the successful value of the third vector in each of the three tests and multiply the three resulting nonzero polynomials in the remaining vectors. Choose a common integer tuple at which the product is nonzero. The three tests need not use the same third vector.

Freeze the outside sites there using a full frame, as in the foundation chapter. Each of the three remaining ranks is at least two, and at most two by the original flattenings. The [binary theorem](Binary.md) therefore applies. Every constraint is still a single entry after inserting the frozen vectors. Integer search gives the matching upper bound.

This last step is where an arithmetic theorem enters the price classification. It uses Bhargava–Burungale's Diophantine definition over the rationals and Poonen's projective encoding. The mode-rank-at-least-three branch needs neither.

## Consequences

**Fixed observation patterns.** In every hard case one fixed finite pattern realizes a complete set. For mode rank at least three one prescribed cell can vary linearly in the input. The binary proof uses three cells with prescribed fixed multiples of $(1+8k)^2$ for an input natural $k$. The format can be made fixed even as the parameter ranges over all naturals. Both branches admit hard families soluble over the rationals, the reals and every ring of $p$-adic integers, including compatible solutions modulo all moduli. Padding the tensor by zero directions and acting by the determinant-one shears of the foundation chapter gives the corresponding fixed-orbit result. This is about coordinate sections of the orbit, not ordinary tensor isomorphism.

**Manin systems and alternating moves.** Given any fixed nonzero integral bilinear pairing, solvability of systems of integer linear combinations of its values is enumerable by searching assignments. Encode the system by a natural number. The binary theorem implements this particular enumerable predicate by a fixed observation pattern, even in the rank-two modes where one cannot simply add several observations together. In the other direction [Ganz, Theorem A](https://hexagonmath.org/pdf/2612.00484v2#page=2) gives enumerable completeness of the existential Manin problem, so it accepts a computable many-one reduction from every hard tensor problem here. No polynomial bound on witnesses follows.

For a game in which quantified natural inputs set the designated parameters and the terminal test is completion, each fixed alternating prefix ending existentially realizes a complete predicate at its corresponding arithmetic level. Take a complete predicate with a recursive terminal relation, compile that relation once and absorb completion into the last existential block. A many-input relation uses the same arithmetic construction with one register per input. Membership follows from enumeration of the final integral witnesses. These are games on prescribed numerical parameters, with the parameter conventions just stated.

**Product law.** Put several nonzero tensors on a common site set, adjoining trivial unit factors where necessary. Group indices at the same site in their product. The product is decidable exactly if each factor is decidable and no site is active in two factors, where active means positive singleton cost. Indeed all cut costs add by the Kronecker rank formula. Overlap forces a singleton of cost at least two. Without overlap the nontrivial factors have disjoint supports, so their interaction blocks persist unchanged. In particular the least hard positive power is 1 on the hard locus, 2 on the decidable locus with at least one active site, and infinity on simple tensors.

**When a merger activates arithmetic.** For a decidable tensor draw its disjoint rank-two edges and collapse any partition of sites. Erase loops, which have become unary factors. The grouped problem is decidable exactly when the resulting multigraph has maximum degree at most one. A block crossed by $r$ edges has flattening rank $2^r$, since the edge factors are independent. In particular two crossed edges suffice even if they share their new opposite endpoint. This concerns grouping, which allows arbitrary joint local vectors.

**Geometry under specialization.** In a fixed format the decidable locus of integral tensors is the integral part of a finite union of explicit closed determinantal sets. For each partial matching impose rank at most one across each matched pair against the rest, rank at most one for every unmatched singleton and rank at most two for every matched singleton. Use minors of sizes two and three. The union describes exactly the price test, including zero. It is invariant under local basis changes, and is preserved under local linear maps and their algebraic limits, by the rank bounds. In particular if a degeneration has integral endpoint on the hard side then its integral source must already be hard. The reverse implication need not hold.

**A measurement with finite tolerance.** Singleton costs are either 0, 1 or at least $\log_2 3$. Pair costs are either 0 or at least 1. Absolute errors strictly less than $(\log_2 3-1)/2$ suffice for the classification with singleton and pair readings. No estimates of higher cut prices are required.

## The least change of observation that activates arithmetic

Keep all individual prescriptions. In addition allow a row $T_I-T_J=c$ where the two index tuples disagree in at most $r$ slots. Let the radius be the least $r$ giving enumerable completeness. For every nonzero integral form of order at least two it is given exactly by the following table.

| Price data | Radius |
|---|---|
| Fails the decidable price test | 0 |
| Passes, with at least one active site | 1 |
| All singleton prices zero | 2 |

This is a quantitative version of the passage from individual observations to the two-term systems of Manin and Ganz. It measures how many sites a comparison needs to change, independently of the number of tests.

For the middle row pin all other factors to fixed nonzero values using the frame and absorb their common multiplier in the right sides. Take Smith bases on a rank-two edge with weights $a,d>0$, $d=ah$. After radical reduction its table is $aX_1Y_1+dX_2Y_2$. Fixed-vector tests are available by the frame. A one-site comparison with the other vector fixed at a basis vector copies any chosen coordinate between vectors on that side. These copies and pins let us assemble pairs of coordinates independently.

Store each integer $x$ as the second coordinate of a left vector $(0,x)$. Make a left vector $(u,0)$ and compare it with $(0,x)$ against $(1,1)$ to obtain $u=hx$. Make a right vector $(w,1)$ and test against a left vector $(h,-x)$ to zero to obtain $w=x$. Here the negative coordinate can be created without any prior arithmetic: test a fresh left vector $(hx,v)$ against $(1,1)$ to zero, copying its first coordinate from the preceding vector. This gives $v=-x$, which can be copied. Now compare
$$
(hx,y)\ \text{and}\ (0,z)\ \text{against}\ (1,1)
$$
to impose $x+y=z$. Compare
$$
(hx,0)\ \text{and}\ (0,z)\ \text{against}\ (y,1)
$$
to impose $xy=z$. All comparisons share the right list position. The coordinate copies in this construction can also be made on the left only, as each right carrier is used directly. Thus even a single fixed site where differences are allowed suffices if chosen on an active edge.

For a simple tensor each observation is an integer content times a product of scalar entries. A one-site difference replaces one factor by a difference of two integers. After dividing out content, a nonzero target leaves finitely many signed divisor choices for these factors. A zero target selects a vanishing factor. What remains in every branch is an integer linear system. Therefore radius one is decidable.

At radius two pin all but two primitive factors to 1. The two remaining slots now give ordinary scalar products times the content. Compare $(x,1)$ and $(1,y)$ as **pairs of scalar inputs** to tie $x=y$ or impose successor. Compare $(x,y)$ with $(z,1)$ to get $xy=z$. For addition require
$$
(zx+1)(zy+1)=z^2(xy+1)+1
$$
at $(x,y,z)$ and $(x+1,y,z+1)$. Their residuals are $z(x+y-z)$ and $(z+1)(x+y-z)$. The two equations therefore impose precisely $x+y=z$ using multiplication and successor. Integer Diophantine representability proves completeness, and enumeration gives membership.

In particular disjoint bits and a simple product both have decidable individual observations, but they have different comparison radii. The same prices predict both the power threshold and the comparison threshold.

## The finite-field boundary

For a fixed tensor over any fixed finite field, the same individual-entry problem is in P on zero and simple tensors and NP-complete on **every** nonsimple tensor. In particular the integral matching exception disappears over finite fields. No lower bound on field size is needed.

For a simple tensor every factor value is an independent scalar. Nonzero cells force their participating variables to be nonzero. Set the remaining variables to zero and check the zero cells. For the nonzero cells fix an isomorphism of the multiplicative group with a cyclic additive group. The resulting linear congruences are decidable in polynomial time by integer normal forms.

For a nonsimple tensor some two-slot contraction has matrix rank at least two. To see this, the polynomial factor argument above works over the field in any characteristic: derivatives can be taken in a variable with nonzero linear coefficient. Some symbolic two-by-two minor of the contraction is therefore a nonzero polynomial in the other slot vectors (expand the successful minor in basis coordinates). It is homogeneous of degree two in each frozen vector. Such a polynomial cannot vanish at every tuple, even over the field of two elements. For one vector evaluate at basis vectors and their pair sums to recover every coefficient. Iterate over the vector blocks. This yields the required contraction. Use the frame over the field, where invertibility suffices, and choose bases for its matrix. Pin surplus active coordinates to zero by basis tests. This leaves dot products in dimension two.

For a graph choose a left vector $u_v$ per vertex and force it nonzero by prescribing dot product 1 with a private right vector. For each edge orient it arbitrarily from $v$ to $w$ and choose a fresh right vector pairing to 0 with $u_v$ and 1 with $u_w$. This is possible exactly when the two projective directions differ. The problem is therefore at least as hard as coloring with $q+1\ge3$ colors, the number of directions in the plane over a field of size $q$. The translation has linear size and membership in NP follows by listing vectors.

For a fixed integral tensor, its mode ranks are unchanged modulo all but finitely many primes, by choosing nonzero maximal minors. Thus the eventual finite-field classification and the integer classification can both be read from the rational cut profile. This compares families of decision problems. It does not assert that local solutions combine into an integral solution.
