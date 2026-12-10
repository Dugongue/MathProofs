# Recognising Hodge classes: membership, certificates and dimension. Proofs

Status: informal, not independently audited.

## 0. Setting

X is a smooth projective variety of dimension d over ℚ̄, given by equations. Fix a semialgebraic triangulation of X(ℂ) (computable), hence a computable ℤ-basis of H_*(X(ℂ), ℤ) modulo torsion and of H^*(X(ℂ), ℚ). A class λ ∈ H^{2p}(X(ℂ), ℚ) is given by rational coordinates.

HDG = {(X, p, λ) : λ is a Hodge class, i.e. λ ∈ F^p H^{2p}(X, ℂ)}. (For a rational class, λ ∈ F^p already implies type (p, p), because λ is real.)

**Effective input (standard, cited).** Algebraic de Rham cohomology H^k_dR(X/ℚ̄) with its Hodge filtration has a computable ℚ̄-basis adapted to F^•, for example via Čech–de Rham hypercohomology of an explicit affine cover. The comparison pairing ⟨γ, ω⟩ between a singular cycle γ and an algebraic de Rham class ω is a computable complex number, uniformly in (γ, ω). Cycle classes of explicit subvarieties are computable in H^*(X(ℂ), ℚ) (triangulate compatibly with the subvariety).

## 1. Membership is Π⁰₁

**Theorem 1.** HDG is Π⁰₁, uniformly in (X, p, λ).

*Proof.* By Poincaré duality, F^p H^{2p} is the annihilator of F^{d−p+1} H^{2d−2p} under the cup-product pairing into H^{2d} ≅ ℂ. Choose a ℚ̄-basis ω_1, …, ω_m of F^{d−p+1}H^{2d−2p}_dR. Then λ ∈ HDG ⇔ ⟨PD(λ), ω_j⟩ = 0 for j = 1, …, m, where PD(λ) is the Poincaré dual cycle. Each pairing is a computable complex number. "z = 0" for a computable z is Π⁰₁: z ≠ 0 is confirmed by a finite approximation. A finite conjunction of Π⁰₁ statements is Π⁰₁. ∎

## 2. Certificates: the Hodge conjecture route

**Theorem 2.** ALG = {(X, p, λ) : λ is the class of an algebraic cycle with ℚ-coefficients} is Σ⁰₁. Hence on any computable family of triples (X, p) for which HC_p(X) holds, HDG is decidable, uniformly.

*Proof.* Enumerate finite ℚ-linear combinations of subvarieties of X of codimension p, defined over ℚ̄, and compute their classes exactly. A class of an integral cycle is integral, so a numerical approximation of its pairings with an integral homology basis to precision < 1/2 determines it exactly; alternatively the triangulation computes it combinatorially. Stop when the class equals λ. This gives ALG ∈ Σ⁰₁. Under HC_p(X), HDG ∩ {(X, p, ·)} = ALG ∩ {(X, p, ·)}, which is both Σ⁰₁ and Π⁰₁ (Theorem 1), hence decidable by running both searches in parallel. ∎

**Corollary 2.1 (unconditional cases).**
(a) p = 1, every X: Lefschetz (1,1).
(b) p = d − 1, every X: hard Lefschetz L^{d−2}: H² → H^{2d−2} is an isomorphism of ℚ-Hodge structures sending algebraic classes to algebraic classes, so Hodge classes in degree 2d − 2 are images of divisor classes.
(c) p = 0, d: trivial.
(d) Every X for which HC is known in degree p. Examples quoted from the companion package HodgeObstacleMapAndSynthesis, which cites Markman (arXiv 2509.23403): all abelian varieties of dimension ≤ 5. We did not open that paper and record this only as quoted.

## 3. Certificates: the period-conjecture route

**Hypothesis KZ (Kontsevich–Zagier, formal-relation form; named, not opened).** If two absolutely convergent integrals of rational algebraic differential forms over semialgebraic domains defined over ℚ̄ have the same value, then one can be transformed into the other by finitely many applications of additivity (in integrand and domain), algebraic change of variables, and Stokes' formula.

**Theorem 3.** Under KZ, HDG is decidable for every X and every p.

*Proof.* Under KZ, the set of true equalities between such integral expressions is c.e.: enumerate formal derivations. Each pairing ⟨PD(λ), ω_j⟩ of Theorem 1 can be written effectively as such an integral. Use the triangulation to write PD(λ) as a rational combination of semialgebraic simplices. Represent ω_j on each simplex by an algebraic form, using a refinement subordinate to the affine cover; the Čech correction terms are again integrals of algebraic forms over semialgebraic faces. The identification of the cohomological pairing with such integrals is the standard equivalence of the two definitions of periods. We cite it by name (Huber and Müller-Stach, *Periods and Nori Motives*; not opened). Hence "⟨PD(λ), ω_j⟩ = 0" is Σ⁰₁ under KZ, and λ ∈ HDG is Σ⁰₁. With Theorem 1 it is decidable. ∎

Remark. Theorems 2 and 3 give the same decidability from two hypotheses of different kinds: an algebraic-cycle statement and a transcendence statement. Neither is known to imply the other in this form. Under the Grothendieck period conjecture, Hodge classes are motivated and the two routes meet, but we do not use that.

## 4. The dimension problem is different

**Theorem 4.** Let h_p(X) = dim_ℚ (HDG ∩ H^{2p}(X, ℚ)).
(a) Under HC_p(X), h_p(X) is limit computable from below (lower bounds are Σ⁰₁: exhibit independent algebraic classes).
(b) For p = 1, h_1 = ρ. Computing ρ for all X over ℚ̄ is Turing equivalent to the torsor problem TOR2 over ℂ(t) (companion package PicardNumbersFromTorsorPointsOverCt, Corollaries 3, 4).
(c) Membership decidability does not decide dimension: for p = 1, membership is decidable unconditionally (Corollary 2.1(a)), while computability of ρ is open in general. It is known under the Tate conjecture (Poonen–Testa–van Luijk, arXiv 1210.3720, abstract).

*Proof.* (a) is Theorem 2 applied to a basis search. (b) is the cited package. (c) collects (a), (b) and Corollary 2.1. ∎

## 5. The common shape with real exponentiation

The companion package RealExponentialDecidabilityIsZeroRecognition shows that Th(ℝ, exp) ≡_T KCP₀. KCP₀ is a Π⁰₁ set of vanishing statements for computable numbers attached to certified non-singular points of exponential-polynomial systems. Th(ℝ, exp) is decidable iff the true vanishings are c.e., and Weak Schanuel supplies the certificates (Macintyre–Wilkie).

Theorems 1–3 show that HDG has exactly the same shape. It is a Π⁰₁ set of vanishing statements for computable numbers (here periods), and it is decidable iff true vanishings are c.e. HC_p and KZ each supply the certificates.

**Proposition 5 (schema; proved, elementary).** Let Z ⊆ ℕ be a set of codes of computable complex numbers, and V = {e ∈ Z : value(e) = 0}. Then V is Π⁰₁ relative to Z. V is decidable (for decidable Z) iff there is a c.e. set of certificates complete for V. Any hypothesis that makes the true vanishings c.e. makes V decidable. ∎

We record honestly that Proposition 5 is a schema and has no content of its own. The content lies in identifying, for each problem, the hypothesis that supplies the certificates and the unconditional fragment:

- For HDG: p ∈ {0, 1, d − 1, d}, and the X where HC is known.
- For Th(ℝ, exp): the one-exponential fragment (companion OneExponentialVariableFragmentDecidable).

The two problems are not known to be reducible to each other. The periods of X are not exponential periods of the KCP kind, and no reduction in either direction is claimed.
