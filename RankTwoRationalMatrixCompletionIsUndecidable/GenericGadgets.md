# Addendum (2026-12-10): no case split, a many-one reduction and one fixed pattern

The reduction in §3 of `Proof.md` used a finite case split, which made it disjunctive. Here the split is removed with *generic auxiliary points*. As a result Theorem A(ii) becomes a polynomial-time many-one reduction, and over ℚ a single fixed pattern is universal. This answers open questions 1 and 2 of the first version.

Status: informal, not independently audited. The argument uses only the gadgets A, D, M and Lemma 2.1 of `Proof.md`.

## 1. Robust operations

Write R_c(a) for the reflection 2c − a. It is the gadget D(a, a′; c; −1), whose only side condition is a ≠ c. Every operation below adds fresh *parameter points* s, t, q, …, constrained only by A(·). Its side conditions each exclude finitely many values of one parameter, and the excluded values are computed from points that come before it.

**Addition z = x + y** (parameter s):
- s₂ = R_s(0), which requires s ≠ 0;
- c = midpoint(y, s₂), via D(y, s₂; c; −1), which requires y ≠ 2s;
- a₁ = R_s(x), which requires x ≠ s;
- z = R_c(a₁) = 2c − a₁ = (y + 2s) − (2s − x) = x + y, which requires a₁ ≠ c, i.e. s ≠ x + y/2.

The output z may take any value, including 0 and values equal to other points.

**Subtraction z = u − w** (parameters p, q, plus those of the additions used):
- X = u + R_p(w) = u − w + 2p, which requires w ≠ p;
- d = p + q;
- z = R_q(R_d(X)) = X + 2(q − d) = u − w, which requires X ≠ d, i.e. q ≠ u − w + p, and R_d(X) ≠ q, i.e. q ≠ u − w.

**Multiplication z = x·y** (parameters s, t, s′, plus those of the additions and subtractions). Recall M(a, b; v) means v = b(1 − a), with side conditions a ≠ 0 and b ≠ 0 only, so v = 0 is allowed.
- b = y + t, which is nonzero unless t = −y;
- a = 1 − x − s, computed as a = R_c(x) with c = midpoint(1, R_0(s)) = (1 − s)/2. This requires s ≠ 0, s ≠ −1 and x ≠ (1 − s)/2. Then a ≠ 0 unless s = 1 − x;
- v₁ = M(a, b) = (x + s)(y + t) = xy + xt + sy + st;
- v₂ = M(1 − x − s′, t) = t(x + s′) and v₃ = M(1 − s′, t) = ts′, so v₂ − v₃ = xt. This requires s′ ∉ {1 − x, 1} and t ≠ 0;
- similarly sy = M(1 − y − t′, s) − M(1 − t′, s), and st = M(1 − s, t), which requires s ≠ 1 and t ≠ 0;
- z = ((v₁ − xt) − sy) − st by the robust subtraction.

**Constants.** P_k = D(O, P_k; Z; k) for k ≠ 0, and P_0 = Z.

### Lemma G (sequential genericity)
Let Φ be the conjunction obtained by replacing every equation of a normal-form system F by the robust operations above, with fresh parameters for each occurrence, and tying outputs to the variable points.
- **Soundness.** In any realisation of Φ, the values of the variable points solve F.
- **Completeness.** If K is infinite and F has a solution in K, then Φ has a realisation over K with these values.

*Proof.* Soundness: every gadget implies its displayed identity, whatever the parameter values are. Completeness: order the parameters as they are introduced. Given a solution, choose the parameters one at a time. Each side condition excludes finitely many values of the current parameter, computed from the solution and the earlier parameters. K is infinite, so an admissible value exists. Then all side conditions, that is all nonzero entries of Lemma 1.2(b), hold, and Lemma 2.1 gives a realisation. ∎

## 2. Consequences

**Theorem A′.** For every infinite field K of characteristic ≠ 2, POLY(K) many-one reduces to COMPL_2(K) in polynomial time. The partial matrix has size linear in the size of the normal form, and its entries are 0, ±1, ±2, ±1/2 and the constants of the system. Hence COMPL_2(K) and POLY(K) are polynomial-time many-one equivalent.

**Corollary A′.1 (reals).** Rank-≤ 2 completion over ℝ of partial integer matrices is ∃ℝ-complete under polynomial-time many-one reductions. ∃ℝ is the class of the existential theory of the reals; POLY(ℝ) with integer coefficients is complete for it (Schaefer). By contrast, Shitov's ∃ℝ-completeness statement is for rank 3. Over ℂ, rank-2 completion is polynomial-time equivalent to Hilbert's Nullstellensatz problem (HN).

**Corollary A′.2 (one fixed pattern over ℚ).** There is one partial matrix pattern P(α, β) over ℤ ∪ {∗}, with all entries fixed except two entries α, β, such that for all e, n ≥ 0:

  P(e + 1, n + 1) has a rational completion of rank ≤ 2  ⟺  n ∈ W_e.

*Proof.* Take the fixed system of FixedObjectUniversalityForDecisionProblems (sha 4d86d3f), Lemma 1.1. Its parameters e, n enter as constants. Make all its unknowns integral with the fixed Diophantine definition of ℤ in ℚ (Bhargava–Burungale, arXiv 2611.16130). Enter the parameters as P_{e+1} = D(O, ·; Z; e + 1) and P_{n+1} = D(O, ·; Z; n + 1). These are the two varying entries; they are nonzero because they are ≥ 1. Then take e = P_{e+1} − 1 and n = P_{n+1} − 1 by robust subtraction. The rest of the pattern does not depend on (e, n). Apply Lemma G. ∎

So rational rank-2 completion has, as in integer rank 3 (4d86d3f, Thm 4.3), a single fixed pattern whose answer sets are exactly the c.e. sets. The same pattern over ℤ gives a decidable problem (8f376ca). Fixed-object universality therefore depends on the scalar ring as well as on the rank.

**Corollary A′.3.** The index-set complexities of FixedObjectUniversalityForDecisionProblems, Cor. 2.2, transfer to P. "For this e, the set of n for which P(e + 1, n + 1) is rationally completable to rank 2 is finite" is Σ⁰₂-complete, "cofinite" is Σ⁰₃-complete, and "Turing-complete" is Σ⁰₄-complete.

## 3. Still open

- Characteristic 2. Reflections degenerate there; one would need another way to obtain addition from multi-ratios.
- Rank-2 completion over ℤ[1/p] and over O_K ≠ ℤ.
- The complexity of integer rank-2 completion (in EXPSPACE for binary entries, PSPACE for unary entries; 8f376ca, Verification.md).
