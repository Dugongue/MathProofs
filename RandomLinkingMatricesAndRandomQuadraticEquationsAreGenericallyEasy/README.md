# Random linking matrices and random quadratic equations are generically easy

Status: **written proof, not independently audited.** Details in [Proof.md](Proof.md).

## Question

Two problems from the topology side of the Manin project are NP-hard in the worst case:
- whether a 4-dimensional 2-handlebody has a class of square d. This is representation by the linking matrix, and it is NP-complete for smooth definite handlebodies with rational homology sphere boundary;
- whether a map extends into S² over a pair with one relative top cell. This is equivalent to one integer quadratic equation, and it is NP-hard.

What happens for random instances: random linking matrices, random quadratic equations, and the induced extension problems?

## Results

Model: coefficients independent and uniform on {−H, …, H}, H ≥ 1 fixed, N unknowns or link components, N → ∞.

| # | Statement | Status |
|---|---|---|
| 1 | Small principal blocks certify p-adic universality: a 3×3 block with det prime to p (p odd); a 5×5 block with odd det and an odd diagonal entry (p = 2) | PROVED |
| A | For a random symmetric A, x ↦ xᵀAx represents every integer, with probability ≥ 1 − C_H θ_H^N (explicit bound in Proof.md) | PROVED, using the cited Eichler–Kneser local–global principle (indefinite, rank ≥ 4) |
| A1 | "Is there a class of square d in the random 2-handlebody X_A" is generically decidable by a linear-time errorless algorithm, with exponentially small abstention; also conditionally on rational homology sphere boundary | PROVED |
| B | A random quadratic equation in N unknowns has an integer zero with probability ≥ 1 − (1 − 2(2H+1)^{−2})^N, and a zero is found in linear time | PROVED (elementary) |
| B1 | Under the induced distribution, one-top-cell extension into S² exists with probability → 1, with an explicit realised class | PROVED (via the companion reduction) |
| – | Robust version of B as H → ∞ (integral Hasse principle for lattice cosets, rank ≥ 5) | sketch only, not claimed |
| – | Average polynomial time (Levin); constructive representation for A | OPEN |

**Exact picture.**
- Random linking forms are indefinite and locally universal at every prime, except on a set of exponentially small probability. On the complement, Eichler–Kneser makes every integer a square class.
- The worst-case NP-complete instances need definite forms, an event of probability ≤ 2((H+1)/(2H+1))^N.
- Random single quadratic equations are trivially solvable for fixed H. So the push-forward distribution on one-top-cell extension problems is generically easy.

In both cases the NP-hardness lives on an exponentially rare set.

## Known versus new

Known: Lemmas on unimodular p-adic lattices; the Eichler–Kneser theorem that indefinite forms of rank ≥ 4 satisfy the integral local–global principle; Chevalley–Warning; Hensel; the reduction between one quadratic equation and one-top-cell extension (companion package); nonsingularity of random symmetric matrices (Costello, Tao and Vu; Nguyen). Related but different: Bhargava, Cremona, Fisher, Jones and Keating compute the probability that a random form in n variables is isotropic, with n fixed and height → ∞. Not found in the literature: Theorems A, A1, B, B1 as generic-case statements for these topological problems.

## Weakest step

The cited Eichler–Kneser local–global principle (Proof.md, Lemma 3), not re-proved here. Theorem B is elementary but uses vanishing coefficients. It is honest only for fixed H.

## Open questions

1. Fixed N ≥ 5, height H → ∞: the limiting probability that a random form represents d, or is universal, as a product of local densities in the style of Bhargava–Cremona–Fisher–Jones–Keating.
2. A polynomial-time algorithm that, on a set of probability → 1, finds x with xᵀAx = d.
3. Average polynomial time: an exact algorithm of running time 2^{O(N)} for indefinite representation, which would upgrade A1 to AvgP.
4. Natural distributions on simplicial pairs (rather than push-forwards) for the extension problem.

## Credits

M. Eichler; M. Kneser; J. W. S. Cassels; J. S. Hsia; H. Hasse and H. Minkowski; C. Chevalley and E. Warning; K. Hensel; J.-L. Colliot-Thélène and F. Xu; K. P. Costello, T. Tao and V. Vu; H. H. Nguyen; M. Bhargava, J. E. Cremona, T. Fisher, N. G. Jones and J. P. Keating; M. Čadek, M. Krčál, J. Matoušek, L. Vokřínek and U. Wagner.
