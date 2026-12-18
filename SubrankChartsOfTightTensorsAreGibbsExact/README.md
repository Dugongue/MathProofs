# Subrank charts of tight tensors are Gibbs-exact: an audit of the thermodynamic law, a transfer principle from products to sums, the zero-temperature subrank law, and a method obstruction for the rectangular exponent

Status: Informal, for review.

## Summary

This note audits the package ExponentChartsAreSupportFunctionsOfTheAsymptoticSpectrum (the "thermodynamic law"), line by line, and then settles its open question Q1 for a large natural class. Every main result of the audited package survives. There is one overstatement: "freezing never persists at zero temperature" holds only for fixed multiplicities. There are two small gaps, both repaired here, and several citations can be sharpened. Two items are instances of known theorems; the package already says so. The new results are as follows.

1. **A transfer principle.** Suppose a convex family of monotone homomorphisms with log-convex dependence on the parameter computes the asymptotic subrank of every *product* t^p. Then it computes the asymptotic subrank of every *element* of the semiring ℕ[t]: every direct sum of products. The upward-closed spectral shadow is then convex, so the Gibbs–Legendre formula is exact.
2. **Tight 3-tensors, every field (Q1 answered positively).** For every finite tuple of tight 3-tensors over any field, the upward closure of the spectral shadow is convex. The asymptotic subrank of every direct sum of products is given by one explicit max–min entropy formula. This one theorem contains the matrix-multiplication and three-party wire computations of the audited package, and Strassen's formula for a single tight tensor. A by-product: over every field, including finite fields, there are universal spectral points of all 3-tensors that agree with prescribed support functionals on any tight tuple, at every exposed lower point.
3. **Complex tensors.** The same holds whenever asymptotic subrank equals asymptotic slice rank on all products. Consequently any counterexample to Q1 over ℂ would exhibit a complex tensor whose asymptotic subrank is strictly below its asymptotic slice rank.
4. **Zero-temperature subrank law.** The large-scale limit of asymptotic subranks of sums always exists. It is the tropical expression min over the shadow (not its hull) of max_j(⟨p_j,x⟩ + μ_j). It sees exactly as much as finite temperature does, namely the upward closure of the shadow, so the Gibbs gap of non-convex shadows survives at zero temperature. For the shared-vertex wire family with exponentially scaled multiplicities, freezing persists and becomes first order.
5. **Method obstruction for the rectangular exponent (Q3).** Two spectral bodies, one a polytope with a first-order transition of ω(1,1,·) at α and one curved with a continuous transition, satisfy every constraint used in the audited package: Strassen duality, permutation symmetry, the containment constraints, and the values of ω and α. Each is realised by a Strassen preordered semiring. So no argument built from those inputs alone can decide either part of Q3.

## Accuracy audit of ExponentChartsAreSupportFunctionsOfTheAsymptoticSpectrum

Every PROVED and PROVED MODULO item was re-derived. The recalled inputs were checked against Christandl–Vrana–Zuiddam, arXiv 1709.07851: Prop. 1.6 (the rank/subrank formulas), Remark 1.3 (field extensions), Thm. 2.19 (support functionals on oblique tensors), Remark 4.2 and Cor. 4.5 (tight tensors) and Cor. 5.7 (asymptotic slice rank). Shitov's abstract (arXiv 1611.01559) and Thm. 1.2 of arXiv 2411.15789 were also checked.

| Item of the audited package | Verdict | Correction / remark |
|---|---|---|
| Thm 1 (chart = support function) | CORRECT; ALREADY KNOWN | Strassen 1988 Thm 3.8 (CVZ Prop. 1.6) plus multiplicativity, as the package itself says. |
| Thm 2 (a) rank charts see conv(Φ)↓ | CORRECT | — |
| Thm 2 (b) subranks see exactly Φ↑ | CORRECT | The separating family P_N and the error bound were checked. |
| Thm 2 (c) the preorder sees Φ | CORRECT | — |
| Thm 3 (i) Gibbs–Legendre for R̃ | CORRECT | — |
| Thm 3 (ii) lower bound for Q̃ (Sion) | CORRECT | — |
| Thm 3 (iii) exact for all sums ⇔ Φ↑ convex | CORRECT | — |
| Cor 3.1 spectral points on matrix multiplication are monomials l^{α₁}m^{α₂}n^{α₃} | CORRECT | The monomial form is standard in Strassen's theory. The exact formula for R̃ of a sum of matrix multiplications in terms of ω(·,·,·) is a direct corollary of duality. Schönhage's inequality is recovered correctly. |
| Prop 3.2 zero-temperature limit | CORRECT WITH GAP | (1) In the subrank upper bound, "+ log m" should read "+ log Σ_j c_j". (2) The hypothesis "Φ↑ convex" is not needed for the limit to exist. The limit is always min_{x∈Φ} max_j⟨p_j,x⟩, and it equals the stated max_q σ(Λ(q)) for all data iff Φ↑ is convex (Theorem D below). |
| Thm 4 realizability | CORRECT | — |
| Thm 5 (a)–(e) faces, latent heat, Gibbs rule, polyhedral Landau law, curved critical endpoint, no jumps | CORRECT | Every step of the construction in (d) was checked: the Hessian bound s'² ≤ 4, the convex kink 2s(a), the support-function realisation and the change of coordinates. |
| Thm 6 shared-vertex wires | CORRECT WITH GAP | The sentence "the shadow contains the whole simplex face" needs one extra step, which is supplied here. Theorem 2(b) gives Φ↑ = Δ_{k−1}↑. Minimal points of Φ↑ lie in Φ: if s = φ + r with φ ∈ Φ ⊆ Δ_{k−1}↑, then Σ s = 1 forces r = 0. So Δ_{k−1} ⊆ Φ. |
| Cor 6.1 water-filling; 2√2 and 4 examples | CORRECT | — |
| Prop 6.2 freezing is C¹, not C², and vanishes at zero temperature | CORRECT for fixed multiplicities | See the next row. |
| "What is false" #6 (freezing never persists at zero temperature) | OVERSTATED | It is true for fixed multiplicities. With multiplicities 2^{Nμ_i} the frozen phase persists at zero temperature and the transition becomes first order (Proposition D.2). |
| Thm 7 Q̃ of sums of matrix multiplications, every field | CORRECT; ALREADY KNOWN as an instance | ⊕_j c_j⟨l_j,m_j,n_j⟩ is tight, so this is Strassen 1991 Prop. 5.4 (CVZ Cor. 4.5) applied to one tight tensor. The package calls it an immediate corollary. The group-algebra values over ℂ are correct. |
| Cor 8 capacities on the 63-vertex pair, Θ(G + H^{⊠2}) = 58 | CORRECT, modulo the cited independence-number formula | The algebra was checked. Sharper dependence: the two frozen phases, including the value 58, need only the elementary lower bounds f(G), f(H) ≥ 7 and f(G)f(H) ≥ 63 together with the values of ϑ, (9,7), and of the F₂-Haemers bound, (7,9). Only the mixed phase needs the min-over-arc formula. That formula is itself the Gibbs formula with exact independence numbers α(G^{⊠i}⊠H^{⊠j}). |
| Thm 9 decidability charts are not functions of spectral data | CORRECT | Citation sharpened. CVZ Remark 1.3 states Strassen 1988 Thm 3.10 for an *arbitrary* field extension, so the repository package on field invariance is not needed. Shitov 1611.01559 covers every integral domain, so ℚ is included. 2411.15789 Thm 1.2 holds over every field. |
| Prop 9.1 answer charts | CORRECT, one wording slip | "as in … the lower hull of §6.2" applies to the subrank question "Q̃(t^p) ≥ 2^λ?". The rank chart of matrix multiplication is not known to be polyhedral. |
| §8 rectangular sandwich from ω; kink criterion at α | CORRECT (classical sandwich) | With ω = 9/4 as input: α ≤ 2/3 and ω(1,1,c) ∈ [max(2, 3/2 + 3c/4), 2 + c/4]. The kink criterion is exact. |
| "What is false" #3 (abstract 3 vs 2√2) | CORRECT | — |

**Errata to carry.** Prop 3.2: replace log m by log Σ_j c_j, and drop the convexity hypothesis as in Theorem D. "What is false" #6: restrict it to fixed multiplicities. Thm 6: add the minimal-point step. Prop 9.1: "lower hull" refers to subrank questions. Thm 9: the field-invariance input is Strassen 1988 Thm 3.10 for arbitrary extensions.

**On a published summary of these results.** Three of its claims touch this law.
- "Phase transitions in complexity correspond directly to geometric faces of the spectral body, with categorical Euler forms dictating where the boundaries sit": **OVERSTATED.** The face theorem concerns kinks of *amortized* exponent charts (asymptotic rank and subrank). The audited package proves that complexity and decidability charts are *not* functions of the spectral data (Thm 9). No theorem links Euler forms to faces of the spectral body; the Euler-form walls belong to a different package and a different object (systems of tensors).
- "A precise bridge between tensor exponents and statistical mechanics, extending Strassen 1988": **OVERSTATED.** The Gibbs–Legendre formula is a precise identity. It is an elementary consequence of Strassen duality, the Gibbs variational principle and Sion's theorem. The thermodynamic vocabulary is an analogy; no physical model is involved.
- "Two problems with identical asymptotic spectral data sit at opposite extremes of computability": **ACCURATE**. Rank over ℚ is undecidable, rank over ℂ is decidable, and the asymptotic spectra agree (Strassen 1988 Thm 3.10). "Arithmetic completely overrides geometry" is rhetoric, not a theorem.

## New results

| # | Statement | Status |
|---|---|---|
| A | Transfer principle: a log-convex family that computes Q̃ on products computes it on all sums; Φ↑ convex; Gibbs exact | PROVED MODULO Strassen duality |
| B | Q1 holds for every tuple of tight 3-tensors over every field; explicit max–min entropy formula for Q̃ of every sum of products | PROVED MODULO Strassen 1991 (CVZ Thm 2.19, Cor 4.5) |
| B.2 | Over every field: universal spectral points of all 3-tensors agreeing with any support functional at exposed lower points of a tight tuple | PROVED MODULO the same |
| C | Over ℂ: Q̃ = asymptotic slice rank on all products ⇒ on all of ℕ[t], and Φ↑ convex. A counterexample to Q1 separates Q̃ from asymptotic slice rank | PROVED MODULO CVZ (quantum functionals; Cor 5.7) |
| D | Zero-temperature subrank law without convexity; its visibility is exactly Φ↑; the Gibbs gap persists at zero temperature | PROVED MODULO Strassen duality |
| D.2 | Wire family with scaled multiplicities: closed form, freezing persists and is first order | PROVED MODULO the audited Thm 6 |
| E | Q3 cannot be decided from duality, symmetry, containment constraints, ω and α | PROVED (OBSTRUCTION) |

## Proofs

Notation follows the audited package. S is a Strassen preordered semiring, t = (t₁,…,t_k) with 1 ≤ t_i, Φ ⊂ ℝ^k_{≥0} is the shadow of the asymptotic spectrum, X↑ = X + ℝ^k_{≥0}, logarithms are base 2, H is Shannon entropy, a = ⊕_j c_j t^{p_j} (j = 1,…,m), and Λ(q) = Σ_j q_j p_j. The two facts used throughout are Q̃(a) = min_{f∈Δ(S)} f(a) and R̃(a) = max_f f(a), from Strassen 1988 Thm 3.8 (CVZ Prop. 1.6).

### Theorem A (transfer principle)

Let S' ⊆ S be a subsemiring containing ℕ[t], with the induced preorder. Let Θ ⊂ ℝ^d be compact and convex. Let {f_θ}_{θ∈Θ} be monotone semiring homomorphisms S' → ℝ_{≥0} such that each ψ_i(θ) := log f_θ(t_i) is convex and continuous on Θ. Put σ_Θ(p) := min_θ ⟨p, ψ(θ)⟩.

(i) For every a = ⊕_j c_j t^{p_j}, Q̃(a) ≤ min_θ f_θ(a), and
  log min_θ f_θ(a) = max_{q∈Δ_{m−1}} [σ_Θ(Λ(q)) + ⟨q, log c⟩ + H(q)].
(ii) ψ(Θ)↑ is convex.
(iii) If Q̃(t^p) = min_θ f_θ(t^p) for every p ∈ ℕ^k, then Q̃(a) = min_θ f_θ(a) for every a ∈ ℕ[t]. Moreover Φ↑ = ψ(Θ)↑ is convex, and the Gibbs–Legendre formula is exact for the asymptotic subrank of every element of ℕ[t].

*Proof.* (i) If r ≤ a^n in S, then r ≤ a^n in S', so r ≤ f_θ(a)^n. Hence Q(a^n)^{1/n} ≤ f_θ(a). By the Gibbs variational principle,
  log f_θ(a) = max_q [⟨Λ(q), ψ(θ)⟩ + ⟨q, log c⟩ + H(q)].
The bracket is convex and continuous in θ, because Λ(q) ≥ 0 and each ψ_i is convex. It is concave and continuous in q. Both domains are compact and convex, so Sion's theorem lets us exchange min_θ and max_q, and min_θ⟨Λ(q),ψ(θ)⟩ = σ_Θ(Λ(q)).

(ii) Let y ≥ ψ(θ), y' ≥ ψ(θ') and λ ∈ [0,1]. By coordinatewise convexity, λy + (1−λ)y' ≥ λψ(θ) + (1−λ)ψ(θ') ≥ ψ(λθ + (1−λ)θ'), which lies in ψ(Θ).

(iii) Let σ(p) := log Q̃(t^p) = min_{x∈Φ}⟨p,x⟩, extended to ℝ^k_{≥0} as in the audited Thm 1. The functions σ and σ_Θ are both concave, positively homogeneous and continuous, and they agree on ℕ^k. So they agree on ℚ^k_{≥0}, and hence on ℝ^k_{≥0}. The audited Thm 3(ii) gives log Q̃(a) ≥ max_q[σ(Λ(q)) + ⟨q, log c⟩ + H(q)]. This is the right-hand side of (i), so the two bounds coincide. Both compact sets Φ and ψ(Θ) now give the same minimum of P(2^x) for every P ∈ ℕ[X]. The separation argument of the audited Thm 2(b) then forces Φ↑ = ψ(Θ)↑, which is convex by (ii). ∎

### Theorem B (tight 3-tensors over every field)

Let F be any field and let t₁,…,t_k be tight 3-tensors over F. Let Φ_i ⊂ I_i × J_i × K_i be a tight support of t_i, and for θ in the probability simplex Θ = 𝒫([3]) put
  ψ_i(θ) := H_θ(Φ_i) = max_{P∈𝒫(Φ_i)} Σ_{ℓ=1}^{3} θ_ℓ H(P_ℓ),
where P_ℓ is the ℓ-th marginal. Then for every P = Σ_j c_j X^{p_j} ∈ ℕ[X] ∖ {0}:

(a) Q̃(P(t)) = min_{θ∈𝒫([3])} P(2^{ψ₁(θ)}, …, 2^{ψ_k(θ)}).
(b) The shadow Φ_t of the asymptotic spectrum of *all* 3-tensors over F satisfies Φ_t↑ = ψ(𝒫([3]))↑, and this set is convex. So Q1 holds for t.
(c) (max–min entropy form)
  log Q̃(⊕_j c_j t^{p_j}) = max over q ∈ Δ_{m−1} and P_i ∈ 𝒫(Φ_i) of [ H(q) + ⟨q, log c⟩ + min_{ℓ∈{1,2,3}} Σ_i Λ_i(q) H((P_i)_ℓ) ].

*Proof.* Tight tensors form a semiring under ⊕ and ⊗ (Strassen 1991 §5; CVZ Remark 4.2), so P(t) is tight. A tight support is an antichain for suitable orders of the index sets. If α, β, γ are the injective maps with α(i) + β(j) + γ(k) = 0 on the support, order the index sets by α, β, γ. Two comparable support points then have equal coordinates. So Strassen's support functionals ζ^θ are additive, multiplicative and monotone on the oblique (hence the tight) tensors, with ζ^θ(t_i) = 2^{ψ_i(θ)} (CVZ Thm 2.19). Each ψ_i is a maximum, over a compact set, of functions jointly continuous in (θ, P) and affine in θ. So it is convex and continuous. Strassen's theorem for tight 3-tensors (Strassen 1991 Prop. 5.4; CVZ Cor. 4.5) gives Q̃(s) = min_θ ζ^θ(s) for every tight s. This is the hypothesis of Theorem A(iii), and (a) and (b) follow.

(c) By Theorem A(i), log Q̃ = max_q [min_θ Σ_i Λ_i(q) ψ_i(θ) + ⟨q, log c⟩ + H(q)]. Now
  min_θ Σ_i Λ_i ψ_i(θ) = min_θ max_{(P_i)} Σ_ℓ θ_ℓ Σ_i Λ_i H((P_i)_ℓ).
The inner function is affine in θ. It is concave in (P₁,…,P_k), because marginal entropies are concave and Λ_i ≥ 0. Sion's theorem exchanges the two extrema, and min over θ ∈ 𝒫([3]) of an affine function is the minimum over the three vertices. ∎

**Checks.**
- k = 1, a = t₁: (c) is Strassen's formula Q̃(t) = max_P min_ℓ 2^{H(P_ℓ)} (CVZ Thm 4.4).
- Matrix multiplication: ⟨l,m,n⟩ has the tight support {((i,j),(j,k),(k,i))}. Its maximising P is uniform, with marginal entropies log lm, log mn, log nl. Then (a) is the audited Theorem 7.
- Two size-2 wires sharing a party (3 parties): ψ₁(θ) = θ_A + θ_{B₁} and ψ₂(θ) = θ_A + θ_{B₂}. Then (a) is the 3-party case of the audited Theorem 6, and Q̃(E₁ ⊕ E₂) = 2√2.

**Corollary B.2 (universal spectral points over every field).** In the setting of Theorem B, let w ∈ ℝ^k_{>0} and let θ* minimise ⟨w, ψ(θ)⟩. Then some monotone semiring homomorphism f on *all* 3-tensors over F satisfies f(t_i) = ζ^{θ*}(t_i) for every i.

*Proof.* y = ψ(θ*) minimises ⟨w,·⟩ over ψ(Θ)↑ = Φ_t↑, so y is a minimal point of Φ_t↑. Write y = φ + r with φ ∈ Φ_t and r ≥ 0. Then ⟨w,φ⟩ ≤ ⟨w,y⟩, and minimality of ⟨w,y⟩ forces r = 0. So y ∈ Φ_t. ∎

Over finite fields no universal spectral points other than the gauge points are known explicitly. The corollary is an existence statement, from duality, that fixes their values on any tight tuple.

### Theorem C (complex tensors)

Let t₁,…,t_k be complex k'-tensors. Let F^θ (θ ∈ 𝒫([k'])) be the quantum functionals of Christandl–Vrana–Zuiddam, with log F^θ(s) = E^θ(s) = max_{λ∈Δ(s)} Σ_ℓ θ_ℓ H(λ^{(ℓ)}) over the entanglement polytope Δ(s). Write SR̃(s) := min_θ F^θ(s); this is the asymptotic slice rank (CVZ Cor. 5.7). Then:

(i) Q̃(a) ≤ SR̃(a) = 2^{max_q [σ_Q(Λ(q)) + ⟨q, log c⟩ + H(q)]} for every a ∈ ℕ[t], where σ_Q(p) = min_θ Σ_i p_i E^θ(t_i).
(ii) If Q̃(t^p) = SR̃(t^p) for every p ∈ ℕ^k, then Q̃ = SR̃ on all of ℕ[t], Φ_t↑ is convex, and the Gibbs formula is exact.
(iii) If Φ_t↑ is not convex (that is, if Q1 fails for t), then some a = Σ_i m_i t_i^N ∈ ℕ[t] has Q̃(a) < SR̃(a).

*Proof.* The quantum functionals are universal spectral points (CVZ). Each E^θ(t_i) is a maximum, over a fixed compact polytope, of functions affine in θ, so it is convex and continuous. Theorem A gives (i) and (ii). For (iii), ψ(Θ) ⊆ Φ_t, so ψ(Θ)↑ ⊆ Φ_t↑. The first set is convex and the second is not, so the inclusion is strict. Take z ∈ Φ_t↑ ∖ ψ(Θ)↑. The separating polynomial P_N(X) = Σ_i m_i X_i^N of the audited Thm 2(b), built at z against ψ(Θ), gives min_{ψ(Θ)} P_N(2^x) > P_N(2^z) ≥ min_{Φ_t} P_N(2^x). That is, SR̃(P_N(t)) > Q̃(P_N(t)). ∎

So over ℂ, Q1 for all tuples follows from the statement "asymptotic subrank equals asymptotic slice rank for all complex tensors". Any counterexample to Q1 is a counterexample to that statement. To our knowledge that statement is open; CVZ prove it for tight 3-tensors (their Cor. 5.10).

### Theorem D (zero-temperature subrank law)

Let a_N = ⊕_j c_{j,N} t^{N p_j} with c_{j,N} ∈ ℕ_{>0} and (1/N) log c_{j,N} → μ_j ≥ 0. Then
  (1/N) log Q̃(a_N) → τ_Φ(p, μ) := min_{x∈Φ} max_j (⟨p_j,x⟩ + μ_j),  (1/N) log R̃(a_N) → max_j (ρ(p_j) + μ_j).
No convexity is assumed. Moreover:
(i) The family {τ_Φ} depends only on Φ↑ and determines Φ↑.
(ii) τ_Φ(p,μ) ≥ max_q [σ(Λ(q)) + ⟨q, μ⟩], with equality for all data iff Φ↑ is convex.

*Proof.* For each spectral point f with x = Φ(f), write ε_{j,N} := (1/N) log c_{j,N} − μ_j. Then
  N max_j(⟨p_j,x⟩ + μ_j + ε_{j,N}) ≤ log f(a_N) ≤ the same + log m.
Here ε_{j,N} → 0 uniformly in x. Take the minimum (respectively the maximum) over the compact set Φ and divide by N. For ranks, max_x max_j = max_j h_K(p_j).

(i) The objective max_j(⟨p_j,x⟩ + μ_j) is increasing in x, so τ_Φ depends only on Φ↑. For the converse, suppose Φ↑ ≠ Φ'↑. After swapping the two, there is φ ∈ Φ with φ ∉ Φ'↑, by the reduction in the audited Thm 2(b). Choose M ≥ max_i φ_i and set p_i = e_i, μ_i = M − φ_i ≥ 0. The objective becomes M + F(x) with F(x) = max_i(x_i − φ_i). Then τ_Φ − M ≤ F(φ) = 0. On the other side, F > 0 on Φ'↑, so τ_{Φ'} − M = min_{Φ'} F > 0 by compactness. As in Thm 2(b), but with no error terms.

(ii) Write max_j y_j = max_q ⟨q,y⟩. Minimax over the compact convex set conv Φ gives min_{conv Φ} max_j(⟨p_j,x⟩ + μ_j) = max_q[σ(Λ(q)) + ⟨q,μ⟩]. Because the objective is increasing, min_Φ = min_{Φ↑} ≥ min_{conv(Φ↑)} = min_{conv Φ}. If Φ↑ is convex these are equalities. If it is not, take z ∈ conv(Φ↑) ∖ Φ↑, and use the data of (i) with z in place of φ. Then min_Φ F > 0 = F(z) ≥ min_{conv(Φ↑)} F = min_{conv Φ} F, so the inequality is strict. ∎

**Example.** In the abstract semiring with Φ₀ = {(1,0),(0,1)}, take a_N = t₁^N ⊕ t₂^N. Then (1/N) log Q̃(a_N) → 1, while the convexified (Gibbs) value is max_q min(q₁,q₂) = 1/2. The gap found at finite temperature (3 against 2√2) persists at zero temperature.

**Proposition D.2 (wire family, scaled multiplicities).** Let E_i be the shared-vertex wires of the audited §6.1, a_i ∈ ℕ_{>0}, μ_i ≥ 0, and A = Σ_i 1/a_i. Then
  lim (1/N) log Q̃(⊕_i ⌈2^{Nμ_i}⌉ E_i^{⊗Na_i}) = V(a,μ) := max{ max_i μ_i, (1 + Σ_i μ_i/a_i)/A }.
The two regimes are a frozen phase (one multiplicity dominates) and a mixed phase. They are separated by a first-order transition. Across the boundary, ∂V/∂μ_{i*} jumps from (1/a_{i*})/A to 1, where i* attains max μ_i.

*Proof.* By the audited Thm 6 and the minimal-point step, Φ↑ = Δ_{k−1}↑. So V = min_{s∈Δ} max_i (a_i s_i + μ_i). A value v is feasible iff v ≥ μ_i for all i and Σ_i (v − μ_i)/a_i ≥ 1. Since v ≥ max μ makes every term nonnegative, the least feasible v is the stated maximum. It is the maximum of two affine functions of μ, with the stated slopes in μ_{i*}, which differ when k ≥ 2. ∎

So the audited Prop 6.2 (second-order freezing that disappears at zero temperature) is specific to fixed multiplicities. When multiplicities enter the energy, freezing survives and sharpens into a first-order transition.

### Theorem E (method obstruction for Q3)

Fix ω ∈ (2,3), and α ∈ (0, 6/ω − 2). For instance ω = 9/4 and any α < 2/3. Let T = {x ∈ [0,1]³ : Σx = 2}, 𝟙 = (1,1,1), and let S₃ act by permuting coordinates. There are compact convex S₃-invariant sets K₁ and K₂ with the following properties:
- T ∪ {(ω/3)𝟙} ⊆ K_i ⊆ [0,1]³ ∩ {2 ≤ Σx ≤ ω};
- h_{K_i}(𝟙) = ω;
- h_{K_i}(1,1,c) = 2 exactly for c ∈ [0,α], and h_{K_i}(1,1,c) > 2 for c > α near α;
- K₁ is a polytope, and c ↦ h_{K₁}(1,1,c) has a positive right derivative at α (a first-order transition);
- K₂ is not a polytope, and h_{K₂}(1,1,c) = 2 + (c−α)²/(α²c) for c ≥ α near α (zero right derivative, a continuous transition).

By the audited Thm 4, each K_i is the spectral shadow of a 3-generated Strassen preordered semiring. So no argument whose only inputs are Strassen duality, the S₃ symmetry, the constraints of Cor 3.1 and Thm 7 (α ∈ [0,1]³, Σα ≥ 2) and the values of ω and α can decide whether the upper hull of K_MM is polyhedral. Nor can it decide whether the transition of ω(1,1,·) at α is first order. Any proof must use tensor-specific information beyond these inputs.

*Proof.* For small s ≥ 0 let y(s) = (1−s, 1−s, z(s)) with z(s) = 2s/α − s². For s ∈ [0,s₀] and s₀ small:
- z(s) ∈ [0, (1−α)/2];
- Σ y(s) − 2 = s(2/α − 2) − s² lies in [0, ω−2].

Set K₂ = conv(T ∪ {(ω/3)𝟙} ∪ S₃·{y(s) : 0 ≤ s ≤ s₀}). Evaluate ⟨(1,1,c),·⟩ for c ∈ [0, (1+α)/2]:
- On T the maximum is 2, attained at (1,1,0).
- At (ω/3)𝟙 the value is (ω/3)(2+c), which is < 2 for c < 6/ω − 2, and in particular near α.
- At the permuted points (1−s, z, 1−s) and (z, 1−s, 1−s) the value is at most 1 + c + z(s₀) ≤ 2.
- At y(s) the value is g_c(s) = 2 − 2s + c(2s/α − s²). For c ≤ α, g_c(s) ≤ 2 − αs² ≤ 2. For c > α near α, max_s g_c(s) = 2 + (c/α − 1)²/c, attained at s* = (c/α − 1)/c ≤ s₀.

Hence h_{K₂}(1,1,c) has the stated form. Each y(s*(c)) is the unique maximiser in direction (1,1,c), so it is an exposed point. Since there are infinitely many, K₂ is not a polytope. h_{K₂}(𝟙) = ω because Σ y(s) ≤ ω and Σ = ω at (ω/3)𝟙.

For K₁ replace the curve by the single point y₁ = (1−s₁, 1−s₁, 2s₁/α) with s₁ > 0 small. Then ⟨(1,1,c), y₁⟩ = 2 − 2s₁ + 2cs₁/α ≤ 2 for c ≤ α, with equality at c = α. The face in direction (1,1,α) therefore contains y₁, whose third coordinate is 2s₁/α > 0. By the audited Thm 5(a) the right derivative at α is at least 2s₁/α. The remaining checks are as for K₂. ∎

If α = 6/ω − 2, the symmetric point (ω/3)𝟙 lies on the face at α, and the transition is forced to be first order. With ω = 9/4 this is the boundary case α = 2/3.

## Open questions

- **Q1 (remaining).** Over ℂ, is asymptotic subrank equal to asymptotic slice rank on every product of a finite tuple? By Theorem C this would settle Q1 for the tuple. Over finite fields, for non-tight tuples, is there any natural log-convex family that computes Q̃ on products?
- **Q2.** For tight tuples, ψ is convex and the lower spectral body is ψ(𝒫([3]))↑. Does some natural tight family (for example W-type tensors together with matrix multiplication) have a lower body with a family of edges shrinking to a point, giving a critical endpoint of the subrank chart? Theorem B reduces this to an explicit finite-dimensional entropy optimisation.
- **Q3.** By Theorem E it needs tensor-specific input. Which tensor-specific inequality (for example a border-rank lower bound for rectangular formats) could force a face point with x₃ > 0 at (1,1,α)?
- **Q4.** Uniform decidability of answer charts: unchanged.

## Credits

- V. Strassen: asymptotic spectrum and duality (J. reine angew. Math. 1988, Thm 3.8 and Thm 3.10); support functionals, tight tensors and the subrank formula for tight 3-tensors (1991, §5, Prop. 5.4).
- M. Christandl, P. Vrana, J. Zuiddam: quantum functionals, the exposition of Strassen's theory, and asymptotic slice rank (arXiv 1709.07851: Prop. 1.6, Remark 1.3, Thm 2.19, Remark 4.2, Thm 4.4, Cor. 4.5, Cor. 5.7, Cor. 5.10).
- M. Christandl, K. Hoeberechts, H. Nieuwboer, P. Vrana, J. Zuiddam: Zariski-closed sublevel sets (arXiv 2411.15789, Thm 1.2).
- Y. Shitov: complexity of tensor rank over integral domains (arXiv 1611.01559).
- M. Bhargava and A. Burungale: ℤ is Diophantine in ℚ (arXiv 2611.16130).
- J. Zuiddam: asymptotic spectrum of graphs (arXiv 1807.00169).
- A. Schönhage: asymptotic sum inequality (1981). M. Sion: minimax theorem.
- Repository packages audited or used: ExponentChartsAreSupportFunctionsOfTheAsymptoticSpectrum, AsymptoticSpectrumArcAndKneserCapacities.
