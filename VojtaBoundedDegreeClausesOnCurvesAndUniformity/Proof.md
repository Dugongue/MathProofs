# Proofs

Notation. k is a number field, V/k a smooth projective variety, and P ∈ V(F) a point over a number field F ⊇ k. The absolute logarithmic heights h_K, h_D, h_A are the Lean `height` divided by [k:Q]. We write logRoot F = log|disc F|/[F:Q].

## 1. Reading of VojtaConjecture.lean

`Inequality lK lD lA S ε P err` states:

h_K(P) + h_D(P) ≤ N^{(1)}_S(D,P) + ε·h_A(P) + err.

Here N^{(1)}_S(D,P) = `truncatedCount`, which is Σ over places w of F not above S of min(λ_{D,w}(P), log N w), divided by [F:Q]. Infinite places have logNorm 0 and contribute nothing.

Since h_D = m_{D,S} + N_{D,S}, this is Vojta's (2.3.1) of "A more general abc conjecture" (IMRN 1998), Conjecture 2.3. The term d_k(P) there is replaced by logRoot F. The two differ by logRoot k, which is a constant. Taking F = k(P) is optimal, because logRoot is non-decreasing in towers.

**Clause (i).** For every Δ, every ε and every r ≥ [F:k], take B = T(g + r[k:Q], ⌊1/ε⌋). If P ∉ Δ.exceptional(max(G g, B)), then the inequality holds with err = logRoot F + B + weilTerm(S, ε, N).

The set Δ.exceptional(e) is the union of the following:

- supp K, supp D and supp A;
- the points outside some chart U_i;
- the non-unit locus of σ₀;
- the closed points x at which H(τ) is not a unit, for some nonzero H ∈ Z[X_1..X_dim] with total degree ≤ e and Σ|coeff| ≤ 2^e.

There are finitely many such H, so the set is an explicit finite union of hypersurfaces. Since e depends on r through B, the set grows with r.

**Clause (ii).** Take B = T(g, ⌊1/ε⌋), independent of the degree. The inequality holds for every P ∉ Δ.exceptional(max(G g, B)), with err = 2^B(B + W)·(log 2[F:Q])^B·(1 + logRoot F). The second half of `vojtaBothDegrees` has the same shape, with a non-explicit Z and a constant C.

## 2. Consistency with Levin

Levin (arXiv 1011.6561), Theorem 6 and Corollary 10. Let X be a semistable elliptic surface with a section and N singular fibres, and let D be the sum of the fibres. Integral points on curves C_m ⊂ [m]^{-1}(σ) satisfy

m_D + h_K − ε h_A = (N + χ − 2 − ε)·h_F + O(1), while d(P) ≤ (N−2)·h_F + O(1).

So any version uniform in the degree needs coefficient f(2) ≥ 1 + χ/(N−2). Shioda's surfaces with N = 2χ + 2 make this 3/2. Theorem 11 gives the same with D = 0.

**Clause (i).** Each curve C_m carries points of degree ≤ r(C_m), and r(C_m) grows with m. Levin's conclusion is exactly that C_m ⊂ Z_{r(C_m)}. Clause (i) allows this, because its exceptional set grows with r: for fixed r, the C_m with r(C_m) ≤ r are finitely many, and each lies in some hypersurface of bounded size. No contradiction.

**Clause (ii).** The coefficient of logRoot F is c(n) = 2^B(B + W)(log 2n)^B with B ≥ 1. Then c(n) ≥ 2(log 2)·1 > 3/2. With coefficient c(n) ≥ 3/2, Levin's points satisfy the inequality: (N+χ−2)/(N−2) = 3/2 on Shioda surfaces, and on non-Shioda surfaces the ratio is smaller. The ε h_A slack absorbs the rest. No contradiction.

Conversely, Corollary 10 shows that clause (ii) with multiplier < 3/2 is false. So its weakening is necessary in kind. ∎

## 3. Curves: uniform explicit Mordell

Let C/k be a smooth projective curve of genus g ≥ 2. Take D = 0, which is a normal-crossings divisor: its equation is 1, the empty product. Take A = K, which is big for g ≥ 2.

Fix Data Δ of size g_Δ. These Data exist by the first conjunct of `VojtaExplicitWith`, and a search finds them. Clause (i) gives, for P ∉ E:

h_K(P) ≤ ε·h_K(P) + logRoot F + B + weilTerm, so (1−ε)·h_K(P) ≤ logRoot F + B + (8+ε)·log N + 2 log 2.

**The set E on a curve.** Here dim C = 1 and τ = t is one function. The set {x : H(t) is not a unit at x} consists of the poles of t together with the points where t(x) is a root of some bounded H. Such t(x) is algebraic of degree ≤ e over Q with height ≤ e log 2 + log(e+1) (Mahler's measure bound). So these points have explicitly bounded degree and height.

The supports of K and A, the zeros of σ₀ and the uncovered points are finitely many explicit points. They are computed from the Data, as the zeros and poles of functions of bounded size in t, and the same bound applies.

So E is a finite set of points of explicitly bounded height and degree, and it can be enumerated.

**The modulus N.** It exists by the clause, given Weil functions. For the standard Weil functions l_w = −log|f_i|_w on the charts, it can be computed by explicit comparison of local heights; this is not written out here (see the weakest step).

**Conclusion.** For every F with [F:k] ≤ r, C(F) lies in E ∪ {h_K ≤ (logRoot F + B + W)/(1−ε)}. This is a finite set computable from F, by Northcott with an explicit count over F. On the normalised height ĥ = h_K/(2g−2) the bound is (1+O(ε))·logRoot F/(2g−2) + C_{ε,r}. ∎

## 4. Smooth plane curves: points of degree e < (δ−1)/2

Let C ⊂ P²_k be smooth of degree δ ≥ 4. By adjunction K_C = (δ−3)H|_C. So h_K = (δ−3)·h_H + O(1), with a computable O(1): the relation is a linear equivalence, using a fixed adjoint form.

Let P ∈ C have degree e over k, with conjugates P_1, …, P_e. Fix the points q_j = (1 : j : j²) for j = 0, …, e(e−1). They lie on a conic Q₀ ⊄ C; if Q₀ ⊂ C, replace it by another explicit conic. A line meets Q₀ in at most 2 points. The lines P_aP_b number at most e(e−1)/2. So some q_j lies on no such line and not on C. (If q_j ∈ C, the 'not on C' condition removes at most 2δ further points, so take j up to e(e−1) + 2δ.)

Projection from q_j is a morphism φ: C → P¹ of degree δ with φ^*O(1) = H|_C. It sends the P_a to distinct values, so α = φ(P) generates k(P), and h(α) ≤ h_H(P) + 2h(q_j) + log 3.

Silverman (Duke 1984), for F = k(α) with [F:k] = e:

logRoot F ≤ logRoot k + (2e−2)·h(α) + log e.

Insert this into §3 with ε small:

(1−ε)(δ−3)·h_H(P) − c₁ ≤ logRoot k + (2e−2)·(h_H(P) + c₂) + log e + B + W.

When (1−ε)(δ−3) > 2e−2, which is possible with some ε > 0 exactly when 2e < δ − 1, this bounds h_H(P) explicitly. Points of E are bounded by §3. So the points of degree e are finitely many and computable. ∎

**Comparison.** Debarre–Klassen (1994): a smooth plane curve of degree δ ≥ 7 has finitely many points of degree ≤ δ−2. That result is unconditional but ineffective. The range here, e ≤ (δ−2)/2, is about half of theirs, and it is effective.

## 5. H10 over number fields uniformly in K

Let f ∈ k[x,y] define a curve whose smooth projective model C has genus g ≥ 2. The model and the Data are computable from f. By §3, for every K ⊇ k with [K:k] ≤ r, the affine solutions in K² are points of C(K) away from finitely many points at infinity and singular points. They have h ≤ (1+O(ε))·logRoot K/(2g−2) + C(f, r, ε) up to the comparison constant between h_K and the coordinate height. That constant is computable via an effective divisor relation, using the √h-free comparison available after replacing K by a multiple linearly equivalent to an effective combination. So the solution set is computable uniformly in (f, K).

**Comparison with EffectiveMordell.lean.** Its bound is (15δd)^{2·10⁹d}(1 + H + log|D_K|) + …, with d = [K:Q]. Here log|D_K| = d·logRoot K. So the announced Mordell bound is linear in log|D_K|. Clause (i) is linear in logRoot K, which saves a factor of d, with coefficient ~1/(2g−2) in place of a tower in d. The coefficient is optimal in shape: on P¹ with three points, abc with discriminant shows logRoot cannot be removed. ∎

## 6. The Masser question (resolved: no contradiction)

Zhang (arXiv 2206.09725, §2.2) writes that Vojta's 1998 Conjecture 2.3, with N^{(1)} and coefficient 1 on d(P) for [k(P):k] ≤ r, "was shown to be false by Masser [Mas02]". We have now read Masser, *On abc and discriminants*, Proc. AMS 130 (2002) 3141–3150. His paper does not refute clause (i).

**What Masser proves.** Let H_K = ∏_v max(|a|_v,|b|_v,|c|_v), let D_K = |disc K|, and let S'_K be his *ramified support* ∏ (NP)^{e(P)} over the primes where a, b, c do not all have the same valuation. (The unramified "Elkies support" S_K satisfies S_K ≤ S'_K ≤ D_K S_K, his (1.12).) His Theorem says: for every n ≥ 2, every κ ≥ 1, every μ < 1/(n+1) and every C, some field K of degree n contains a + b + c = 0 with

  H_K > C · D_K · ψ_μ(D_K) · S'_K^κ,  ψ_μ(x) = exp{(log x)^μ / log log x}.

So the discriminant cannot enter with exponent exactly 1, even next to an arbitrary power of the support. In the same paper he states explicitly (after the Theorem) that the conjecture

  (1.17) H_K ≤ C(δ) · (D_K S'_K)^δ

"is not yet disproved for any fixed δ > 1".

**What clause (i) says in this case.** Take k = Q, S = {∞}, X = P¹, D = [0] + [1] + [∞], A = O(1). Then K_X + D ≅ O(1), so h_K + h_D = h, and for a point P of degree n ≤ r with F = Q(P) the Lean `Inequality` reads

  (1 − ε)·h(P) ≤ N^{(1)}(D, P) + logRoot F + C.

Here h = (log H_K)/n, the Lean truncated count at the places of F is (log S_K)/n with S_K the Elkies support, and logRoot F = (log D_K)/n. Multiplying by n,

  H_K ≤ C' · (D_K S_K)^{1/(1−ε)}.

The coefficient 1 sits on the discriminant term, but ε multiplies the **whole height**. After exponentiation this is an exponent δ = 1/(1−ε) > 1 on D_K S_K, which is exactly the shape Masser leaves open. (Since S_K ≤ S'_K, the clause implies (1.17); it is stronger, but not refuted either; see below.)

**Why the counterexample is absorbed.** In Masser's construction (his §3), log H_K = n(n−1)f·log ũ + O(1). The support is tiny: S'_K ≤ exp(nθ(y)) with y a small power of log x, and so is S_K. The gain over D_K comes only from 2-adic cancellation, H_K/D_K ≳ 2^d with 2^d ≈ Ψ_q(x, y). Smooth-number counts with y ≤ log x give log Ψ_q(x, y) = o(log x). So the total excess log H_K − log(D_K S_K) is o(log H_K). This is consistent with Masser recording only the factor ψ_μ, which is subpolynomial in D_K. For each fixed ε > 0 the term ε·log H_K eventually dominates the excess, so the counterexample points satisfy clause (i) up to the constant C (and finitely many exceptions are allowed by C anyway).

**Conclusion.**
- Masser refutes the δ = 1 form (ε on the support only, not on the discriminant) and the discriminant-free "absolute" form (1.5). Neither is clause (i).
- Clause (i) of `VojtaConjecture.lean`, which is Vojta's Conjecture 2.3 with ε·h_A, is not contradicted by Masser (2002). Vojta's own later survey (CIME notes, Conjecture 24.3) still states this conjecture as open, and as proved over function fields for curves.
- Zhang's sentence is an overstatement: it applies to the exponent-1 variant, not to Conjecture 2.3 as stated with ε·h_A.
- The same holds for `AbcInequalityFields.SharpInequalityAt d ε C`, h ≤ (1+ε)(rad + logRoot) + C: for each fixed degree d this is (1.17) with δ = 1 + ε, which Masser leaves open.

Results 3–5 stand, conditional on clause (i) as before. Status: RESOLVED (no contradiction).
