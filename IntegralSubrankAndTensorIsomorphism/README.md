# Integral subrank, local approximation and tensor isomorphism

Five research manuscripts. These are written arguments awaiting independent review. The named questions motivate parts of the work. The statements below specify which cases are addressed.

## Integral subrank two

**[The residue-field criterion](UnitTwo.md).** For an integral three-tensor $S$ of arbitrary dimensions, the following are equivalent.

1. Three integral maps carry $S$ to the unit tensor $U_2$.
2. For every prime $p$, three maps over $\mathbb F_p$ carry the reduction of $S$ to $U_2$.

In particular, prime powers impose no extra test. The argument chooses four contracting vectors while controlling all exceptional primes, then constructs two simultaneous unimodular bases. The resulting decision problem is polynomial-time many-one equivalent to testing whether a unit is a square modulo an odd integer. Hardness already holds on $3\times3\times3$ tensors. Positive instances have polynomial-bit witnesses in the original maps.

## Local approximation for general targets

**[High geometric rank](Approximation.md).** For a target of size $a\times b\times c$, let $d$ be its last flattening rank. Write $g$ for the input's [geometric rank](https://arxiv.org/abs/2002.09472). Suppose $g\ge ab+1$ and either $d=ab$ or $g\ge ab+bc+ca-d$. Then solutions modulo all positive integers imply an integral solution. One can simultaneously approximate finitely many prescribed integral local solutions to arbitrary finite precisions, assuming local solubility everywhere.

This gives a decision procedure in that range, including the $W$ target for $g\ge10$. Section 7 gives another criterion for $W$ at lower geometric rank. For the full target $F_{a,b}$ only residue fields need be tested. The threshold $ab+1$ for the latter theorem is sharp in general, by a nonprincipal ideal construction. The general integral $W$ problem is still open here.

## Isometry, proof complexity and integral pencils

**[Arbitrary Jordan lengths with binary multiplicities](Filtered.md).** For operators over any finite field, assume each elementary divisor $f^j$ occurs at most twice. Under their centralizer groups, tensor transport for lists of order at most three admits Las Vegas polynomial-time decision and exact counting, deterministic in fixed characteristic. This also holds for isometries when the operators are the asymmetries of nonsingular bilinear forms. Semisimplicity and initial projective markings are unnecessary. Sections 7–8 handle the small-field and small-characteristic exceptions, including the binary quadratic and quartic forms arising from non-inner cocycles. This advances [Chen, Grochow, Qiao, Tang and Zhang, Question 1.11](https://arxiv.org/pdf/2306.03135#page=10). Higher multiplicities remain outside the theorem.

**[Proof degree from finite rank-one sections](Bounds.md).** Suppose the rank-one section of a supported $a\times b\times c$ tensor's slice space is finite and reduced, spans both factors separately, and admits interpolation in degree $h$. Geometric nonisomorphism to any target has Nullstellensatz degree $O(c+(a+b)h)$ without field axioms. This gives linear bounds when $h$ is bounded or $ab=O(c)$, including some sections with exponentially many points. A separate ordinary Polynomial Calculus argument covers bounded nonreduced structure. The unrestricted linear bound in the direction of [Galesi, Grochow, Pitassi and She, Questions 7.1 and 7.4](https://arxiv.org/pdf/2305.19320#page=31) remains open.

**[Integral pencils and commutative orders](Orders.md).** With the stated Azumaya condition on the reduced endomorphism order, each fixed substitution requires at most one commutative ideal principality decision. The proof also handles the moving substitution for at least three geometric rank drops, two rational drops or an imaginary conjugate pair. The condition includes pencils without repeated rational indecomposables. The reduction applies to singular pencils and to regular pencils with repeated determinant roots. General reduced orders and the remaining moving substitutions require further work.
