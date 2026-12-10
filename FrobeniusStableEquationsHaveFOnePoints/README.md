# Frobenius-stable equations have F₁-points

**Status: written proof, not independently audited.** Unconditional. The inputs are Skolem–Mahler–Lech, Borger–de Smit, Wilkerson, Manders–Adleman and Davis–Putnam–Robinson–Matiyasevich. No computation is used as proof.

## Summary

Hexagon 2612.00977 shows that a Frobenius-lift structure (a Λ-structure, or invariance under coordinatewise power maps) forces the zeta factors of a scheme to be cyclotomic integral-Tate. It also shows that this needs as many independent prime powers as there are components. This package proves the Diophantine counterpart, which is stronger and needs only one power map.

Let X be a closed subset of affine or projective space over a field K of characteristic 0, invariant on K-points under one power map x ↦ x^m with m ≥ 2. Then X has a K-point iff it has a point with coordinates in μ(K) ∪ {0}, an F₁-point. More precisely, every K-point z produces an F₁-point w and a split torus T_z, of dimension the multiplicative rank of z, with w·T_z ⊆ X. Consequences:

- over Z and Q, solvability of such systems is decided by {0, ±1}-points;
- solvability and infinitude are both NP-complete under a decidable promise;
- characteristic 0 and closedness are both necessary.

On the finite side, every nonzero Λ-ring finite over Z has a Λ-point to Z, by Borger–de Smit and the element 0 of the monoid Ẑ. So no finite flat Z-algebra without a Z-point carries a Λ-structure, which recovers and explains the Z[ζ_5] example of 2612.00977.

On the Γ-ring side (Hexagon 2612.01063), the Connes–Consani square HZ ∧_S HZ retracts onto HZ. Its positive-existential theory is therefore exactly H10(Z), which is Σ⁰₁-complete: the square adds no complexity. The norm filtration ‖HZ‖_n turns Arakelov degree into a search bound, and the bounded problem is NP-complete.

## Results

| # | Statement | Status |
|---|---|---|
| A | **F₁-point theorem.** K of characteristic 0, X ⊆ A^n_K closed, z ∈ X(K) with z^{m^k} ∈ X for all k (m ≥ 2). Then for some k and every character σ of the free part Φ of ⟨z_i⟩, the point π(z)^{m^k}·σ(φ(z)) lies in X. So X(K) ≠ ∅ ⟺ X has a μ(K) ∪ {0}-point, and w·T_z ⊆ X with dim T_z = rank⟨z_i⟩. The projective case is the same. | PROVED |
| A1 | For [m]-stable closed X ⊆ A^n_Z: X(Z) ≠ ∅ ⟺ X(Q) ≠ ∅ ⟺ X({0, ±1}) ≠ ∅. Over a number field F: X(O_F) ≠ ∅ ⟺ X(F) ≠ ∅ ⟺ X(μ(F) ∪ {0}) ≠ ∅ | PROVED |
| A2 | X(Q) is infinite ⟺ X contains a monomial curve w·t^a with w ∈ {0, ±1}^n and a ≠ 0. X(Z) is infinite ⟺ the same with a ∈ N^n ∖ 0 | PROVED |
| A3 | Under the decidable promise of [m]-stability, deciding X(Z) ≠ ∅ is NP-complete, and deciding whether X(Z) (or X(Q)) is infinite is NP-complete | PROVED |
| A4 | Sharpness. A^1 ∖ {0, ±1} shows closedness is needed. A threefold over F_2(t) shows characteristic 0 is needed. One power map suffices for points, while zeta factors need N powers (2612.00977) | PROVED |
| B | Every nonzero Λ-ring finite over Z has a Λ-point A → Z | PROVED (from Borger–de Smit) |
| B1 | A finite flat Z-algebra with no ring map to Z has no Λ-structure. So no order in F ≠ Q, no Z[ζ_n] with n ≥ 3, and no Z[x]/(f) with f lacking an integer root is a Λ-ring | PROVED |
| B2 | Every nonempty finite Λ-scheme over Z has a Λ-section, hence F_p-points at every prime, bad primes included. The Λ-point problem is trivial on this class but Σ⁰₁-complete for free Λ-generators | PROVED |
| C | Every Γ-ring R with Γ-ring maps HZ → R → HZ composing to the identity has positive-existential theory with HZ-constants equal to H10(Z). For HZ ∧_S HZ and all smash powers this is Σ⁰₁-complete | PROVED |
| C2 | Solvability with unknowns in the Connes–Consani ball ‖HZ‖_n (n in binary) is NP-complete. Arakelov degree is the logarithm of the search bound | PROVED |

## Open questions

1. **Quotients.** For closed X ⊆ A^n_Z/G with G a permutation group (for example the finite-element λ-rings of 2612.00977, Cor. "Finite generators in a λ-ring"), is X(Z) ≠ ∅ decided by G-orbits of tuples of roots of unity that are stable under Galois?
2. **Proper Λ-schemes.** Does every nonempty proper flat Λ-scheme over Z have a Λ-point, or at least an F_p-point at every p? A Severi–Brauer variety without points over Q is the natural test case.
3. **Positive characteristic.** In characteristic p, Derksen's p-automatic form of Skolem–Mahler–Lech replaces arithmetic progressions. What is the correct F₁-point criterion over F_q(t)?
4. **The square without constants.** Is the image of the left unit η_L(HZ) positive-existentially definable in HZ ∧_S HZ without parameters? Equivalently, does the square know its own factors?
5. **Effective m-uniformity.** Aliev–Smyth bound the number of power iterations that cut a variety down to its stable part. Does that bound give a polynomial-size certificate for A3 without the stability promise?

## Credits

- Hexagon 2612.00977, *Integral cohomology of proper Frobenius towers and bad-fibre zeta factors of Λ-schemes* (F. Alderliefste, sponsor).
- Hexagon 2612.01063, *The smash square of HZ over the sphere Γ-set and its Segal spectra* (J. Crim, sponsor).
- J. Borger and B. de Smit, *Galois theory and integral models of Λ-rings* (2008); J. Borger, Λ-rings and the field with one element.
- C. Wilkerson; A. Connes and C. Consani; M. Kapranov and A. Smirnov.
- Skolem, Mahler, Lech; H. Derksen; I. Aliev and C. Smyth, *Power maps and subvarieties of the complex algebraic n-torus*.
- K. Manders and L. Adleman; Davis, Putnam, Robinson, Matiyasevich.
- Earlier packages in this repository: FieldWithOneElementAndTheManinHierarchy, BooleanLaurentSemiringIsUndecidable, LambdaRingPointsComplexityLadder, AdamsFrobeniusDescentAndTheArchimedeanGap, CountingManinSystemsAtQEqualsOne.

See [Proof.md](Proof.md).
