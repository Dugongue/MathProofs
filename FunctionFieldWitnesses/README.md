# Rational functions, multiplication and bad reduction

**Status.** These are partial results on [ProofAtlas 276](https://www.proofatlas.ai/open-problems/#problem-provisional-top500-omission-waves-010-014.018). Given a polynomial in any finite number of variables with coefficients in $\mathbf Z[t]$, does an algorithm always decide whether it has a zero in $K=\mathbf C(t)$? The symbol $t$ names the transcendental generator. **The question remains open here.** We do not assume an oracle for orders of vanishing, degrees, reduction types or cardinalities in the original problem.

The central tension is explicit. An extra comparison of two integers attached to elliptic curves would recover multiplication. Yet a broad class of attempts to implement multiplication inside the field forces the witness families themselves to have quadratically many bad places in the size of the product.

## The two main arguments

**[Recovering multiplication from branch counts](Count.md).** Let $B(h)$ count the bad places of the quadratic twist $hY^2=X^3-X+1$. We construct a fixed algebraic expression $h(u,v)$ on two elliptic integer codes satisfying
$$
 B(h(u,v))=8(u^2+v^2).
$$
Consequently a single equality between two counts tests $xy=p$. The positive existential theory augmented by that comparison is undecidable. All twists used have a rational origin and the same constant modular invariant. Counting bad places and asking for a rational point on these twists are different tasks. The open step is a uniform existential definition of that comparison on the indicated inputs or a different route to the original question.

**[A lower bound for ordinary field witnesses](Growth.md).** Consider a fixed finite list of tests on these codes using existential integer and constant parameters, finite algebraic choices, and points in opens of products of moving smooth positive-genus curves. Let $b$ count the distinct bad places of their Jacobians together. If successful tests imply $p=xy$, every success with both inputs sufficiently large in absolute value has
$$
 b\ge c|xy|^2
$$
for a constant $c>0$ depending on the tests. For $p=x^2$ the bound is $c|x|^4$. There is no prior size bound on any auxiliary integer. The proof uses equidistribution on elliptic subtori, monodromy, and descent of both Jacobians and their torsors. It covers singular witnesses of relative dimension at most one by working on the piece containing each witness.

More generally, if each input has finitely many outputs, every success is within $C\sqrt b$ of one of finitely many rational affine functions of the input. The argument also covers extra homogeneous spaces of connected groups with open conditions, counting bad places of the associated abelian quotients. The constants and affine functions are not computed.

## Complementary results

| Note | Result | Boundary |
|---|---|---|
| [Bounded bad reduction](Elliptic/Proof.md) | At every fixed bound on bad Jacobian places, soluble open curves on the codes give only finite unions of products of lattice conditions and constant conditions. Includes a comparison of bad reduction of a curve and its Jacobian. | The descriptions can be ineffective. The argument also covers open torsors under any fixed abelian variety. |
| [Higher-genus variation](Higher/Proof.md) | Two shared moving integer directions with unramified complementary monodromy confine sound multiplication inputs to finitely many lines. A separate theorem excludes moving curves with a nonzero fixed isotrivial abelian quotient of their Jacobians. | Arbitrary independent moving directions are outside the first assertion. |
| [Picard ranks and homogeneous spaces](Sections/Proof.md) | Rational-point existence on arbitrary homogeneous opens and geometric Picard rank of smooth projective surfaces have the same Turing degree. One surface rank suffices for the forward computation. The reverse uses finitely many nonadaptive Jacobian twists. | This is a reduction. The divisor Tate conjecture would give a decision algorithm on this class. A general closed incidence condition need not be homogeneous. |
| [Finite covers of arbitrary abelian varieties](Abelian.md) | Even quantification over points of fixed non-isotrivial abelian varieties with quasi-finite tests cannot interpret an infinite order. | Conditional on [Gao v2, Theorem 1.3](https://arxiv.org/pdf/2511.17010v2#page=4). The other arguments do not use this preprint. |

## What was checked

* The named parameter survives the conversion from systems to a single polynomial since $a^2-tb^2=0$ forces both entries to vanish. Algebraic constants introduced during a construction are handled by conjugacy. Auxiliary complex constants in the obstruction results enlarge the class of tests being excluded.
* The finite-cover argument for moving parameters keeps the actual lift, including descent. The bad-place count uses smooth transverse hits on the quotient after extending the local systems across irrelevant boundary components. Intersection multiplicity alone would not justify a count of distinct places.
* A rational point on a positive-genus curve need not survive deleting a closed set. The proofs track open conditions, including the case of a finite group of rational points.
* The surface argument counts the contribution of the constant part of the Jacobian and uses a closed-subgroup certificate to handle an open with no rational point. The [December manuscript on Mumford–Tate for abelian varieties](https://github.com/openai/math/blob/main/preprints/The-Mumford-Tate-conjecture-for-abelian-varieties-December-11-2026/README.md) concerns abelian varieties. We found no implication there giving the divisor Tate conjecture for arbitrary surfaces and use no claim from that manuscript.
* Run [Check.py](Check.py) with Python 3 and SymPy to reproduce [these finite checks](Results.txt). The script computes elliptic multiples in a rational function field, checks degrees, simple roots and disjoint supports for small indices, and tests the signed count formula. The general proofs are mathematical arguments with internal cross-review. They have not been formally verified or independently refereed.

The two earlier arguments used by title are *Finite lifts of elliptic integer codes cannot read multiplication* and *A restriction on the geometry of multiplication witnesses*. For context on the exact question see [Poonen's lecture notes](https://math.mit.edu/~poonen/papers/aws2003.pdf) and [The decidability frontier of Diophantine problems, §5](https://hexagonmath.org/pdf/2612.00860v1). No priority claim is made.
