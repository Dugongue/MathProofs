# Brauer–Manin for all Châtelet surfaces over global function fields, and Poonen's effectivity re-checked

Status: informal written proofs, not independently audited. Labels: PROVED, PROVED-MOD-RES (uses a statement of the Resolution Lean project as its PDF expositions render it), CONDITIONAL, OPEN, KILLED; see ResolutionFallout/README.md.

Informal mathematics only. Nothing machine-checked. Status labels as in ResolutionFallout/README.md. No result here uses the Resolution project.

## Errors found in ResolutionFallout/ChateletAndRationalPoints.md, stated first

1. **ResolutionFallout/ChateletAndRationalPoints.md Theorem A: no error found.** Lemmas A.1–A.5 were re-checked line by line: the singular locus, the pencil, the descent map identity, Hilbert-symbol bookkeeping, the restricted sum, the dimension count in A.4(1), and the Lang–Weil/Hensel step.
2. **ResolutionFallout/ChateletAndRationalPoints.md Corollary B(i) inherits a false sentence from Poonen (gap G1, fixed in §B.1).** Poonen's proof of Theorem 1.3 (JEMS 2009, text-extraction line 525) says "We may assume that X is integral; then X is generically smooth". Over an imperfect field this is false. For example, V(x^p − t) ⊂ A²_{F_q(t)} is integral and nowhere smooth. Poonen §11 and ResolutionFallout/ChateletAndRationalPoints.md B(i) both say the proof carries over without comment. The statement of Corollary B(i) is still true; §B.1 repairs the induction.
3. **ResolutionFallout/ChateletAndRationalPoints.md Corollary B's effectivity input (Poonen §11) has two unaddressed points (§B.2–B.4).**
   - Non-isotriviality of the curves C̃_i rests on one sentence of Poonen's. It is now proved (Lemma B.2).
   - The curves C_i are only *regular*, not necessarily smooth, over the imperfect field k (gap G3). This matters for the explicit count bound we were able to read.

   Verdict: Corollary B(i)–(ii) are proved modulo one published effective theorem (Szpiro 1981 §8 Cor. 2 / Kim 1997). We could not obtain its primary text and checked its statement only in Kim's own survey. When the C_i are smooth, the proof is complete from sources read in full (Buium–Voloch, plus Lemmas B.2–B.3 here).


| file | source | size |
|---|---|---|
| PMIHES_1966__29__55_0.pdf | numdam — P. Samuel, *Compléments à un article de Hans Grauert sur la conjecture de Mordell*, Publ. IHÉS 29 (1966) | 1,232,520 B |
| AST_1985__127__275_0.pdf | numdam — L. Szpiro, *Un peu d'effectivité*, Astérisque 127 (1985) | 989,858 B |
| CM_1996__103_1_1_0.pdf | numdam — A. Buium, J. F. Voloch, *Lang's conjecture in characteristic p: an explicit bound*, Compositio 103 (1996) | 601,187 B |
| math_0210330.pdf | arXiv math/0210330 — M. Kim, *Height inequalities and canonical class inequalities* (survey; states Szpiro's and Kim's char-p theorems) | 133,476 B |
| 1909.00422.pdf | arXiv 1909.00422 — *Purely inseparable points on curves* (background) | 157,149 B |
| 1004.2797.pdf | arXiv — Colliot-Thélène, Swinnerton-Dyer, zero-cycles on f + tg = 0 over F(t) (prior-art check) | 93,536 B |
| 2605.28278.pdf | arXiv — Bernasconi, Valloni, BM from failure of Kodaira vanishing (prior-art check) | 451,747 B |
| 1101.5453.pdf | arXiv — Châtelet p-folds (prior-art check; conditional on Schinzel) | 238,813 B |
| 0906.2364.pdf | arXiv — Duesler, Knecht, *RC varieties over Q_p^nr* | 165,545 B |
| 2308.08063.pdf | arXiv — H. Esnault, *Rational points over C1 fields* (2023) | 158,617 B |


---

## Results, ranked by value

### A. The Colliot-Thélène–Sansuc–Swinnerton-Dyer theorem (Hasse-principle part) for all Châtelet surfaces over global function fields of odd characteristic — PROVED

**Theorem ChateletFunctionFields/BrauerManin.md-A.** Let k be a global function field of characteristic p > 2, a ∈ k^*, and P ∈ k[x] separable of degree 3 or 4. Let X be the Châtelet surface y² − az² = P(x), meaning the smooth projective model of Poonen §5. If X(A_k)^{Br X} ≠ ∅, then X(k) ≠ ∅. More precisely, X(k) ≠ ∅ as soon as some adelic point is orthogonal to the finitely many vertical classes A_J := (a, Π_{i∈J} p_i(x)) for which Σ_{i∈J} deg p_i is even. Here P = c·Π p_i is the factorization into monic irreducibles.

Conversely, a Brauer–Manin obstruction prevents k-points (reciprocity). So Brauer–Manin is the only obstruction to the Hasse principle for Châtelet surfaces over k.

**Corollary ChateletFunctionFields/BrauerManin.md-A′.**
- If P is an irreducible quartic (ResolutionFallout/ChateletAndRationalPoints.md Thm A), an irreducible cubic, or a linear factor times an irreducible cubic, then the only admissible J are ∅ and the full set. The full set gives A = (a, P/c) = (a, c^{-1}), which is constant. So X satisfies the Hasse principle.
- Only factorization types with a proper even-degree sub-product can fail the Hasse principle: (2,2), (2,1,1), (1,1,1,1). In each of these the resolvent cubic of P has a k-root.

Prior art: Tian (1505.06548, intro) says the extension of CTSSD to odd-characteristic function fields was never written down. Two web searches and three downloaded candidates (1004.2797, 2605.28278, 1101.5453) give no proof. Prior art not located.

#### A.0 Reductions

- If a ∈ k^{*2}, X has a k-point. Assume a ∉ k^{*2} and put K = k(√a).
- A k-rational change of coordinate on P¹ (k is infinite) moves ∞ off the roots of the binary quartic P̃(w, x) := w⁴P(x/w). It transforms the conic bundle of Poonen §5 into an isomorphic one: L₂ = O(2) and s₂ = −P̃ are carried along, and y is multiplied by the square of the linear form. So assume deg P = 4.
- Write P = c Π_{i=1}^r p_i with p_i monic irreducible, d_i = deg p_i, L_i = k[x]/(p_i), θ_i the class of x, A = Π L_i = k[x]/(P), θ = (θ_i). Then N_{A/k}(x − θ) = P(x)/c.
- Put M_i = L_i ⊗_k K and A_K = A ⊗_k K. Let I be the set of i with a ∉ L_i^{*2}; for these M_i is a field. For i ∉ I, M_i ≅ L_i × L_i and N_{M_i/L_i}(u, u′) = uu′.

#### A.1 Descent varieties and their geometry

For ρ = (ρ_i) ∈ A^*, let Y_ρ ⊂ P(A_K) ≅ P⁷_k be {ξ : ρ·N_{A_K/A}(ξ) ∈ k·1 + k·θ}. It is cut out by the two quadratic forms giving the θ²- and θ³-coordinates in the k-basis 1, θ, θ², θ³ of A. On Y_ρ write ρN(ξ) = λ(ξ) − μ(ξ)θ.

Over k̄, A_K ⊗ k̄ = k̄⁸ with coordinates ξ_{j,±} (j = 1..4 over the four roots θ_j of P), N(ξ) = (ξ_{j+}ξ_{j−})_j, and every ρ_j ≠ 0. This is exactly the situation of ResolutionFallout/ChateletAndRationalPoints.md Lemma A.1, which uses only that the θ_j are distinct and the ρ_j are nonzero. Hence:

(A.1) Y_ρ is a geometrically integral normal complete intersection of dimension 5, with exactly 8 geometric singular points, all with N(ξ) non-invertible.

(A.2) ResolutionFallout/ChateletAndRationalPoints.md Lemma A.2 holds verbatim with N_{L/k} replaced by N_{A/k}. If c N_{A/k}(ρ) = N_{K/k}(η₀), then ξ ↦ (x = λ/μ, y + √a z = η₀ N_{A_K/K}(ξ)/μ²) is a rational map Y_ρ ⇢ X. The identity is
  y² − az² = N(η₀)N_{A_K/k}(ξ)/μ⁴ = c N_{A/k}(ρN_{A_K/A}ξ)/μ⁴ = c N_{A/k}(λ − μθ)/μ⁴ = c N_{A/k}(x − θ) = P(x).
So a smooth k-point on Y_ρ gives X(k) ≠ ∅, by Lang–Nishimura.

(A.4) ResolutionFallout/ChateletAndRationalPoints.md Lemma A.4 (fibration into smooth (2,2) complete intersections in P⁵) uses only (A.1). So: if Y_ρ^{sm}(k_v) ≠ ∅ for all v, there is a k-rational Λ ≅ P⁵ with Z = Λ ∩ Y_ρ smooth and everywhere locally soluble.

#### A.2 Choice of ρ (the Brauer bookkeeping)

**Lemma A.3′.** If X(A_k) contains a point orthogonal to all A_J with Σ_J d_i even, then there is ρ ∈ A^* such that:
- c N_{A/k}(ρ) ∈ N_{K/k}(K^*), and
- for every place v, Y_ρ(k_v) contains a point with N(ξ) invertible.

*Proof.*

(i) *The classes A_J lie in Br X.* Let f = Π_{i∈J} p_i with deg f even, and A_J = (a, f) ∈ Br k(X). The divisor of f on X is vertical, so A_J has no residue along horizontal curves. At a closed point m of A¹ with P(m) ≠ 0, v_m(f) = 0. At a root m of some p_i, the fibre is y² − az² = 0, a reduced degenerate conic. Its components have function fields containing √a: either k(m)(√a)(u), or k(m)(u) when a ∈ k(m)^{*2}. So the residue a^{v_m(f)} is a square there. At ∞ the fibre is the smooth conic y² − az² = c w², and the residue is a^{−deg f}, a square because deg f is even. By purity for 2-torsion (char ≠ 2), A_J ∈ Br X.

(ii) *Choice of S₀ and of the local x-coordinates.* Let S₀ be a finite set of places containing all places where a, c or some coefficient of some p_i is not integral, or disc(P/c) is not a unit. Add one place v₁ with a ∉ k_{v₁}^{*2}; there are infinitely many, by Chebotarev.

*Claim:* for v ∉ S₀, every A_J vanishes identically on X(k_v). If a ∈ k_v^{*2} this is clear. Otherwise a is a nonsquare unit, and (a, b)_v = (−1)^{v(b)}. Points with x_v ∈ k_v and P(x_v) ≠ 0 are v-adically dense, and A_J is locally constant, so it suffices to evaluate at those.
- If v(x_v) < 0, then f(x_v) = x_v^{deg f}·(1-unit), which has even valuation.
- If v(x_v) ≥ 0, at most one root of P is congruent to x_v, because the roots are distinct mod v. If no root is, f(x_v) is a unit. If a root θ is, then θ ∈ k_v by Hensel (its reduction is in F_v and it is a simple root), and v(P(x_v)) = v(x_v − θ). This valuation is even because P(x_v) = y² − az² is a norm from the unramified quadratic extension. So v(f(x_v)) ∈ {0, v(x_v − θ)} is even.

Now fix an adelic point (P_v) orthogonal to all A_J. For v ∈ S₀, move P_v slightly so that x_v ∈ k_v and P(x_v) ≠ 0. This changes no A_J(P_v), since the A_J are locally constant and finitely many. For v ∉ S₀, put x_v := π_v^{−2}.

(iii) *Parity data.* For each i put β_i := Π_{v∈S₀} (a, p_i(x_v))_v ∈ {±1}.
- For J with Σ_J d_i even: Π_{i∈J} β_i = Π_{v∈S₀} (a, f_J(x_v))_v = Π_{all v} (−1)^{2 inv_v A_J(P_v)} = 1. The second equality uses A_J(P_v) = 0 for v ∉ S₀, by (ii); the last is orthogonality.
- Define ε ∈ {±1} as follows. If some d_{i₀} is odd, put ε := β_{i₀}; otherwise put ε := 1. Then ε^{d_i} β_i = 1 for every i. For even d_i, apply the bullet above to J = {i}. For odd d_i with i ≠ i₀, apply it to J = {i, i₀}. For i = i₀, ε^{d_{i₀}}β_{i₀} = β_{i₀}² = 1.
- Choose μ_{v₁} ∈ k_{v₁}^* with (a, μ_{v₁})_{v₁} = ε, which is possible since a ∉ k_{v₁}^{*2}, and put μ_v := 1 for v ≠ v₁.

(iv) *Local data on L_i.* For i ∈ I and each place w | v of L_i, put g_w := (a, μ_v(x_v − θ_i))_w.
- For v ∉ S₀: x_v − θ_i = π^{−2}(1 − θ_iπ²), w is unramified and a is a unit, so g_w = 1.
- Norm compatibility gives Π_{w|v} g_w = (a, μ_v^{d_i} p_i(x_v))_v. Hence Π_{w ∈ Ω_{L_i}} g_w = ε^{d_i} β_i · Π_{v∉S₀}(a, p_i(π^{−2}))_v = ε^{d_i}β_i = 1. Here p_i(π^{−2}) = π^{−2d_i}·Π(1 − θπ²) is a 1-unit times a square, so its symbol is trivial.

(v) *Global choice.* Class field theory for the quadratic extension M_i/L_i (i ∈ I) gives the exact sequence
  L_i^* → ⊕′_w L_{i,w}^*/N(M_{i,w}^*) → Z/2 → 0.
The second map is the product of local symbols (Artin reciprocity), and the sum is restricted because units are norms at unramified w. So there is ρ_i ∈ L_i^* with (a, ρ_i)_w = g_w for all w. For i ∉ I put ρ_i := 1.

Then for every v and every i, μ_v ρ_i^{−1}(x_v − θ_i) is a norm from M_i ⊗ k_v: by the symbols when i ∈ I, and trivially when a is a square in every L_{i,w}. Choose ξ_v with N(ξ_v) = μ_v ρ^{−1}(x_v − θ). Then ρN(ξ_v) = μ_v x_v − μ_v θ ∈ k_v + k_vθ, ξ_v is invertible, and [ξ_v] ∈ Y_ρ(k_v).

(vi) *Norm condition.* For each v,
  (a, c N_{A/k}ρ)_v = (a, c)_v Π_i Π_{w|v} (a, ρ_i)_w = (a, c)_v Π_i (a, μ_v^{d_i} p_i(x_v))_v = (a, μ_v⁴ P(x_v))_v = (a, P(x_v))_v.
For i ∉ I both factor families are 1, which is consistent. The last symbol is 1: for v ∈ S₀ because P(x_v) is a local norm, and for v ∉ S₀ because P(π^{−2}) = c·(square)·(1-unit) and (a, c)_v = 1. The Hasse norm theorem for the cyclic extension K/k gives c N_{A/k}(ρ) ∈ N(K^*). ∎

#### A.3 Proof of Theorem ChateletFunctionFields/BrauerManin.md-A

- Take ρ from Lemma A.3′. By (A.1) its local points with invertible N are smooth.
- (A.4) gives a smooth, everywhere locally soluble Z = Λ ∩ Y_ρ ⊂ Λ ≅ P⁵.
- Tian, Thm 1.1(3) (1505.06548, lines 95–106: smooth complete intersections of two quadrics in P^n, n ≥ 5, over global function fields of odd characteristic satisfy the Hasse principle) gives Q ∈ Z(k).
- Q is smooth on Y_ρ. Otherwise dim T_QZ ≥ 6 + 5 − 7 = 4 > 3.
- (A.2) gives X(k) ≠ ∅.
- The converse is the reciprocity law Σ_v inv_v = 0 on Br k. ∎

*What characteristic is used.* p ≠ 2 for Hilbert symbols, quadratic forms and Tian. Everything else is characteristic-free: Hasse norm theorem, Artin reciprocity, Chebotarev, purity for 2-torsion Brauer classes in characteristic ≠ 2, and the ResolutionFallout/ChateletAndRationalPoints.md fibration lemma. No resolution is used.

*Weak approximation — OPEN, with a reduction.* Tian Thm 1.2 gives weak approximation on Z. Running the proof with Λ chosen to keep local points near prescribed ξ_v approximates the x-coordinate of any point of X(A)^{Br} at finitely many places. To approximate the point itself, one needs every point of the conic over x_v to be reached. That holds if the norm-one torus T_ρ = R_{A/k}R¹_{A_K/A}G_m maps onto R¹_{K/k}G_m(k_v) modulo the set reached by changing ρ within its class, i.e. the Colliot-Thélène–Sansuc descent identity X(A)^{Br_vert} = ∪_ρ φ_ρ(Y_ρ(A)) over k. This was not verified in characteristic p.

*Exchange rate.*
- For Poonen-type constructions over k: the thin set T in Lemma 6.1 can be shrunk to {t : the resolvent cubic of P_t has a k-root} ∪ {non-smooth fibres}, a single degree-3 cover. Fibres of type linear × cubic now satisfy the Hasse principle.
- For ResolutionFallout/Decidability.md/ResolutionFallout/ModelTheoryRound2.md/ResolutionFallout/ValuedFieldsThirdPass.md: unconditional Brauer–Manin control of a whole class of rational surfaces over F_q(t).
- Next target: conic bundles with 4 degenerate geometric fibres and non-constant a(x), i.e. del Pezzo quartics with a conic bundle structure. The same template (descent to two quadrics in P⁷, then Tian) should apply once the torsor is written down.

### B. Re-verification of Poonen JEMS 2009 §11 over global function fields (ResolutionFallout/ChateletAndRationalPoints.md Corollary B)

#### B.1 Repair of gap G1 (generic smoothness) — PROVED

Replace Poonen's first reduction (line 525) by the following.

Let X be integral and projective over k = F_q(B), and U ⊆ X open. Let N ⊂ X be the non-regular locus.
- X is excellent and reduced, so N is a proper closed subset; it is computable (see below).
- Let X^{sm} be the smooth locus, computable by the Jacobian criterion.
- A k-point at which X is regular is a smooth point (EGA IV 17.15.1). So U(k) = (U ∩ X^{sm})(k) ⊔ (U ∩ N)(k).

By induction on dimension, applied to (N, U ∩ N), and by the main construction applied to U′ := U ∩ X^{sm} (which is smooth over k), the disjoint union Y = Y₁ ⊔ Y₂ satisfies π(Y(k)) = U(k). Every k-point of Y is smooth on Y: for Y₁ by induction, and for Y₂ by Poonen lines 555–562.

*Computability of N.* k has the p-basis {t}. For X ⊂ A^m cut out by f_1, …, f_s, X is regular at x iff the absolute Jacobian matrix (∂f_j/∂x_l, ∂f_j/∂t) has rank m − dim_x X at x. This is the Jacobian criterion for varieties over a field with finite p-basis (Matsumura, Commutative Ring Theory, §30, via Ω_{X/F_p}). So N is cut out by explicit minors.

The rest of Poonen §§6–8 transfers. In particular, the inseparable maps t ↦ t^{q^r(q−1)} in Lemma 7.1 are harmless: they keep fibrewise smoothness over rational points, and (1 + πy)^{q^r} → 1 even faster in characteristic p.

#### B.2 Non-isotriviality of the curves C̃_i — PROVED

Setting (Poonen Lemma 7.1, first step). We have finitely many separable φ_i: C_i → P¹ of degree d_i ≥ 2, with C_i smooth projective geometrically integral; for G3 see below. Choose distinct α, β ∈ k, not branch points of any φ_i and different from the point P of Lemma 7.1. Let γ be the coordinate with γ(α) = 0, γ(β) = ∞, γ(P) = 1. Pick n > 2 max d_i with p ∤ n. Then C̃_i is the smooth projective model of s^n = γ(φ_i). It is the μ_n-Kummer cover of C_i totally ramified exactly over D := φ_i^{−1}(α) ∪ φ_i^{−1}(β), which consists of 2d_i geometric points. By Hurwitz, g(C̃_i) ≥ 2: 2g̃ − 2 = n(2g_i − 2) + 2d_i(n − 1) ≥ 2n − 4 > 0.

**Lemma B.2.** Let v be a place of k such that C_i has a smooth proper model 𝓔_i over O_v, φ_i extends and is étale over a neighbourhood of β̄ in P¹_{F_v}, and P̄ ≠ β̄. (All but finitely many v qualify.) If v(α − β) ≥ 1, then every C̃_i is non-isotrivial.

*Proof.* Suppose C̃ := C̃_i is isotrivial: C̃ ⊗ k̄ ≅ C₀ ⊗ k̄ with C₀ over F̄_q of genus ≥ 2.
- Aut(C₀) is finite étale, so Aut(C₀ ⊗ k̄) = Aut(C₀)(F̄_q).
- The μ_n-action is carried to a subgroup H ⊂ Aut(C₀) defined over F̄_q. Then C_i ⊗ k̄ = C̃ ⊗ k̄/μ_n ≅ (C₀/H) ⊗ k̄, carrying the branch divisor D to the branch divisor of C₀ → C₀/H, which consists of F̄_q-points.
- So the pointed curve (C_i, D) is isotrivial, via an isomorphism ι defined over a finite extension K′/k.

Since α ≡ β mod v and φ_i is étale over β̄, each point x_β ∈ φ^{−1}(β) has a unique point x_α ∈ φ^{−1}(α) with the same reduction at any w | v of K′. Indeed, φ is a local isomorphism of O_w-schemes near x̄_β, so the reductions of the d points of each fibre are the d distinct points over β̄.

- *g(C_i) ≥ 1.* A smooth proper model of a curve of genus ≥ 1 over a DVR is its minimal regular model and is unique (Lichtenbaum–Shafarevich; Liu 9.3.21). (C₀, D₀) ⊗ O_w is a smooth model in which the sections of D are disjoint. 𝓔_i ⊗ O_w is a smooth model in which x_α and x_β meet. By uniqueness, ι extends to an isomorphism of models carrying closures of sections to closures of sections. Contradiction.
- *g(C_i) = 0.* 𝓔_i ⊗ O_w ≅ P¹_{O_w}, because it has a section and O_w is henselian with algebraically closed residue field after enlarging K′. Choose y, z ∈ D such that x̄_β, ȳ, z̄ are distinct if d_i ≥ 3; if d_i = 2, choose y = y_β, z = y_α (a second colliding pair). The cross-ratio λ = (x_α, x_β; y, z) satisfies λ − 1 = (x_α − x_β)(y − z)/((x_α − z)(x_β − y)). The denominator is a unit and v_w(x_α − x_β) > 0, so v_w(λ − 1) > 0 and λ ≠ 1. Isotriviality puts D in P¹(F̄_q) up to PGL₂(k̄), so λ ∈ F̄_q and λ − 1 ∈ F̄_q^* has valuation 0. Contradiction. ∎

*Effectivity.* v, β and α = β + π₀(1 + π₀h), with v(π₀) = 1 and h chosen to avoid the finitely many forbidden values, are computable.

#### B.3 C̃_i is not defined over k^p (Kodaira–Spencer class ≠ 0) — PROVED, assuming the C_i are smooth over k

**Lemma B.3.** In the setting of B.2 with v(α − β) = 1 exactly, no C̃_i is isomorphic to Z ⊗_{k^p} k for a curve Z over k^p.

*Proof.* Let R be the completion of the strict henselization of O_v, adjoined μ_n. It is unramified over O_v (p ∤ n), with uniformizer π and algebraically closed residue field. Put K₀ = Frac R.

*Step 1: a semistable model.* Let Q_1..Q_d be the points of the special fibre of 𝓔 := 𝓔_i ⊗ R over β̄.
- Near Q_j, u := φ − β is a coordinate: Ô_{𝓔,Q_j} = R[[u]], and φ − α = u − δ with v(δ) = 1. Put c′ := (P − β)/(P − α), a 1-unit. Then s^n = c′(u − δ)/u.
- Away from the Q_j, γ∘φ = c′(1 − δ/(φ − β)) is a 1-unit on the formal completion. It has n-th roots (p ∤ n), so the normalized cover splits into n copies of 𝓔 there.
- Blow up the Q_j (regular surface, closed points in the smooth special fibre). The special fibre becomes C̄′ + Σ E_j, reduced, with transversal nodes xy = π.
- On E_j, with coordinate u′ = u/π and ε = δ/π a unit, the cover is s^n = c′(u′ − ε)/u′. Its special fibre is a smooth μ_n-cover of P¹ totally ramified at 0 and ε̄, hence a P¹ =: Ẽ_j, unramified over the node.
- At each node, γ∘φ = c′(1 − εv′) with v′ = π/u. This is a 1-unit in the complete local ring, so the cover is split-étale there. Each node lifts to n nodes xy = π.

So the normalization 𝓦 of the blowup in k(C̃) is semistable over R. Its special fibre consists of n copies of C̄_i and d curves Ẽ_j ≅ P¹; each Ẽ_j meets each copy in one node, and every node has thickness 1. Check: the arithmetic genus is n g_i + (n − 1)(d − 1), which equals g̃ by Hurwitz.

*Step 2: the stable model.* Each Ẽ_j has n ≥ 5 nodes and is stable. A copy of C̄_i is unstable only if g_i = 0 and d = 2. Then it is a (−2)-bridge, and contracting it merges two thickness-1 nodes into one node of thickness 2. So the stable model of C̃_{K₀} over R has all node thicknesses in {1, 2}.

*Step 3: comparison.* Suppose C̃ ≅ Z ⊗_{k^p} k. Then C̃_{K₀} ≅ Z′ ⊗_{K₀^p} K₀ with Z′ := Z ⊗_{k^p} K₀^p. K₀/K₀^p is purely inseparable, so their absolute Galois groups (all inertia) and ℓ-adic H¹ coincide.
- The Jacobian of C̃_{K₀} has semistable reduction (C̃_{K₀} has stable reduction). So inertia acts unipotently on H¹ (SGA 7 IX 3.5), hence also for Z′. Then Z′ has stable reduction over O_{K₀^p} (Deligne–Mumford, Thm 2.4).
- Let 𝒵 be its stable model. 𝒵 ⊗ O_{K₀} is stable and hence, by uniqueness, is the stable model above.
- The uniformizer of K₀^p is π^p, so a node xy = u·(π^p)^m of 𝒵 has thickness pm over R.
- But the thicknesses are 1 or 2, and p ≥ 3. Contradiction. ∎

By Voloch's Lemma 1 (as quoted in Buium–Voloch, p. 1), "not defined over K^p" is equivalent to "Kodaira–Spencer class ≠ 0". The KS class is compatible with separable base change, since Der(K′) = Der(K) ⊗ K′ and H¹ commutes with flat base change.

#### B.4 The effective bound, and the verdict on Corollary B

**Proposition B.4 (PROVED when all C_i are smooth over k).** Under B.2–B.3:
  #C̃_i(k) ≤ p^{g̃} · 3^{g̃} · (8g̃ − 2) · g̃!, where g̃ = g(C̃_i).

*Proof.*
- If C̃_i(k) = ∅ there is nothing to prove. Otherwise embed C̃_i into its Jacobian J by a k-point.
- Γ := J(k) is finitely generated: by Lang–Néron, J(k) modulo the k/F_q-trace is finitely generated, and the trace contributes the finite group B(F_q). So Γ/pΓ is finite and Γ ⊂ J(k^s).
- Buium–Voloch (Compositio Math. 103, 1996): for X of genus g ≥ 2 with nonzero Kodaira–Spencer class and Γ ⊂ J(K^s) with Γ/pΓ finite, X ∩ Γ has at most p^g·3^g·(8g−2)·g! points. The theorem's display is lost in the OCR; the bound is read from the proof, "X ∩ B ... of cardinality at most p^g · 3^g · (8g − 2) · g!". ∎

Then Poonen's §9 algorithm runs over k:
- #T is bounded by Σ_i #C̃_i(k), plus n·#(non-smooth fibres), times the degrees of the later pullbacks in Lemma 7.1. All of these are computable.
- Take Γ_c, a set of more than #T square classes disjoint from the classes of F.
- Y = ⊔_{c∈Γ_c} Y_c satisfies π(Y(k)) = U(k).

*Gap G3.* Poonen's C_i are regular projective curves, the regular models of subfields of the splitting field of P̃ + v²P̃₀ over k(v). Over the imperfect field k they can be non-smooth at finitely many closed points with inseparable residue fields. Then:
- Lemma B.2 still works after replacing C_i by the smooth normalization of C_i ⊗ k^{1/p^e}, over k^{1/p^e}. The argument uses only collision, not thickness.
- Lemma B.3 fails in that form, because the thickness becomes p^e.

Two ways out:
- (R1) Szpiro's effective height bound (Astérisque 86, §8 Cor. 2, cited by Poonen line 680), or Kim's theorem. Kim's survey math/0210330, Thm 6, states: for C non-isotrivial of genus ≥ 2 over K of characteristic p, C(K^{1/p^∞}) is finite, and with semistable reduction its points satisfy h(P) ≤ (constant)(2g_B − 2 + s). Applied to the normalization over k^{1/p^e}, which is non-isotrivial by B.2, this gives a computable finite list of points of bounded height. We did not obtain either primary text.
- (R2) Choose P̃ so that the relevant curves are smooth. By Corollary ChateletFunctionFields/BrauerManin.md-A′ only the resolvent-cubic cover matters. Smoothness holds if the discriminant D(w) = disc(P̃ + wP̃₀) is separable in w and D(0) ≠ 0. Then the ramification of the Galois closure is simple and tame over separable points, so the Galois-closure curve and all its quotients are smooth. That some P̃ makes D separable is a generic-transversality statement for the discriminant sextic of binary quartics through the fixed point P̃₀. It is plausible for p ≥ 5 and not proved here.

**Verdict.**
- ResolutionFallout/ChateletAndRationalPoints.md Corollary B(i)–(ii) is correct as stated, with these statuses:
  - existence part: PROVED (with the B.1 repair);
  - effectivity: PROVED modulo one published theorem (R1), whose primary text we did not read;
  - effectivity from sources read in full (Buium–Voloch plus B.2–B.4): complete whenever the curves C_i are smooth over k.
- Corollary B(iii) (regular; MOD-RES) inherits the same status.
- Recommendation for the public package: add §B.1, cite B.2 for Poonen's non-isotriviality sentence, and cite Szpiro/Kim for the bound. We have not seen those texts.

### C. (H-sm) — the F_q(t) analogue of Poonen Q12(iii) for smooth hypersurfaces — OPEN; kills and one sharper intermediate target

Status unchanged from ResolutionFallout/ChateletAndRationalPoints.md §D: decidable region (d ≤ 2; n + 1 > d²; d = 3, n ≥ 5, p ≥ 7); everything else OPEN.

Kills (each a proposed encoding of an arbitrary Y into a smooth hypersurface):
- **C.K1 (Cayley trick).** For Y = V(f_1..f_r), the hypersurface Σ y_i f_i(x) = 0 in P^n × P^{r−1} is often smooth. But it has a k-point over every x: the equation is linear in y, and r ≥ 2. It carries no information, and it is not in a projective space anyway.
- **C.K2 (generic projection).** Projecting a smooth Y^m ⊂ P^N to P^{m+1} gives a hypersurface with a double locus of codimension 1 unless Y is already a hypersurface. Its k-points include spurious points on the double locus, and the hypersurface is singular.
- **C.K3 (norm-form hypersurfaces).** N_{L/k}(Σ x_iω_i) = b and its relatives are unions of conjugate hyperplanes over k̄, hence singular. Diagonal degree-(q+1) Hermitian forms over F_{q²}(t) are norm forms from F_{q²}(t)/F_q(t) in disguise. They are smooth, but they have points by the C₂ property whenever n + 1 > (q+1)², and below that they are governed by norm equations, which are decidable by the Hasse norm theorem for cyclic extensions.
- **C.K4 (resolution).** Resolution destroys the hypersurface shape (ResolutionFallout/ArithmeticGeometry.md K1). Over imperfect k it gives regular, not smooth, varieties.

*Sharper intermediate target (S-sm).* "No algorithm decides k-points on smooth projective geometrically integral k-varieties." This is OPEN over F_q(t); ResolutionFallout/ChateletAndRationalPoints.md Cor B(iii) gives only "regular" MOD-RES. (H-sm) implies (S-sm), and (S-sm) is the natural next step. It fails to follow from B(iii) because a regular non-smooth variety need not be birational to any smooth proper one. For example, the regular curve y² = x^p − t over F_q(t) has no smooth proper birational model, because regular proper models of curves are unique. A route to (S-sm) must keep the singular, non-rational points of Poonen's Y₀ inside a smooth ambient space, not resolve them.

*Exchange rate.* Nobody should try Cayley, projection or norm-form encodings for Q12(iii) over any field. ChateletFunctionFields/BrauerManin.md-A's shrinking of the thin set does not touch the hypersurface question.

### D. (RC-red) — rational points on RC varieties over Q_p^nr, dim ≥ 3 — OPEN; prior art and kills

Prior art (read):
- Duesler–Knecht (0906.2364, Thm 3): for a fixed Hilbert polynomial P there is a finite set e(P) of primes such that every smooth projective RC variety over Q_p^nr with Hilbert polynomial P has a point when p ∉ e(P). The proof is an Ax–Kochen–Ershov transfer from C((t)), using Colliot-Thélène's C((t)) theorem.
- Esnault (2308.08063, §5.3): in unequal characteristic "we know very little". The C1 conjecture over Q_p^nr is open. Known: index 1 when dim X + 1 < p (ELW), and the Duesler–Knecht "dynamical" result.
- Our ResolutionFallout/ArithmeticGeometry.md R1.1 (MOD-RES) gives index 1 for all p. ResolutionFallout/ChateletAndRationalPoints.md E.1 reduces the point question to (RC-red): a reduced component in a regular snc model.

Kills:
- **D.K1.** AKE transfer is intrinsically asymptotic in p: it needs a non-principal ultraproduct over p. For fixed p, Th(Q_p^nr) is not elementarily equivalent to any field with an equal-characteristic residue field. So Duesler–Knecht cannot be made uniform in p by logic alone. It also gives no bound on e(P): the transfer is non-effective.
- **D.K2.** Tilting does not apply directly. The tilt of Q_p^nr-type fields contains all p-power roots of t, and over it the transported variety is not RC (Esnault 5.3.1). ResolutionFallout/ChateletAndRationalPoints.md E.2–E.4 already kill semistable reduction, the BER congruence and index arguments.
- **D.K3.** The MMP reduction (Pieropan, via Esnault §5.1, not read) reduces dimension 3 over the characteristic-0 field Q_p^nr to Q-factorial terminal Fano threefolds of k-Picard rank 1. For Mori fibre spaces over a curve or surface the base is RC of dimension ≤ 2, so it has dense points, and general fibres are conics or del Pezzo surfaces, which have points (Q_p^nr is C₁; rational surfaces over C₁ fields have points). The residual Fano case is open because terminal Fano threefolds are not classified. This is a reduction, not a theorem, and it is CONDITIONAL on Pieropan's statement, which we did not read.

*Exchange rate.* For ResolutionFallout/ValuedFieldsThirdPass.md: the obstruction is exactly fixed-p model theory of Q_p^nr with algebraically closed residue field. A uniform version of Duesler–Knecht would need effective AKE in mixed characteristic with algebraically closed residue field, which is not available.

---

## Kills (summary)

1. C.K1–C.K4: Cayley, projection, norm-form and resolution encodings for (H-sm).
2. D.K1–D.K2: AKE transfer and tilting for (RC-red) at fixed p.
3. WA for Châtelet surfaces via Tian Thm 1.2 alone: insufficient. It gives approximation of the x-coordinate only; the torus image step is missing.
4. Lemma B.3's thickness argument for non-smooth C_i: killed by thickness p^e. This is gap G3.
5. "Isotriviality can be tested by moduli invariants lying in k^p": not needed, and not true without care. Replaced by B.2's collision argument.

## Open, stated exactly

1. Weak approximation part of CTSSD over k, i.e. X(k) dense in X(A)^{Br}: reduces to the CT–Sansuc descent identity X(A)^{Br_vert} = ∪_ρ φ_ρ(Y_ρ(A)) in characteristic p.
2. G3: a computable count bound for k-points on non-isotrivial *regular, non-smooth* curves over k = F_q(B), from fully read sources. Equivalently, primary-source confirmation of Szpiro 1981 §8 Cor. 2 / Kim 1997, or the transversality lemma in B.4 (R2).
3. (S-sm) and (H-sm) over F_q(t).
4. (RC-red), equivalently the C1 conjecture over Q_p^nr, in dimension ≥ 3.
5. Del Pezzo quartics with a conic bundle structure over F_q(t): Brauer–Manin is the only obstruction (likely by the ChateletFunctionFields/BrauerManin.md-A template).

