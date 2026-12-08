# Effective Orbifold Mordell and integral points on non-special surfaces, under the announced abc over number fields

Written proof, not independently audited. Conditional results depend on statements announced without proof (L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz).

## 0. Inputs

### 0.1 Announced statements, read literally

**AbcInequalityFields.lean.** For a number field F of degree d and x ∈ F ∖ {0, 1}:
- `absoluteLogHeight x` = h(x), the absolute logarithmic Weil height;
- `logarithmicRadical x` = rad(x) = (1/d) Σ log N𝔭, the sum over the finite primes 𝔭 of O_F with v_𝔭(x) ≠ 0 or v_𝔭(x − 1) ≠ 0. Each prime counts once; poles of x are included.

`SharpInequalityAt d ε C` asserts, for every F of degree d and every x ∈ F ∖ {0, 1}:

  h(x) ≤ (1 + ε) · (rad(x) + log|disc F| / d) + C.

The conjunct `SharpInequalityFixedDegree` asserts `SharpInequalityAt d (1/(n+1)) C(d, n)` for all d, n, with

  C(d, n) = 2^(2^((d+3)!^160 · (n+2)^2)).

(`SharpInequalityAllDegrees` gives a larger explicit constant.) All we use is: **for each d and each ε of the form 1/(n+1) there is an explicit, computable C.** We only ever apply the inequality inside one fixed field. Uniformity in F is not used.

**EffectiveMordell.lean / `Plane`** (read as in the package TwoUnknownEquationsAndMordellWeilRanks §0): an explicit height bound, uniform over number fields, for every K-point of an absolutely irreducible plane curve of geometric genus ≥ 2. It is used only for fibres of genus ≥ 2.

**BombieriLangHeights.lean / `LogarithmicHeights.Special`**: used only through the package PointsOffSpecialSubvarietiesDecidable (Theorem 3 there), in §5.

### 0.2 Definitions (Campana; we follow Bartsch–Javanpeykar, arXiv 2603.28745, Def. 1.2–1.5)

Let U be a smooth quasi-projective variety over a number field K, and f : U → B̄ a dominant morphism to a smooth projective curve with geometrically connected generic fibre.

- **Multiplicity of a fibre.** For a closed point b ∈ B̄, write the divisor f*(b) = Σ a_i F_i, with F_i the irreducible components of f⁻¹(b) in U. Over a curve every component maps onto b, so there is no exceptional part. Set m_b = min a_i (the inf-multiplicity), and m_b = ∞ if f⁻¹(b) = ∅.
- **Orbifold base.** Δ_f = Σ_b (1 − 1/m_b) b (coefficient 1 where m_b = ∞). Only finitely many b have m_b ≠ 1.
- **General type.** (B̄, Δ_f) is of general type when 2g(B̄) − 2 + deg Δ_f > 0, with deg of a closed point = its residue degree.
- **Campana points.** For a C-pair (B̄, Δ), a finite set S of places, and a model ℬ over O_{K,S}: P ∈ B̄(K) is a (Δ, S)-Campana point if, for every prime 𝔭 ∉ S and every b with m_b ≥ 2:
  - if m_b = ∞, P does not reduce to b̄ mod 𝔭;
  - if m_b < ∞ and P reduces to b̄ mod 𝔭, then the intersection multiplicity (P · b̄)_𝔭 is ≥ m_b.
- **Special (for surfaces).** A smooth quasi-projective surface U over K̄ is *special* if no dominant rational map of general type goes from U to a positive-dimensional variety. For a surface the target is a curve (a fibration with GT orbifold base) or a surface. In the latter case U is of log general type (orbifold ramification formula, Campana 2011; cited).
  - So **U is non-special iff U is of log general type or U has a fibration onto a curve with GT orbifold base.** This equivalence is cited, not re-proved.

## 1. Effective Orbifold Mordell (CONDITIONAL on AbcInequalityFields)

**Theorem 1.** CONDITIONAL on AbcInequalityFields.lean (`SharpInequalityAt [K:Q]` with explicit C). Let:
- K be a number field and B̄/K a smooth projective curve of genus g;
- Δ = Σ (1 − 1/m_b) b, with m_b ∈ Z_{≥2} ∪ {∞}, and 2g − 2 + deg Δ > 0;
- S a finite set of places and ℬ a model of B̄ over O_{K,S}.

Then the set of (Δ, S)-Campana points is finite. An explicit upper bound for their heights is computable from (B̄, Δ, S, ℬ), so the set itself is computable.

*Status.* The qualitative statement "abc over number fields ⇒ Orbifold Mordell" is KNOWN-IMPLICATION: Smeets 2017, Thm 5.3, building on Elkies (abc ⇒ Mordell) and Campana 2005, Rem. 4.8 (as cited in Bartsch–Javanpeykar, §1.6). What is added here is that the announced inequality has explicit constants. We check that every step of the argument is effective.

*Proof.*

**Step 1 (Belyi).** Let Σ be the finite set of closed points of B̄ with m_b ≥ 2.
- Compute a non-constant β ∈ K(B̄) with Σ ⊆ β⁻¹{0, 1, ∞}, unramified outside {0, 1, ∞}. Belyi's construction is explicit:
  - take any non-constant function;
  - replace it by the product of the minimal polynomials over Q of the images of Σ and of the branch values, so that all branch values become rational;
  - then compose with Belyi polynomials x^a (1 − x)^b (suitably scaled) until the branch values are ⊆ {0, 1, ∞}.
- Each step is a finite computation over K.
- Let D = deg β, and let Q run over the finite set β⁻¹{0, 1, ∞} with ramification indices e_Q. Since β is unramified outside {0, 1, ∞}, Riemann–Hurwitz gives

  #β⁻¹{0, 1, ∞} = D + 2 − 2g.  (1)

**Step 2 (good primes).**
- Enlarge S to a finite computable S' such that, over O_{K,S'}:
  - the model ℬ is smooth;
  - β extends to a finite morphism ℬ → P¹ that is étale outside the closures of β⁻¹{0, 1, ∞};
  - the closures of the points Q are pairwise disjoint;
  - the local parameters t_Q at Q extend to local parameters along the closures of the Q.
- For 𝔭 ∉ S' and P ∈ B̄(K):
  - if β(P) ≡ 0 (resp. 1, ∞) mod 𝔭, then P reduces to exactly one Q over 0 (resp. 1, ∞);
  - and v_𝔭(β(P)) (resp. v_𝔭(β(P) − 1), v_𝔭(1/β(P))) equals e_Q · (P · Q̄)_𝔭.

**Step 3 (truncated counting).**
- For 𝔭 ∉ S', the prime 𝔭 enters rad(β(P)) exactly when P reduces to some Q. So

  rad(β(P)) ≤ s' + Σ_Q N¹_Q(P),  with N¹_Q(P) = (1/[K:Q]) Σ_{𝔭 ∉ S', (P·Q̄)_𝔭 > 0} log N𝔭,

  where s' = (1/[K:Q]) Σ_{𝔭 ∈ S'} log N𝔭.
- Let N_Q(P) = (1/[K:Q]) Σ_{𝔭 ∉ S'} (P · Q̄)_𝔭 log N𝔭.
  - If P is a Campana point and Q ∈ Σ, then N¹_Q ≤ (1/m_Q) N_Q. For m_Q = ∞ this gives N¹_Q = 0.
  - For Q ∉ Σ, N¹_Q ≤ N_Q.

**Step 4 (heights).**
- Fix the degree-one height H(P) := h(β(P)) / D. For each Q, write h_Q for a Weil height attached to the degree-one divisor class [Q]/deg Q.
- The counting function satisfies N_Q(P) ≤ deg Q · h_Q(P) + c_Q. Here c_Q is computable from explicit local heights; Step 2 has made them non-negative at 𝔭 ∉ S'.
- Divisors of the same degree have heights differing by O(√H) on genus ≥ 1 and by O(1) on genus 0, with explicit constants (effective height machine; see Bombieri–Gubler, Ch. 2 and 9). So

  N_Q(P) ≤ deg Q · H + c₁ √H + c₂  (computable c₁, c₂; c₁ = 0 if g = 0).

**Step 5 (abc).**
- Apply `SharpInequalityAt [K:Q] ε C` to x = β(P), excluding the finitely many P with β(P) ∈ {0, 1, ∞}:

  D·H ≤ (1 + ε) ( s' + Σ_Q (1/m_Q) deg Q · H + c₃ √H + c₄ + log|disc K| / [K:Q] ) + C.

- By (1), counting closed points with their degrees,

  Σ_Q (1/m_Q) deg Q = (D + 2 − 2g) − Σ_{Q∈Σ} (1 − 1/m_Q) deg Q = D − (2g − 2 + deg Δ).

- Write δ := 2g − 2 + deg Δ > 0. Then

  [δ − ε(D − δ)] H ≤ (1 + ε)(c₃ √H + c₄ + s' + log|disc K|/[K:Q]) + C.

- Choose n with ε = 1/(n+1) < δ / (2D). The bracket is ≥ δ/2 > 0. Solving the quadratic inequality in √H gives an explicit H₀ with H ≤ H₀.

**Step 6 (enumeration).**
- Points of B̄(K) with H ≤ H₀ form a finite, computable set (Northcott, effective).
- For each one, check the Campana condition: factor the finitely many relevant values at the primes ∉ S'.
- The finitely many P with β(P) ∈ {0, 1, ∞} lie in Σ or in β⁻¹ of the three values. Test them directly. □

**Remark 1.1 (no Belyi needed when Σ ∪ {∞} has three points on P¹).** If B̄ = P¹ and Δ is supported on three K-rational points, a Möbius map sends them to 0, 1, ∞ with D = 1. Step 5 then reads H ≤ (1 + ε)(Σ (1/m_i) H + O(1)), with Σ 1/m_i < 1. The explicit computations in §4 and in the companion package PowerfulPolynomialValuesDecidabilityBoundary are of this kind.

**Remark 1.2 (via the announced Vojta inequality).** VojtaConjecture.lean (`vojtaExplicit`) asserts a truncated Vojta inequality:
- h_K + h_D ≤ N^{(1)}_D + ε h_A + error, with counting truncated at level one (`truncatedCount` uses min(λ_w, log N w));
- for normal crossings D on smooth complete V;
- outside an explicit proper closed subset (zeros of bounded-size polynomials in a chart).

On a curve it gives Theorem 1 directly, without Belyi, since Campana points satisfy N^{(1)}_{D_i} ≤ (1/m_i) N_{D_i}. In higher dimension it gives the orbifold Lang statement on (X, Δ) with K_X + Δ big, outside that explicit closed subset. We do not use it below (see §6.3).

## 2. Integral points over a GT orbifold base lie on finitely many computable fibres

**Theorem 2.** CONDITIONAL on AbcInequalityFields. Let U ⊂ A^M_K be smooth (any dimension), 𝒰 its closure in A^M over O_{K,S}, and f : U → B̄ a dominant morphism given by explicit equations, with geometrically connected generic fibre and (B̄, Δ_f) of general type. Then there is a finite computable set T ⊂ B̄(K) with

  U(O_{K,S}) ⊆ f⁻¹(T).

(If U is singular, apply the theorem to the smooth locus; the singular locus has dimension < dim U and is treated separately.)

*Proof.*

1. **Computing Δ_f.**
   - The finitely many b with m_b ≠ 1 are found by computing the image f(U) (a constructible set) and the non-smooth locus of f, a closed set whose image in B̄ is finite.
   - Over each such b, the components and multiplicities a_i come from a primary decomposition of the ideal of f⁻¹(b).
   - Testing deg(K_B̄ + Δ_f) > 0 is then arithmetic.
2. **Spreading out.**
   - Choose S' ⊇ S, finite and computable, such that over O_{K,S'}:
     - 𝒰 is smooth;
     - f extends to 𝒰 → ℬ;
     - for each b with m_b ≥ 2 and finite, the divisor of t_b ∘ f near the closure of f⁻¹(b) is Σ a_i F̄_i (no vertical components);
     - for each b with m_b = ∞, the closure of f⁻¹(b) in 𝒰 is empty.
   - This uses generic flatness and generic smoothness, applied to finitely many explicit schemes.
3. **Campana condition.** Let P ∈ U(O_{K,S}), 𝔭 ∉ S', and suppose f(P) reduces to b̄ at 𝔭.
   - If m_b = ∞, this is impossible, because P extends to a section of 𝒰 and the fibre of 𝒰 over b̄ is empty.
   - If m_b < ∞, P reduces to a point x̄ of the special fibre of some F̄_i. Locally at x̄ (𝒰 is regular there), t_b ∘ f = u · Π g_i^{a_i} with u a unit. So

     v_𝔭(t_b(f(P))) = Σ a_i (P · F̄_i)_𝔭 ≥ m_b · Σ_i (P · F̄_i)_𝔭 ≥ m_b,

     since at least one (P · F̄_i)_𝔭 ≥ 1.
   - Hence f(P) is a (Δ_f, S')-Campana point.
4. **Conclusion.** Apply Theorem 1 with S'. T is the computed finite set. □

**Corollary 2.1 (H10 over O_{K,S} on such U reduces to finitely many fibres).** U(O_{K,S}) ≠ ∅ iff some fibre U_b, b ∈ T, has an O_{K,S}-point. The fibres are explicit affine varieties over K of dimension dim U − 1.

## 3. Surfaces: decidability with no oracle (integral) and modulo RANK (rational)

**Theorem 3 (integral points).** CONDITIONAL on AbcInequalityFields, and on EffectiveMordell `Plane` when some fibre over T has a component of geometric genus ≥ 2. For an affine surface U as in Theorem 2, U(O_{K,S}) ≠ ∅ is decidable uniformly in (U, f, K, S), with no oracle. The set U(O_{K,S}) is a finite union of explicitly described integral-point sets of affine curves.

*Proof.* By Theorem 2, only the fibres U_b, b ∈ T, matter. Each is an affine curve over K, with finitely many components. For each component C (normalisation C̃, n places at infinity, after removing the finitely many points over singularities, which are checked directly):

- **genus 0, n ≤ 2.** Decidable: Hasse–Minkowski, then norm-form / Pell-type equations with congruences. KNOWN.
- **genus 0, n ≥ 3, or genus 1, n ≥ 1.** Finite and effectively computable by Baker's method (Baker–Coates; Bilu). KNOWN.
- **genus ≥ 2.** The integral points are among the K-points of a plane model. These have explicitly bounded height by `Plane`, so they are computable.
- **genus 1, n = 0** (a complete curve) cannot be a component of a fibre of an affine U, since an affine variety contains no complete curve. **This is why no RANK oracle appears.** □

**Theorem 4 (rational points).** CONDITIONAL as Theorem 3. Let X be a smooth projective surface over K with a fibration f : X → B̄ whose orbifold base is of general type. Then X(K) ≠ ∅ is decidable relative to RANK(K), and X(K) is computable modulo Mordell–Weil generators. The fibres over T are complete curves:
- genus 0: Hasse–Minkowski;
- genus 1: G1(K) ≡_T RANK(K) (package TwoUnknownEquationsAndMordellWeilRanks, Result 3);
- genus ≥ 2: `Plane`. □

Mixed problems (rational points of X that are S-integral along a divisor 𝔅, plus finitely many local conditions; the LOGRAT format) are handled the same way. On the finitely many fibres they become CURVE instances in the sense of the package BilinearThreeLeftUnknownsUnderAnnouncedHeights, and CURVE ≤_T RANK(Q) there (Theorem 1, cond. `Plane`).

**Theorem 5 (the class is computably enumerable; search replaces the promise).**
- Enumerate all pairs (rational map U ⇢ P¹ of increasing degree, Stein factorisation).
- For each, compute Δ_f (proof of Theorem 2, step 1; after resolving the indeterminacy, which is a finite set of points of the surface) and test whether it is of general type.
- If U admits a fibration with GT orbifold base, the search finds one. The algorithm of Theorems 3 and 4 then runs on it.
- So the class 𝒩 of surfaces admitting such a fibration is c.e., and H10 restricted to 𝒩 is decidable (integral case) or ≤_T RANK (rational case), uniformly, with no promise. CONDITIONAL as Theorem 3.

## 4. Examples

**4.1 The Bartsch–Javanpeykar surface.** X = A² ∖ {x² y³ = 1} is weakly special but not special (Bartsch–Javanpeykar, Thm A). Its integral points are potentially dense iff Orbifold Mordell fails for (P¹, [0] + [∞] + ½[1]) (their Thm C).

**Corollary 4.1.** CONDITIONAL on AbcInequalityFields. For every number field K of degree d and every finite S, the O_{K,S}-points of X are:
- the two lines {x = 0} and {y = 0} (all their O_{K,S}-points);
- together with the points of the finitely many fibres x² y³ = u, where u runs over

  { u ∈ O_{K,S} ∖ {0, 1} : u − 1 ∈ O_{K,S}^×, v_𝔭(u) ∈ {0} ∪ [2, ∞) for all 𝔭 ∉ S }.

This set is finite, with explicit bound

  h(u) ≤ 6 ( s + log|disc K| / d ) + 4 C(d, 1),  s = (1/d) Σ_{𝔭∈S} log N𝔭.

*Proof.*
- **Description of the points.** For (x, y) ∈ X(O_{K,S}), put u = x² y³ ∈ O_{K,S}, so u − 1 is a unit. Either u = 0, giving the two lines (on which u − 1 = −1 is a unit), or v_𝔭(u) = 2v_𝔭(x) + 3v_𝔭(y) is 0 or ≥ 2 for 𝔭 ∉ S. If u = 1 then u − 1 = 0 is not a unit, so u ≠ 1.
- **The radical.** For such u ≠ 0, the primes counted in rad(u) outside S are those dividing u, each with v_𝔭(u) ≥ 2. The zeros of u contribute at most h(u) to (1/d) Σ v_𝔭(u) log N𝔭. So rad(u) ≤ s + h(u)/2.
- **abc.** `SharpInequalityAt d (1/2) C(d, 1)` gives h ≤ (3/2)(s + h/2 + log|disc K|/d) + C. That is, h/4 ≤ (3/2)(s + log|disc K|/d) + C.
- **The fibres.** Each fibre x² y³ = u (u ≠ 0) is a G_m-torsor. With w = xy, the point (x, y) = (w³/u, u/w²) satisfies x²y³ = u. Its O_{K,S}-points are the w ∈ K^× with w³/u, u/w² ∈ O_{K,S}, i.e. w² | u and u | w³. These form finitely many cosets of O_{K,S}^× acting by w ↦ λw, computable from the factorisation of u. □

So, conditionally, integral points on X are not dense for any (K, S), and they are computable. Together with Bartsch–Javanpeykar Thm A this is a weakly special surface without potential density (see §6).

**4.2 Generalised Fermat equations.** For A x^p + B y^q = C z^r with 1/p + 1/q + 1/r < 1, primitive solutions (x, y, z pairwise coprime, xyz ≠ 0) give Campana (indeed Darmon) points on (P¹, (1 − 1/p)[0] + (1 − 1/q)[1] + (1 − 1/r)[∞]) through u = A x^p / (C z^r), with 1 − u = B y^q / (C z^r), outside the primes dividing ABC. By Theorem 1 they are computable. KNOWN-IMPLICATION: Darmon–Granville 1995 obtain finiteness from Faltings, and note that effective Mordell would make it effective. Here the multiplicities are divisible, so `Plane` on Darmon–Granville covers also suffices.

**4.3 Elliptic surfaces with multiple fibres.** Let X → P¹ be an elliptic surface over K with multiple fibres of multiplicities m_1, …, m_k (all components of a multiple fibre have multiplicity m_i, type m_i I_n). Its orbifold base is (P¹, Σ (1 − 1/m_i)[b_i]). It is of general type iff Σ (1 − 1/m_i) > 2, for example five double fibres. Then X(K) ≠ ∅ is ≤_T RANK(K) by Theorem 4.
- Compare: κ(X) = 1 already when −1 + Σ(1 − 1/m_i) > 0 with χ(O_X) = 1 (canonical bundle formula). So the Dolgachev-type surfaces with multiplicities (2, 3) have κ = 1 but are special, and remain open.

**4.4 Isotrivial fibrations.** Let X = (E × B')/G, with G finite, acting freely on E by translations and faithfully on a curve B' of genus ≥ 2.
- The fibration X → B'/G has orbifold base the quotient orbifold B'/G, with Euler characteristic χ(B')/|G| < 0, so it is of general type.
- So X(K) is ≤_T RANK(K), and here the abc input can be replaced by `Plane`: the multiplicities |G_b| are divisible, so Campana points lift to K-points of finitely many twists of B' (Chevalley–Weil, effective).

**4.5 Powerful values.** x² y³ = F(t) over Z, see the companion package PowerfulPolynomialValuesDecidabilityBoundary.

## 5. The wall in dimension two

**Corollary 5.1.** CONDITIONAL on AbcInequalityFields, EffectiveMordell `Plane`, and BombieriLangHeights `LogarithmicHeights.Special`. Let U be a non-special smooth affine surface over K. Then U(O_{K,S}) ≠ ∅ is decidable:
- by Theorem 3 when U has a GT-orbifold fibration (found by the search of Theorem 5);
- by PointsOffSpecialSubvarietiesDecidable, Theorem 3, when U is of log general type.

The algorithm is uniform under the promise that U is non-special, provided the log-general-type case is recognised. It is fully uniform on the c.e. class 𝒩.

**Hence, conditionally on the announcement, every undecided affine surface is Campana-special.** By Campana's conjecture (special ⟺ potentially dense integral points; Bartsch–Javanpeykar Conj. 1.8), these would be exactly the surfaces with potentially dense integral points.

This strictly refines the round-one boundary. That boundary was "log Kodaira dimension ≤ 1" (PointsOffSpecialSubvarietiesDecidable, Cor. 3′). The newly decided surfaces have κ̄ ∈ {−∞, 1} and admit a GT-orbifold fibration:
- the Bartsch–Javanpeykar surface;
- A¹-bundles and G_m-bundles over GT orbifold curves;
- x² y³ = F(t) with F having at least three simple roots.

κ̄ = 0 surfaces are special (Campana 2004, Thm 5.1; log version Campana 2011), so log K3 and log Enriques surfaces stay on the far side of the wall.

**Corollary 5.2 (three unknowns over Z).** CONDITIONAL as 5.1. A single equation f(x, y, z) = 0 over Z whose surface (after resolution) has a component that is non-special is reduced, on that component, to finitely many curves. In particular H10 restricted to non-special surfaces in A³ is decidable. Every known open three-unknown problem lies on special surfaces:
- x³ + y³ + z³ = k: κ̄ = 0;
- Markoff-type surfaces: κ̄ = 0;
- quadrics: rational.

## 6. Reverse direction: what the project's objects and published theorems say about the announcement

1. **The announcement contradicts the Weakly Special Conjecture.**
   - Announced abc over number fields ⇒ Orbifold Mordell (Smeets).
   - Orbifold Mordell for (P¹, [0] + [∞] + ½[1]) ⇒ integral points on A² ∖ {x²y³ = 1} are not potentially dense (Bartsch–Javanpeykar, Thm C).
   - But that surface is weakly special (Thm A).
   - So, conditionally on AbcInequalityFields, Conjecture 1.7 of Bartsch–Javanpeykar (weakly special ⇒ potentially dense) is **false, already for surfaces**. The threefold counterexample of Bartsch–Campana–Javanpeykar–Wittenberg (arXiv 2410.06643) needs Orbifold Mordell for (P¹, ½ at five points), which is also supplied.
   - This is not a contradiction with any theorem: the Weakly Special Conjecture is a conjecture, and it is known to contradict abc (BCJW). The announcement thus sides with Campana's conjecture (Conj. 1.8) against the Weakly Special Conjecture. KNOWN-IMPLICATION chain; recorded as a consistency datum.
2. **No conflict with the project's undecidability results.**
   - Every universal construction (Pell tori, product systems, H_n, BLIN_r) lives on fibres containing special subvarieties of dimension ≥ 2 (tori, quadrics, log Calabi–Yau pieces).
   - Theorem 2 shows more: a universal family of the form U → B̄ (base a curve) cannot have a GT orbifold base. If it had one, its integral points would lie over finitely many base points, and H10 for the family would reduce to finitely many fibres.
   - For the project's one-parameter families (Pell families in a parameter, product × Pell with q = κ), the orbifold base is A¹ or G_m with no multiple fibres: not of general type. Consistent.
3. **Effectivity is genuinely new input.** Theorem 1 needs only one field at a time, and the constants of `SharpInequalityFixedDegree` suffice. Faltings' theorem alone gives the Darmon (divisible-multiplicity) cases, ineffectively. The inf-multiplicity cases (Bartsch–Javanpeykar surface, x²y³ = F(t)) were not known to be finite even qualitatively without abc.

## 7. Self-check (adversarial)

- *Quantifier order.* abc is applied in one fixed field K, for one fixed ε = 1/(n+1) chosen from the geometry (δ and D). C(d, n) is explicit. No uniformity in K is used.
- *Primes in S'.* The Campana condition is imposed only outside S'. Primes in S' are absorbed in s'. Enlarging S to S' only enlarges the point set, so finiteness for S' gives finiteness for S.
- *Inf versus gcd.* Step 3 of Theorem 2 needs only v ≥ min a_i. The gcd would be needed for Chevalley–Weil covers, which we never use in the abc route.
- *Points at the boundary.* m_b = ∞ also covers points b ∈ f(U) over which U has no fibre over the good locus. It does not cover points where the fibre is non-empty but meets the boundary. Those have finite multiplicity and are handled correctly.
- *Integral versus rational.* Theorem 3 (affine) uses that complete curves do not lie in affine varieties. Theorem 4 (projective) needs RANK for genus-1 fibres. Mixed problems need RANK only for complete genus-1 fibres disjoint from the integrality divisor.
- *Weakest steps.*
  1. The explicit O(√H) comparison of heights of divisors of equal degree on base curves of genus ≥ 1 (standard, but constants not written out). For genus-0 bases, which cover all examples in §4, the comparison is O(1) and elementary.
  2. The characterisation "non-special surface ⟺ log GT or GT-orbifold fibration", and "κ̄ = 0 ⇒ special" in the log setting: cited from Campana, not traced.

## References

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz (AbcInequalityFields.lean, EffectiveMordell.lean, BombieriLangHeights.lean, VojtaConjecture.lean).
F. Bartsch, A. Javanpeykar, *Weakly special varieties, Campana stacks, and remarks on Orbifold Mordell*, arXiv:2603.28745.
F. Bartsch, F. Campana, A. Javanpeykar, O. Wittenberg, *The Weakly Special Conjecture contradicts orbifold Mordell, and thus abc*, arXiv:2410.06643.
F. Campana, *Orbifolds, special varieties and classification theory*, Ann. Inst. Fourier 54 (2004); *Fibres multiples sur les surfaces*, Manuscripta Math. 117 (2005); *Orbifoldes géométriques spéciales et classification biméromorphe*, J. Inst. Math. Jussieu 10 (2011).
A. Smeets, *Insufficiency of the étale Brauer–Manin obstruction: towards a simply connected example*, Amer. J. Math. 139 (2017), Thm 5.3.
N. Elkies, *ABC implies Mordell*, IMRN 1991. G. V. Belyi (1979). H. Darmon, A. Granville, *On the equations z^m = F(x, y) and Ax^p + By^q = Cz^r*, Bull. LMS 1995.
A. Baker, J. Coates (1970); Yu. Bilu (1995). E. Bombieri, W. Gubler, *Heights in Diophantine Geometry*.
