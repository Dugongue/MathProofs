# Generic decidability at fixed shape, and the undecidability locus

**Status: internally audited by adversarial re-derivation on 2026-12-07; not human-reviewed.** Informal proofs. Theorem 1 uses the circle-method theorem of Birch for polynomials whose top-degree part has a small singular locus, in the inhomogeneous form attributed to Schmidt (see also van Ittersum, arXiv 1709.05126); this is QUOTED, not re-proved, and is the weakest step. Theorem 2 is elementary and unconditional. Undecidability inputs: Jones's universal equation (degree 4, 58 natural-number unknowns, 1982). For the specific product count 99 only, Z.-W. Sun's universal system (arXiv 2609.01594, preprint).

## Question

Is the undecidability of Hilbert's tenth problem, and of the product-system fragments H_n, concentrated on a negligible set of instances when instances of a fixed shape are ordered by the size of their coefficients?

## Results

| # | statement | status |
|---|---|---|
| **Thm 1** | Fix d ≥ 4 and n ≥ max(n_0, (d−1)2^d + 1), where n_0 is a fixed number of integer unknowns making degree-4 equations universal. Then H10 for polynomials of degree ≤ d in n integer unknowns is **undecidable**, yet **decidable on all but O(1/H) of the polynomials with coefficients in [−H, H]**: off a proper Zariski-closed set, solvability is decided by a definiteness test and finitely many p-adic tests | PROVED modulo inhomogeneous Birch (quoted) |
| **Thm 2** | Product systems of shape (s unknowns, r linear equations, n products), k = s − r. (a) k ≥ 3n: off a rank-deficiency hypersurface, solvability is a congruence condition modulo an explicit D, decidable. (b) k < n: generic instances have no complex solution. (c) k = n: generic instances are zero-dimensional. In all three regimes H_n is generically decidable with O(1/H) exceptions, although for n ≥ n_1 it is undecidable in every shape with r ≥ r_0, k ≥ k_0. Corrected: unconditional for some n_1 (Jones + Skolem); n_1 = 99 is the project's count from Sun's preprint | PROVED |
| — | Middle band n < k < 3n | OPEN; k = n + 1 contains integer points on generic affine curves (effective Siegel) |
| **Def/Thm 3** | **Undecidability locus** UL: for a problem on the integer points of a coefficient space, the unique smallest Zariski-closed set off which the problem is decidable. Exists by Noetherianity; empty iff the shape is decidable; proper ⇒ generically decidable with O(1/H) error | PROVED |
| Thm 4 | For H10 at shape (n,d): UL is a closed cone, invariant under all affine substitutions x ↦ gx + v with g ∈ SL_n^± (Zariski closure of the integral affine group); it contains every constant-term line through a polynomial with undecidable value set; dim UL ≥ m + 2 where m is the number of essential variables of such a polynomial; under the hypothesis of Thm 1, UL ⊆ {Disc F_d = 0} ∪ (closure of the polynomials with singular affine zero set) | PROVED (last clause modulo Birch) |
| Prop 5 | Thinnest algebraic carriers: finite sets of instances are decidable, lines can be undecidable; so 1 is the least dimension of an irreducible family carrying undecidability, attained for H10(Z) (constant-term lines), H_n (right-hand-side lines; unconditional for large n) and degree sets (one fixed pair) | PROVED |
| Conj A | UL(n,d) ⊆ { f : dim Sing(F_d) ≥ n − (d−1)2^d } for n > (d−1)2^d | CONJECTURE |
| Conj B | H_n is generically decidable in every shape | CONJECTURE |

Here F_d is the degree-d part of f and Sing(F_d) ⊆ C^n is the affine cone where its gradient vanishes.

## Audit (2026-12-07)

| # | Verdict | Notes |
|---|---|---|
| Thm 1 | VERIFIED-MODULO-UNREAD (inhomogeneous Birch; Deligne) | Re-derived: the projective closure is smooth at infinity because F_d is nonsingular, hence geometrically irreducible. The singular series is positive off the discriminant. The definite case was checked separately. The inhomogeneous Birch statement itself was not read; Browning–Heath-Brown's work on forms in many variables is a citable source. |
| Thm 2(a), (b), (c) | VERIFIED | |
| Thm 2 "undecidable in every regime, cond. Sun" | GAP-REPAIRED | It is unconditional for some n_1 (Jones's equation plus Skolem's reduction, then padding). Sun's preprint is needed only for the specific value 99, which is a project derivation; another package gives 107. |
| Thm 3; Thm 4(a)–(d); Prop 5 | VERIFIED | The last clause of Thm 4 is modulo Birch. |
| Conj B | open, narrowed | ProductSystemsFixedShapeBand leaves only n + 2 ≤ k ≤ 2n. |

Classification: Thm 1 is FOLKLORE-LIKELY (a direct consequence of Birch). Thms 2–4 are NOT-FOUND-IN-LITERATURE.

## What is known and what is new

KNOWN: Birch's theorem and its inhomogeneous form; Jones's universal pair (58, 4); Skolem's reduction to degree 4; generic-case complexity of H10 in other encodings (Rybalov: arithmetic schemes and Skolem systems over Z strongly generically undecidable, Skolem systems over N without zero generically decidable; parametric families of both kinds). Poonen–Voloch and Bhargava study local solubility densities of random equations (projective, positive-proportion phenomena), a different question.

NEW (as far as our searches found): the statement that H10 at a fixed universal shape is generically decidable in the height ordering (Theorem 1 is a direct consequence of Birch's theorem, but we found it nowhere stated as a decidability result); the shape analysis of H_n (Theorem 2); the undecidability locus and its structural properties (Theorems 3, 4).

## Open questions

1. The middle band n < k < 3n for H_n; the case k = n + 1 needs effective integer points on generic complete-intersection curves.
2. Conjecture A: the semidefinite top forms with real zeros are the only gap between Birch's range and the conjecture.
3. Compute any nonempty UL exactly, or prove that (n, d) ↦ UL(n, d) is not computable (computing it would in particular classify the decidable shapes, which is open, e.g. for H10 in two variables).

## Credits

B. J. Birch; W. M. Schmidt; J. van Ittersum; J. P. Jones; T. Skolem; M. Davis, H. Putnam, J. Robinson, Yu. Matiyasevich; Z.-W. Sun; C. L. Siegel; S. Lang, A. Weil, P. Deligne; A. Rybalov; B. Poonen, J. F. Voloch; M. Bhargava; A. Borel (density theorem).

Full proofs: [Proof.md](Proof.md).
