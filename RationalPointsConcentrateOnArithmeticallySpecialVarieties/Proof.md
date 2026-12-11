# Rational points concentrate on arithmetically special varieties: proofs

Status: informal, not independently audited.

Label: given the 41 announced statements (Alpöge, Dec 2026; proofs not public). Only statement 24 is used (VojtaConjecture.lean, conjunct `vojtaBothDegrees`, first clause, with points of degree 1 over the base field), and in Proposition 8 the list of all 41 hypotheses. Corollary 4(a) and Example 3 are unconditional. Campana's theory is cited by name, not opened: F. Campana, *Orbifolds, special varieties and classification theory*, Ann. Inst. Fourier 54 (2004); *Orbifoldes géométriques spéciales et classification biméromorphe des variétés kählériennes compactes*, J. Inst. Math. Jussieu 10 (2011).

## 0. Definitions

Throughout, F is a number field, S a finite set of places of F containing the archimedean ones, X a smooth projective geometrically integral variety over F, and D ⊂ X a reduced divisor with simple normal crossings (D = 0 allowed). For an integral model over O_{F,S} we write (X \ D)(O_{F,S}) for the S-integral points; for D = 0 these are all of X(F).

**Model fibration.** A model fibration of (X, D) is a tuple (β, f, E) where:
- β: X' → X is a birational morphism from a smooth projective X', and D' = (β^{-1}D)_red has simple normal crossings;
- f: X' → C' is a surjective morphism with connected fibres onto a smooth projective C' of dimension p ≥ 1;
- E = Σ E_i is a reduced divisor on C' with simple normal crossings, containing every prime divisor E of C' with m^ar(E) > 1 (defined next).

**Arithmetic multiplicity.** For a prime divisor E ⊂ C', write f*E = Σ t_G G over prime divisors G of X'. Put

  m^ar(E) = min { t_G : G ⊄ D' and f*E has G as a component },

with m^ar(E) = ∞ if every component of f*E lies in D'. The minimum runs over **all** components of f*E, including those G with f(G) ⊊ E (f-exceptional ones). By generic smoothness m^ar(E) = 1 for all but finitely many E. The *arithmetic orbifold base* is

  Δ^ar_f = Σ_i (1 − 1/m^ar(E_i)) E_i   (coefficient 1 when m^ar = ∞).

Campana's orbifold base Δ^C_f is defined the same way except that the minimum runs only over the components G with f(G) = E (non-f-exceptional ones), on neat models (and with the same convention for components of D'). So m^ar ≤ m^C and

  Δ^ar_f ≤ Δ^C_f.   (0.1)

**Arithmetically special.** (X, D) is *arithmetically special* (a-special) if no model fibration has K_{C'} + Δ^ar_f big. For a singular or non-proper Y we say Y is a-special if a smooth projective model with snc boundary is.

The model fibration β = f = id (p = dim X, E = D) has Δ^ar = D, so a-special pairs are not of log general type.

## 1. Theorem 1: non-density for arithmetic orbifold bases of general type

**Theorem 1.** Assume statement 24. If (X, D) has a model fibration with K_{C'} + Δ^ar_f big, then (X \ D)(O_{F,S}) is not Zariski dense in X, for every S. In other words: given 24, every pair with Zariski-dense integral points is arithmetically special.

### 1.1 The announced statement used

`vojtaBothDegrees`, first clause, taken with base field k := F and r = 1. For V smooth proper integral over F, K a canonical divisor, D_V a normal-crossings divisor, A big, and ε > 0, there is a proper closed Z ⊃ supp K ∪ supp D_V ∪ supp A such that for all S and Weil functions λ_K, λ_{D_V}, λ_A there is C with, for every Q ∈ V(F) \ Z,

  h_K(Q) + h_{D_V}(Q) ≤ N^(1)_{D_V,S}(Q) + ε h_A(Q) + C,

where h = Σ_w λ_w over all places (`height`, divided by [F:F] = 1) and N^(1)_{D_V,S}(Q) = Σ_{w ∉ S} min(λ_{D_V,w}(Q), log N w) (`truncatedCount`; the Lean `logNorm` is 0 at archimedean places, and places above S are excluded). The common factor 1/[F:Q] on both sides is harmless, and logRoot F is a constant here.

### 1.2 Proof

Suppose the integral points Σ are Zariski dense in X.

*Step 1 (lift).* β is an isomorphism over a dense open U ⊂ X. The points of Σ ∩ U lift to Σ' ⊂ X'(F), Zariski dense in X'. Enlarge S so that β extends to a morphism of smooth projective models 𝒳' → 𝒳 over O_{F,S}. A point P ∈ Σ' then has P̄ disjoint from the closure 𝒟' of D' = β^{-1}(D)_red, since its image β∘P̄ = (β(P))‾ is disjoint from 𝒟.

*Step 2 (good models).* Enlarge S further so that over O_{F,S}: 𝒳' and 𝒞' are smooth and projective; f extends to a morphism φ: 𝒳' → 𝒞'; the closures ℰ_i of the E_i form a relative snc divisor; and for each i the equality of divisors f*E_i = Σ t_G G on the generic fibre extends to φ*ℰ_i = Σ t_G 𝒢 on 𝒳' (the two sides differ by a divisor supported in finitely many closed fibres). Also choose the Weil functions so that for every w ∉ S and every Q ∈ C'(F) \ E_i,

  λ_{E_i,w}(Q) = (Q̄ · ℰ_i)_w · log N w,   (1.1)

the local intersection number of the section Q̄ with ℰ_i above w (Weil functions are determined up to M_F-bounded functions that vanish at almost all places; this is the standard model description, cited by name from Vojta, LNM 1239, §1.3).

*Step 3 (Campana condition).* Let P ∈ Σ' with Q = f(P) ∉ supp E, and w ∉ S. By the projection formula,

  (Q̄ · ℰ_i)_w = (P̄ · φ*ℰ_i)_w = Σ_G t_G (P̄ · 𝒢)_w.

Terms with G ⊂ D' vanish by Step 1. Every other term has t_G ≥ m^ar(E_i) by definition and (P̄ · 𝒢)_w ∈ Z_{≥0}. Hence

  a_{i,w} := (Q̄ · ℰ_i)_w ∈ {0} ∪ [m^ar(E_i), ∞), and a_{i,w} = 0 when m^ar(E_i) = ∞.   (1.2)

Here we used the minimum over *all* components G, which is why Δ^ar, not Δ^C, appears.

*Step 4 (truncation).* Apply 1.1 to V = C', K = K_{C'}, D_V = E (snc, hence normal crossings), A ample (fixed in Step 5), ε to be chosen. For w ∉ S, λ_{E,w} = Σ_i λ_{E_i,w}, and by (1.1), (1.2):

  min(λ_{E,w}(Q), log N w) ≤ Σ_i min(a_{i,w}, 1) log N w ≤ Σ_i (a_{i,w}/m_i) log N w = Σ_i λ_{E_i,w}(Q)/m_i,

since min(a, 1) ≤ a/m when a ∈ {0} ∪ [m, ∞) (and both sides are 0 when m = ∞, with 1/∞ = 0). Summing over w ∉ S and using λ_{E_i,w} ≥ −c_w for the finitely many w ∈ S (E_i effective),

  N^(1)_{E,S}(Q) ≤ Σ_i (1/m_i) h_{E_i}(Q) + c_1.

Vojta's inequality gives, for Q ∉ Z ∪ supp E,

  h_{K_{C'}}(Q) + Σ_i h_{E_i}(Q) ≤ Σ_i (1/m_i) h_{E_i}(Q) + ε h_A(Q) + C_2,

that is, h_{K_{C'} + Δ^ar}(Q) ≤ ε h_A(Q) + C_3 (heights of Q-divisors are additive up to O(1)).

*Step 5 (bigness).* K_{C'} + Δ^ar is a big Q-divisor, so by Kodaira's lemma there are N ≥ 1, an ample integral A and an effective E' with N(K_{C'} + Δ^ar) ∼_Q A + E'. Then h_{K+Δ^ar}(Q) ≥ (1/N) h_A(Q) − c_4 for Q ∉ supp E'. Take this A in Step 4 and ε = 1/(2N): for Q ∉ Z ∪ supp E ∪ supp E', h_A(Q) ≤ 2N(C_3 + c_4). By Northcott there are finitely many such Q ∈ C'(F).

*Step 6.* So f(Σ') ⊂ Z ∪ supp E ∪ supp E' ∪ (finite set), a proper closed subset of C' (Z ≠ C' by the statement). As f is surjective, Σ' lies in a proper closed subset of X', contradicting density. ∎

## 2. Comparison with Campana's special varieties

**Proposition 2.** (i) Every special pair (Campana) is a-special. (ii) In dimension ≤ 2, a-special = special. (iii) In every dimension, if the core fibration of a non-special (X, D) is realised, on some model, by a morphism to a curve, or if (X, D) is of log general type, then (X, D) is not a-special.

*Proof.* (i) If a model fibration has K + Δ^ar big, then by (0.1) K + Δ^C is big, so f is a fibration of general type in Campana's sense and (X, D) is not special (Campana 2004: special means no fibration of general type, the orbifold base being computed on a neat model; passing to a neat model by further blowing up X' does not lower the multiplicities of non-exceptional components, since the exceptional divisor over a centre inside a component of multiplicity t has multiplicity ≥ t when X' is smooth; cited by name, not opened). (iii) Log general type: take β = f = id. Curve base: the fibres of f: X' → C' over points of a curve are divisors, so no component of f*E is f-exceptional and Δ^ar = Δ^C. (ii) Dimension 1: special ⟺ κ̄ ≤ 0 ⟺ not log general type, and f = id handles the rest. Dimension 2: a non-special surface pair is of log general type or has a fibration onto a curve with orbifold base of general type (Campana's classification of non-special surfaces, cited by name); both cases are (iii). ∎

**Example 3 (Δ^ar can be strictly smaller; unconditional).** Let φ: A²_{x,y} → A²_{u,v}, (x, y) ↦ (x, x y²), E = {v = 0}. Then φ*E = div(x y²) = G_1 + 2G_2 with G_1 = {x = 0}, mapped to the point (0, 0) (φ-exceptional), and G_2 = {y = 0}, mapped onto E. So m^C(E) = 2 and m^ar(E) = 1. For an integral point (x, y) with ord_p x = 1 and ord_p y = 0, the image has ord_p v = 1: images of integral points are not Campana points for Δ^C. (Compactify and multiply by a curve to obtain a fibration with connected fibres; the local computation is unchanged.) So the "lifting lemma" that images of integral points are Δ^C-Campana points fails in general for f-exceptional components, and identifying a-special with special in dimension ≥ 3 needs an additional argument (choice of a model without f-exceptional divisors, or a Campana-type lemma that controls points reducing into them). This is the one place where the announced statements stop short of the non-special half of Campana's conjecture.

## 3. Theorem 4: special closure

**Theorem 4.** Assume statement 24. Let X be a projective variety over F (any singularities), D a divisor, and Σ = (X \ D)(O_{F,S}). Then every irreducible component Y of the Zariski closure of Σ is geometrically irreducible, Y(F) ∩ Σ is dense in Y, and (Ỹ, D_Ỹ) is a-special, where ρ: Ỹ → Y is a log resolution and D_Ỹ = ρ^{-1}(D ∩ Y)_red ∪ (ρ-exceptional divisors over Y_sing). For D = 0: every component of the Zariski closure of X(F) is a-special.

*Proof.* Y is F-irreducible and Σ ∩ Y is dense in Y. If Y_{F̄} were reducible, its components would be permuted by Galois and the F-points would lie in the proper closed set where two conjugate components meet. Points of Σ ∩ Y off the singular locus and the image of the exceptional set lift to Ỹ, are D_Ỹ-integral after enlarging S (as in Step 1 above), and stay dense. If (Ỹ, D_Ỹ) were not a-special, Theorem 1 would make them non-dense. ∎

(Adding the exceptional divisors to the boundary only makes the conclusion weaker; with D = 0 one may also take D_Ỹ = 0 by the same argument, since lifted points avoid the exceptional locus.)

## 4. Corollary 5: where the integers of the rationals live

Fix Φ ∈ Z[s, w_1, …, w_m] with Z = {s ∈ Q : ∃ w ∈ Q^m, Φ(s, w) = 0} (Bhargava–Burungale, arXiv 2611.16130). Let W = {Φ = 0} ⊂ A^{1+m}, π = s, and let Y_1, …, Y_r be the irreducible components of the Zariski closure of W(Q). The same applies to any Diophantine definition over Q of an infinite subset of Z.

**Corollary 5.**
(a) (unconditional) Z = ⋃_j π(Y_j(Q)); π is constant on every Y_j of dimension ≤ 1; hence some Y_j has dimension ≥ 2 and π(Y_j(Q)) infinite.
(b) (given 24) For every Y_j on which π is not constant, let Ȳ_j be a smooth projective model on which π extends to a morphism π: Ȳ_j → P¹ and D_j = (π^{-1}(∞))_red is snc. Then the pair (Ȳ_j, D_j) is a-special, D_j ≠ ∅, and Y_j(Q) is a Zariski-dense set of D_j-integral points. In particular every Diophantine definition of Z over Q contains a geometrically irreducible variety of dimension ≥ 2, not of log general type relative to the poles of s, on which s takes infinitely many integer values at a Zariski-dense set of rational points.

*Proof.* (a) W(Q) ⊂ ⋃ Y_j and Y_j ⊂ W, so Z = π(W(Q)) = ⋃ π(Y_j(Q)). Let Y_j be a curve on which π is not constant. Y_j(Q) is Zariski dense in Y_j, so infinite, so the normalisation Ỹ_j has genus ≤ 1 (Faltings) and infinitely many rational points. Genus 0: Ỹ_j ≅ P¹_Q and φ = π∘ν is a nonconstant rational function. Pick t_0 ∈ Q where φ is regular, ν is a local isomorphism onto the smooth locus and φ'(t_0) ≠ 0. For rational t near t_0, φ(t) ∈ π(Y_j(Q)) ⊂ Z, but φ maps a neighbourhood of t_0 in Q onto a dense subset of a real interval, which contains non-integers. Contradiction. Genus 1: Ỹ_j = E elliptic, φ: E → P¹ nonconstant, and φ(P) ∈ Z for all but finitely many P ∈ E(Q). Those P are integral points of the affine curve E \ φ^{-1}(∞) (nonempty polar divisor), finite by Siegel's theorem; but E(Q) is infinite. Contradiction. Points: trivially constant. Since Z is infinite and r is finite, some Y_j of dimension ≥ 2 has π(Y_j(Q)) infinite.
(b) Enlarge S = {∞} ∪ {p | N} so that π extends to a morphism of models over Z[1/N]. For P ∈ Y_j(Q) off the indeterminacy locus, π(P) ∈ Z means π(P) never reduces to ∞, so P̄ is disjoint from the closure of π^{-1}(∞): P is D_j-integral. These points are Zariski dense in Y_j. Theorem 4 (with D = D_j) gives a-specialness. ∎

## 5. Corollary 6: Mazur's conjecture is a statement about a-special varieties

**Corollary 6.** Assume 24. For X projective over Q with components Y_1, …, Y_r of the Zariski closure of X(Q):
(a) cl X(Q) = ⋃_j cl Y_j(Q), so c(X) ≤ Σ_j c(Y_j);
(b) Mazur's Conjecture 3 holds for all projective varieties of dimension ≤ n iff it holds for all a-special projective varieties of dimension ≤ n with Zariski-dense rational points;
(c) there is an a-special projective variety Y over Q, with Y(Q) Zariski dense, such that cl Y(Q) has infinitely many connected components. Among the hard instances X_e of MazurFinitenessIsSigmaThreeComplete with c(X_e) = ∞, a component of the Zariski closure of X_e(Q) is such a Y.

*Proof.* (a) X(Q) = ⋃ Y_j(Q) because Y_j ⊂ closure ⊂ X and every point of X(Q) lies in its closure; closures commute with finite unions; a finite union of compact sets with c_1, …, c_r components has at most Σ c_j components. (b) "⇒" trivial; "⇐" by (a) and Theorem 4. (c) Some X_e has c(X_e) = ∞ (Bhargava–Burungale and the earlier package); by (a) some Y_j has c(Y_j) = ∞, and Y_j is a-special with dense points by Theorem 4. ∎

Remark. If Colliot-Thélène's conjecture (the Brauer–Manin obstruction is the only one for rationally connected varieties; not among the 41) holds, then for a rationally connected Y with a rational point, cl Y(Q) is a union of connected components of Y(R), so c(Y) < ∞. Combined with (c): given 24 and Colliot-Thélène's conjecture, Mazur's conjecture fails for an a-special variety with dense rational points that is not rationally connected.

## 6. Corollary 7: fixed Diophantine families

FixedDiophantineFamiliesAndLogSpecialLoci, Result 2 (using `LangVojtaGenerated`): every positive-dimensional component of the Zariski closure Σ_F of the integer points of a fixed family is not of log general type. Theorem 4 with D the boundary at infinity sharpens this to: every such component, with its boundary, is arithmetically log-special, that is, it admits no model fibration whose arithmetic orbifold base (boundary multiplicities computed from all components, coefficient 1 over the components at infinity) is of log general type. By Proposition 2 this is Campana's log-specialness for components of dimension ≤ 2 and for fibrations over curves in every dimension. The curve components are genus 0 with at most two points at infinity (Siegel), which is log-special.

## 7. Proposition 8: the boundary of the 41 statements

Read for rational (or S-integral) points as a whole set, the non-density conclusions among the 41 statements are:

| statements | hypothesis on the pair | special? |
|---|---|---|
| 4–10 (abc, Szpiro, height conj.) | P¹ minus 3 points with truncation, i.e. orbifold curves of general type; moduli statements | non-special orbifold bases |
| 11–13 (Roth, Ridout, Subspace) | approximation inequalities; as integral-point statements, P^n minus ≥ n + 2 hyperplanes in general position | log general type, non-special |
| 14–19, 22–23 (Mordell, Shafarevich, uniform counts) | curves of genus ≥ 2, or moduli of such | non-special |
| 16 (Siegel part), 21 | log general type curves; semiabelian complements with log general type | non-special |
| 20 (effective Faltings) | X ⊂ abelian variety; conclusion: points in finitely many cosets inside X | trivial on special X (special subvarieties of abelian varieties are translates of abelian subvarieties, Ueno) |
| 24 (Vojta) | K + D big after any fibration (Theorem 1) | non-a-special |
| 25–28 (Bombieri–Lang, Lang–Vojta, uniform) | general type, log general type, or dominating a general-type variety | non-special |
| 25 `HyperbolicFinite` | Brody hyperbolic | non-special in dimension ≤ 2 (special surfaces have vanishing Kobayashi pseudodistance; cited by name: Kamenova–Lu–Verbitsky for K3); open in general |
| 35 | Fermat-type surfaces of degree ≥ 7 in P³ | general type |
| 29–34 | special points, torsion points, Galois images: subsets of special varieties, not all rational points | compatible with density |

Statements 1–3 (analytic) and 36–41 (polynomial values, sum-product, Skolem) are not non-density statements for rational points of varieties in this sense.

So, given the 41 statements: every pair (X, D) that is not a-special has non-dense integral points (Theorem 1), and no statement among the 41 has a non-density conclusion for the rational points of an a-special pair, with one exception that is itself conjectural: a positive-dimensional Brody-hyperbolic special variety, which Campana's conjectures predict does not exist (given `HyperbolicFinite`, such a variety would have finitely many points over every number field, contradicting "special ⇒ potentially dense").

This is the precise limit: the special side (potential density of special varieties, Mazur and Zariski-density questions on them, the Brauer–Manin side) is untouched, and the gap a-special vs special is Example 3.

## 8. Self-check

- Step 3 uses that P̄ meets no component of 𝒟'. For components G of φ*ℰ_i that lie in D' this kills their contribution; that is why m^ar ignores them (and is ∞ when all do).
- Step 4: the truncation inequality min(Σ a_i, 1) ≤ Σ min(a_i, 1) holds for nonnegative a_i. At places where Q meets several E_i (crossing points) this is where snc matters only for applying the Lean statement (normal crossings), not for the inequality.
- The Lean statement's exceptional set Z depends on ε and r; we fix ε = 1/(2N), r = 1.
- `IsBig` in the Lean file: c·m^{dim} ≤ dim of sections of mA for infinitely many m. An ample A qualifies.
- Corollary 5(a) uses Faltings and Siegel only; it does not depend on the specific Bhargava–Burungale construction.
- Corollary 6(c) depends on c(X_e) = ∞ for some e, which is unconditional.
- Not claimed: that any specific variety is a-special without the announced statement; that a-special = special in dimension ≥ 3.
