# Boolean systems of sparse Laurent equations in moving unit groups

Fix bounds on a number field degree and on the number of monomials per equation. The input consists of a field $K$ in the power basis of a monic irreducible integer polynomial, a list $S$ of rational primes, and an arbitrary Boolean formula whose atoms are

$$
\sum_{i=1}^{l} c_i x^{a_i}=0,\qquad
c_i\in K^\times,\quad a_i\in\mathbb Z^k.
$$

The exponents are signed binary integers. Variables range over $U=\mathcal O_{K,S}^\times$ with all places above $S$ allowed. No generators of $U$ are supplied.

**Theorem.** Assume [OpenAI, *Vojta's conjecture and strong Bombieri–Lang*, Theorem A](https://github.com/openai/math/blob/0a7d702ba75db81ba09de7600adeefcd637588c1/preprints/Vojtas-conjecture-and-strong-Bombieri-Lang-December-11-2026/paper.pdf).

1. With both $k$ and $|S|$ unrestricted, feasibility is in NP. It is NP-complete already for Boolean formulas of binomial atoms over $\mathbb Q$ with $S$ empty. For conjunctions, four terms suffice for hardness.
2. With $k$ and $|S|$ bounded, the **entire solution set** has a polynomial-size description as a union of translates of connected subtori with finitely many subtranslates removed, intersected with $U^k$. Given an integral basis and decompositions of the listed primes as correct data, this description is computable in deterministic polynomial time. Without those data a polynomial-time verifier has a unique accepting certificate producing it. Existence, infinitude and emptiness therefore belong to $\mathrm{UP}\cap\mathrm{coUP}$. A finite solution set can be listed, with its coordinates given by binary power products.

These are written conditional implications. The compressed exponents matter even for fixed $K$. A tower of equations $x_{i+1}=x_i^2$ starting with $x_1=2$ already makes the last coordinate exponentially long in ordinary binary representation. The proof never expands those coordinates.

## Small ratios

Write $B$ for input length. We use the [bounded-degree radical estimate and lattice enumeration for moving unit equations](../UniqueCertificatesForMovingUnitEquations/). Specifically, whenever an atom holds, partition its terms into minimal vanishing blocks. In each block with anchor $j$ the quantities

$$
\beta_i=x^{a_i-a_j}\quad(i\ne j)
$$

are units of logarithmic height $O(B)$. Indeed, estimate (2) of the linked proof applies to the tuple of complete terms in that block. Its coordinate radical is supported above $S$ and the supports of the coefficients, of total log norm $O(B)$. The logarithmic discriminant is $O(B)$ by the polynomial discriminant. Dividing by the anchor and removing coefficient ratios gives the bound. The estimate uses bounded term count and field degree and is independent of $k$ and $|S|$.

In bounded degree an element of polynomial logarithmic height has polynomial-bit coordinates in the given power basis. Solve the embedding Vandermonde system by Cramer's rule and use the usual height estimates, noting that the conjugates of the primitive element have height $O(B)$. Membership of a nonzero element in $U$ is tested by checking that the leading and constant coefficients of its primitive minimal polynomial are supported in $S$. This is equivalent to integrality of both the element and its inverse over $\mathbb Z[1/S]$.

When $|S|$ is bounded the same linked proof gives polynomial-time enumeration of a polynomial-size superset of all units up to **any fixed polynomial logarithmic height bound**, given the stated arithmetic data. Briefly, enumerate valuations above $S$ and dyadic boxes at infinity. The valuation choices give a fractional ideal $J$. Scale its embedding lattice by the inverse box radii. The product of the radii with local multiplicities must be between $NJ$ and $2^{[K : \mathbb Q]}NJ$. Then the norm inequality for nonzero members of $J$ bounds the scaled shortest length away from zero. Fixed-dimensional lattice enumeration lists the candidates. The counts of boxes and valuation vectors are polynomial because both the field degree and $|S|$ are bounded.

## A binomial solver with compressed roots

Consider a polynomial-size system of equations $x^a=\beta$ with polynomial-bit exponents and explicitly given polynomial-bit units on the right. Apply Smith normal form to the exponent matrix, retaining the unimodular transformations, which are polynomial-bit computable by [Kannan and Bachem](https://epubs.siam.org/doi/10.1137/0208040). The column operations are invertible monomial coordinate changes on $U^k$. Row operations combine equations multiplicatively. We obtain conditions

$$
z_j^{d_j}=\prod_i\beta_i^{b_{ji}}\quad(d_j>0)
$$

and consistency tests $1=\prod_i\beta_i^{b_i}$. The remaining coordinates are free.

Equality of a binary power product to one is polynomial-time testable here. Read the absolute exponents in parallel from their highest bits, inverting bases for negative signs. With $h$ bits unread the partial exponents differ by less than one from the final exponents scaled by $2^{-h}$. If the final product is one, taking logarithms at all places gives partial height at most the sum of base heights by the triangle inequality and product formula. Intermediate squarings and multiplications cost at most three times this bound. In the power basis the polynomial height bound gives a computable polynomial bit cutoff by the Vandermonde estimate above. Reject on overflow. This proves soundness and completeness of exact equality testing with polynomial work.

For a root equation divide $b_{ji}=d_j q_i+r_i$ with $0\le r_i<d_j$. Write

$$
z_j=w_j\prod_i\beta_i^{q_i},\qquad
w_j^{d_j}=\prod_i\beta_i^{r_i}.
$$

Every possible $w_j$ satisfies $h(w_j)\le\sum_i h(\beta_i)$, regardless of the size of $d_j$. Thus in NP we guess $w_j$ explicitly and check its equation by the power-product test. In bounded $|S|$ we can enumerate all these roots by the lattice procedure. There are only constantly many successful roots per equation since they differ by roots of unity in a field of bounded degree. The choices of these roots and the free coordinates describe all solutions. After transforming back, each branch is a translate of a connected subtorus by a point of $U^k$, represented by monomial formulas with compressed constants. The free coordinates are independent and the monomial change is unimodular.

## Verification with arbitrary negations

Guess truth values satisfying the Boolean formula. For each proposed true atom guess a minimal block partition and the small ratios from the first section. Verify each normalized sum $c_j+\sum_{i\ne j} c_i\beta_i=0$ within its block. Minimality need not be checked. Solve the resulting binomial system by the preceding NP procedure, choosing one branch.

If $U$ is finite, its members are roots of unity of uniformly bounded order. By the unit theorem this case occurs exactly for $S$ empty and $K$ rational or imaginary quadratic. We may simply guess a complete tuple and evaluate all atoms using exponents modulo the torsion order. Suppose henceforth that $U$ is infinite. Its Cartesian powers are Zariski dense in the corresponding tori, by induction on the number of variables. Consequently any finite collection of nonzero Laurent polynomials in the free coordinates can be simultaneously kept nonzero on a tuple of units. This follows by applying density to their product, and includes the case of no free coordinates.

For each proposed false atom, substitute the binomial parametrization. The exponents of free variables can be computed exactly in polynomial time. Group equal exponent vectors. The polynomial is nonzero precisely when at least one group has a nonzero coefficient, which is a sum of compressed power products.

To certify nonvanishing, guess such a group and a rational prime where the sum remains nonzero. Clear no large powers. Avoid primes dividing the denominators of the power-basis coordinates of all bases and their inverses. Reduce in the power-basis algebra modulo the prime and evaluate by modular powering. A nonzero residue proves nonvanishing even if the algebra is not a field. Conversely a nonzero group coefficient has logarithmic height at most $2^{\mathrm{poly}(B)}$ by the bounds on the binary exponents and heights of bases. At least one nonzero rational coordinate has numerator with at most $2^{\mathrm{poly}(B)}$ bits by Cramer's rule. Together with the excluded denominators this rules out at most exponentially many primes. The prime number theorem supplies an eligible prime of polynomial bit size. Guessing one per false atom therefore suffices.

The normalized true equations hold identically on the chosen branch and the false atoms can be avoided simultaneously. This proves NP membership without a bound on the number of independent units. For hardness use Boolean satisfiability with $x_i=1$ as Boolean atoms and $x_i\in\{\pm1\}$. For conjunctions use positive one-in-three satisfiability with $x_i+x_j+x_k+1=0$ encoding exactly one positive sign. These reductions use $K=\mathbb Q$ and $S$ empty.

## Computing all solutions with bounded variables and primes

Finite $U$ now permits direct enumeration. For infinite $U$, enumerate the partitions and small ratios for every atom using the lattice procedure. The term bound is fixed, so each atom gives polynomially many binomial systems whose union is its exact truth set. Include the empty system. Form the intersections of every selection of at most $k$ of the nonempty systems, retaining their original explicit right sides. Apply the binomial solver to each intersection. The number of branches per intersection is bounded since $k$ and the number of roots of unity are bounded. This gives a polynomial list of translates $Y$ with $U$-points.

For each such $Y$ compute which of the original binomial systems hold identically on it. This requires only substituting monomials and checking the free exponents and a constant power product. Record the piece obtained by removing from $Y$ its intersections with **all** systems that do not hold identically there. Each removed intersection can be left in binomial form or decomposed into subtranslates by the same solver. For the decomposition, solve the original at most $k$ systems together with the additional one, and keep the components lying in $Y$. The first systems have disjoint connected branches since they come from fixed Smith coordinates. Each new component lies entirely in one old branch by connectedness. Containment is again a monomial test. All these operations take polynomial time.

Every recorded piece has a constant truth assignment for the original atoms. Keep it exactly when the Boolean formula accepts that assignment. The piece is dense on its translate in the sense of $U$-points because the removed intersections are proper closed sets and the free unit parameters are Zariski dense. In particular a positive-dimensional piece supplies infinitely many solutions.

To verify coverage, take any $x\in U^k$ and start with the full torus. Whenever a system holds at $x$ but not identically on the current translate, intersect with it and choose the connected branch containing $x$. The dimension strictly decreases. After at most $k$ such choices the resulting translate is among those listed and $x$ survives its removals. Thus the retained pieces give precisely the desired solution set. If all surviving pieces have dimension zero, list their single points and deduplicate by the power-product test.

Finally the arithmetic data needed throughout have a unique polynomial-size certificate as in the [moving unit enumeration proof](../UniqueCertificatesForMovingUnitEquations/). Use the sorted factorization of the defining polynomial discriminant to compute a canonical integral basis, and sorted Hermite bases of all primes above $S$ with their multiplicities. Verify quotient fields and the factorization of each listed prime ideal product. Canonical encodings and deterministic ordering of all subsequent computations give one accepting certificate for the output. Testing the output property or its complement on this certificate proves the stated unambiguous decision bounds.
