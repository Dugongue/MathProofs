# The vector field problem is undecidable above half the dimension

**Status: informal, not independently audited.** Written proof. The hard half rests on this project's sharp immersion cutoff (package SmoothImmersionCutoff, unaudited). The steps used from it are rechecked in Proof.md §4.

## Inputs

- **New arXiv inputs (motivation, not ingredients).** A. Ananyevskiy and J. Fasel, *The vector fields problem on smooth affine quadrics*, arXiv:2611.35285. They decide triviality and sectioning of tangent bundles on one explicit algebraic family. U. Buchholtz, J. D. Christensen and D. J. Myers, *Vector fields on spheres and Euler classes*, arXiv:2611.36682, give a synthetic hairy-ball theorem. Both treat the vector field problem one family at a time. Neither asks whether the problem is decidable in general. No theorem of either paper is used below.
- **Our side.** The even-codimension immersion cutoff (package SmoothImmersionCutoff). For even c ≥ 2 and m ≥ 2c+2 there are a fixed simply connected closed m-manifold B and a computable family V_t ≃ B such that the stable normal bundle of V_t has a rank-c representative iff machine t halts. For m ≤ 2c+1 an algorithm decides the rank-c representability of any prescribed stable class (its §5). Manin–Weinberger (arXiv:1812.09413, Theorem 3.1(i)) give decidability in odd codimension.

## Theorem

For a closed smooth manifold M, span(M) is the largest k such that M has k pointwise linearly independent vector fields.

**Theorem (sharp threshold for span).** Fix an even m ≥ 6. Consider closed simply connected smooth m-manifolds, given in the Manin–Weinberger input model.
1. For even k with m/2 + 1 ≤ k ≤ m − 2, the problem "span(M) ≥ k?" is computably enumerable complete. Hardness holds already on one homotopy type: there are a fixed B_{m,k} and a computable family V_t ≃ B_{m,k} with span(V_t) ≥ k iff machine t halts on input t.
2. For even k ≤ m/2, for odd k, and for k ∈ {m − 1, m}, the problem is decidable.

The smallest case is m = 6, k = 4: whether a closed simply connected 6-manifold has four independent vector fields is undecidable, even within one homotopy type.

**Key lemma (unstable step).** Let M be closed, connected and oriented of even dimension m, and 1 ≤ k ≤ m. Then span(M) ≥ k if and only if χ(M) = 0 and the stable tangent bundle of M has an oriented representative of rank m − k. This also holds for k = m, where it reads: M is parallelizable iff χ(M) = 0 and M is stably parallelizable.

## Results table

| Statement | Status |
|---|---|
| Key lemma (span ⟺ χ = 0 and stable geometric dimension ≤ m − k), m even | proved (obstruction theory; Proof §1) |
| Part 1, even k ∈ [m/2+1, m−2]: c.e.-complete on one homotopy type | proved modulo SmoothImmersionCutoff §§1–4 (unaudited, rechecked here), with the sign and Euler-characteristic modifications of Proof §3 |
| Part 2, even k ≤ m/2 | proved modulo SmoothImmersionCutoff §5 (decision of rank-c representability when b_{2c} ≤ 1) |
| Part 2, odd k | proved modulo the lifting algorithm in the proof of Manin–Weinberger Theorem 3.1(i) (odd codimension), applied to the stable tangent class |
| Part 2, k ∈ {m−1, m} | proved (k = m−1 ⇔ parallelizable for simply connected M; stable triviality is decidable) |
| odd m | open (the Kervaire semicharacteristic enters the unstable step) |

## Why it matters

The vector field problem (Hopf, Steenrod, Adams for spheres; Thomas, Atiyah and Koschorke for general manifolds) asks for span(M). For spheres Adams computed it exactly. For general manifolds only bounds and characteristic-class criteria are known. The theorem shows there can be no general algorithm: above half the dimension, span is a c.e.-complete invariant, and it already varies undecidably inside a single homotopy type. Up to half the dimension, and for odd k, it is algorithmic. The threshold is exact in the even–even case. The half-dimension line comes from the identity p_{c/2} = e² for oriented rank-c bundles, which turns the lifting problem into integral quadratic equations once 2c < m.

## Prior art

- Manin–Weinberger (arXiv:1812.09413): immersion and embedding thresholds. A search of their source for "vector field", "span" and "geometric dimension" finds nothing on span.
- Thomas, Atiyah (Kervaire semicharacteristic) and Koschorke (*Vector fields and other vector bundle morphisms*, LNM 847): obstruction-theoretic criteria. These are criteria for single manifolds, not decision procedures. The even-dimensional case of the key lemma is classical in spirit, and a proof is given here for completeness.
- arXiv search on the abstract terms "vector fields" together with "undecidable" or "algorithm", and "geometric dimension" with "algorithm": no hit on this question.
- Repository: SmoothImmersionCutoff, ImmersionCutoffExtensions, ImmersionCutoffFallout cover immersions and embeddings. None treats span.

## Open questions

1. Odd m. The unstable step involves the Kervaire semicharacteristic for k ≥ 2, so a mod-2 condition must be added or controlled.
2. Non-simply-connected M. For even m the any-π₁ immersion extension (ImmersionCutoffExtensions) has the same threshold m ≥ 2c+2. The open points are the decidable side for arbitrary π₁, and the key lemma for non-orientable M, which needs twisted coefficients. Neither is written here.
3. Complexity on the decidable side, e.g. NP-hardness at k = m/2.
4. Algebraic analogue. For smooth affine varieties, is "the tangent bundle has a free summand of rank k" decidable? Ananyevskiy–Fasel settle the quadrics.

## Credits

Immersion cutoff and the fixed arithmetic complex: package SmoothImmersionCutoff, built on Manin–Weinberger (arXiv:1812.09413). Vector field problem context: Ananyevskiy–Fasel (arXiv:2611.35285), Buchholtz–Christensen–Myers (arXiv:2611.36682), Koschorke (LNM 847).
