# Magic squares of squares: proofs

Inputs used as theorems:

- the uniform Bombieri–Lang statement of Alpöge et al. (Dec 2026), conjunct `Lang`, through the **gap lemma** (Lemma 1 of the package RationalDistancePointsFromFourCentresAreUniformlyFewOrFillACurveFamily);
- uniform torsion of Alpöge et al. (Dec 2026, statement 32), and Mazur's theorem for K = ℚ;
- Faltings' theorem.

## 1. The surface

By Lucas (1891), every 3×3 magic square over a field K of characteristic 0 has the form

| c − b | c + a + b | c − a |
|---|---|---|
| c − a + b | c | c + a − b |
| c + a | c − a − b | c + b |

with (a, b, c) ∈ K³. Its entries are the values of the nine linear forms

  L₀ = c, L₁ = c + a, L₂ = c − a, L₃ = c + b, L₄ = c − b, L₅ = c + a + b, L₆ = c − a − b, L₇ = c + a − b, L₈ = c − a + b.

A magic square of squares is a point where every L_i(a, b, c) is a square. Let V ⊂ P⁸ be the surface {z_i² = L_i(a, b, c)}. Concretely, V is cut out by the six quadrics expressing the six linear relations among z₀², …, z₈². Let π : V → P², z ↦ (a : b : c), be the map that recovers (a, b, c) linearly from the z_i². Then π is finite of degree 2⁸ (Galois group (Z/2)⁸ of sign changes modulo ±1), and it is branched along the nine lines ℓ_i = {L_i = 0}.

**Lemma 1.1 (the arrangement).** The nine lines are pairwise distinct. Their 36 pairwise intersections consist of exactly 8 triple points

  (0:1:0), (1:0:0), (1:−1:0), (1:1:0), (1:0:1), (1:0:−1), (0:1:1), (0:1:−1)

and 12 double points. No point lies on four of the lines.

*Proof.* At c = 0 a point lies on ℓ₀ and on ℓ_{2k−1}, ℓ_{2k} exactly when the corresponding form in a, b vanishes. This gives the four triple points with c = 0. At c = 1 the eight remaining lines are a = ±1, b = ±1, a + b = ±1, a − b = ±1, and each pair can contribute at most one line through a point. Four at once would need a, b ∈ {±1} and a ± b ∈ {±1}, which is impossible. Three at once forces (a, b) ∈ {(±1, 0), (0, ±1)}. This is the hand computation. A direct enumeration (a few lines of C++ over the 36 cross products) gives 20 distinct intersection points, 8 of them triple. ∎

**Lemma 1.2.** V is a normal complete intersection of six quadrics in P⁸. Its singular locus is exactly 256 ordinary double points (A₁), namely 32 over each triple point. ω_V = O_V(3) is ample. The minimal resolution Ṽ has K_Ṽ = (pullback of K_V), with K_Ṽ² = 9·2⁶ = 576 > 0, so Ṽ is a surface of general type. V is irreducible.

*Proof.* V has dimension 2 because π is finite. At a point whose image lies on at most two lines, the local equations z_i² = L_i with those (independent) L_i as local coordinates on P² are smooth. Over a triple point, the three vanishing forms span a 2-dimensional space with one relation αL_i + βL_j + γL_k = 0, where α, β, γ ≠ 0 because any two of the lines are distinct. Locally V is then {αz_i² + βz_j² + γz_k² = 0} × (étale), an A₁ point. The fibre over a triple point has 2⁶ choices of the remaining six nonzero coordinates, divided by the global sign, which gives 32 points. Isolated singularities on a complete intersection give normality (Serre's criterion). Adjunction gives ω_V = O(6·2 − 9) = O(3). A₁ points are crepant, so K_Ṽ is the pullback of an ample class, nef and big with K² = 9 deg V = 9·64. Irreducibility follows because for any nonempty set I of indices with I ∌ 0, the product Π_{i∈I} L_i/L₀ is not a square in C(P²) (the lines are distinct). So C(P²)(√(L_i/L₀) : i ≥ 1) has degree 2⁸ = deg π, and the open part where π is étale is irreducible and dense. ∎

*Known.* Lemma 1.2 agrees with Auel–Singer (arXiv 2609.09351, Lemma 1.1 and Theorem 2) and with Bruin–Thomas–Várilly-Alvarado (arXiv 1912.08908, §1.4: 256 A₁ points). Those authors also prove that V is **algebraically quasi-hyperbolic**, meaning it contains only finitely many curves of geometric genus 0 or 1 (Theorem 1.5 there). They note that an explicit list of these curves is out of reach of current computation.

## 2. Curves of genus ≤ 1 lying over lines

**Lemma 2.1 (genus over a line).** Let ℓ ⊂ P² be a line and let m be the number of distinct points of ℓ ∩ ∪ℓ_i. If ℓ ∉ {ℓ_i}, then every component of π⁻¹(ℓ) has normalization of geometric genus g with 2g − 2 = 2^{m−2}(m − 4). If ℓ = ℓ_k, the same formula holds with m counted for the other eight lines.

*Proof.* Take ℓ ∉ {ℓ_i}. The function field of a component is C(ℓ)(√f_i), where f_i = (L_i/L₀)|_ℓ. Here div f_i ≡ [p_i] + [p₀] mod 2, where p_i = ℓ ∩ ℓ_i. In C(ℓ)*/C(ℓ)*², with ℓ ≅ P¹ and all constants squares, a class is determined by its divisor mod 2, which has even degree. The classes [p] + [p₀], p ∈ S = ℓ ∩ ∪ℓ_i, span the even-weight subspace of F₂^S, of dimension m − 1. So the component is a Galois (Z/2)^{m−1}-cover of P¹ branched at every point of S, with inertia of order 2. Riemann–Hurwitz gives 2g − 2 = −2·2^{m−1} + m·2^{m−2}. For ℓ = ℓ_k, a component lies in {z_k = 0}. It is the cover by the remaining eight square roots, and the same computation applies to those eight lines. ∎

So the genus is ≤ 1 iff m ≤ 4, with genus 0 for m = 3 and genus 1 for m = 4.

**Theorem 2.2 (lines).** The irreducible curves of geometric genus ≤ 1 on V whose image under π is a line are exactly the components over the three lines

  a = 0 (m = 3, genus 0),  b = 0 (m = 3, genus 0),  c = 0 = ℓ₀ (m = 4, genus 1).

That is 64 + 64 rational curves and 16 elliptic curves.

*Proof.* Take ℓ ∉ {ℓ_i} with m ≤ 4. The nine lines meet ℓ in ≤ 4 points, each lying on at most 3 lines (Lemma 1.1). So the multiplicities form one of (3,3,3), (3,3,2,1), (3,2,2,2), and ℓ passes through at least two points of the arrangement where ≥ 2 lines meet. A direct enumeration over all lines through two of the 20 intersection points (69 lines) gives, apart from the nine ℓ_i, exactly a = 0 and b = 0, each with m = 3. For the branch lines, the enumeration gives m = 4 for ℓ₀ and m ∈ {5, 6} for ℓ₁, …, ℓ₈ (genus 5 or 17). Component counts: a generic fibre of π over ℓ has 2⁸ points (2⁹ sign choices modulo the global sign), and each component has degree 2^{m−1} over ℓ. That gives 2⁸/4 = 64 components for m = 3. Over ℓ₀ the fibre has 2⁷ points (z₀ = 0), and each component has degree 2³, giving 16. ∎

*Consistency with the literature.* Auel–Singer find 64 + 64 rational curves realizing magic squares of squares with 3 distinct entries. These are our 64 + 64 over a = 0 and b = 0 (their Z₃ has 128 components). They also find that the section by z₀ = 0 (magic sum 0) is a union of 16 elliptic curves isomorphic to y² = x³ − x, which are our 16 curves over c = 0. Their genus 5 and genus 49 curves over the lines a = ±b and b = ±2a, a = ±2b match Lemma 2.1 with m = 5 and m = 7 (enumeration: m = 5 for a = ±b, m = 7 for the other four), including the component counts 2⁸/2⁴ = 16 per line (their Z₅: 32) and 2⁸/2⁶ = 4 per line (their Z₇: 16). So the lines classification of Theorem 2.2 refines what was known: no **other** line of P² carries a curve of genus ≤ 1 of V.

## 3. Degenerate and real loci

A Lucas square has two equal entries iff (a, b) lies on one of the 8 lines through (0:0:1):

  a = 0, b = 0, a = ±b, b = ±2a, a = ±2b.

Let D ⊂ V be the preimage of these lines. A K-point of V outside D gives a magic square of squares with pairwise distinct entries, and conversely after scaling. Over the six lines a = ±b, b = ±2a, a = ±2b, Lemma 2.1 gives m = 5 or 7, hence genus 5 or 49, so finitely many points by Faltings.

**Lemma 3.1.** If K has a real embedding, then V(K) ⊂ {z₀ ≠ 0}.

*Proof.* If z₀ = 0 then c = 0, and z₁² = a, z₂² = −a give z₁² + z₂² = 0, so a = 0 in a real field. Likewise b = 0, and then every z_i = 0. ∎

So for real K a magic square of squares has nonzero centre, and z₀ = 1 is an affine chart containing all K-points. Write X = V ∩ {z₀ = 1} ⊂ C⁸ (coordinates z₁, …, z₈). X is cut out by six polynomials of degree 2, it is irreducible, and it is of general type (birational to V). So the gap lemma applies with N = 8 and σ = max(8, [K:ℚ]).

## 4. Main theorem

Let 𝔐(K) denote the set of 3×3 magic squares with pairwise distinct entries, all of which are nonzero squares in K, taken up to multiplication by K*². Each element corresponds to exactly 2⁸ points of X(K) ∖ D (sign changes of z₁, …, z₈).

**Theorem 4.1.** Let K be a number field with a real embedding, σ = max(8, [K:ℚ]), B = ack(23, σ + 1), and T_K = the uniform torsion bound for elliptic curves over K (T_ℚ = 16). Then:

(a) X(K) ⊂ F ∪ Z₁(K) ∪ … ∪ Z_n(K) with #F + n ≤ B, where each Z_j is an irreducible curve of geometric genus ≤ 1 cut out in degree ≤ B.

(b) Either #𝔐(K) ≤ 2⁻⁸·B·(T_K + B¹⁶ + 1), or some Z_j ⊄ D is defined over K and has infinitely many K-points. Its normalization is then P¹_K or an elliptic curve of positive rank over K.

(c) In the second case, π(Z_j) is an irreducible plane curve of degree ≥ 2. It is not a line.

(d) If no Z_j ⊄ D is a curve of genus 0 with infinitely many K-points, then the number of elements of 𝔐(K) of height ≤ T is O((log T)^{ρ/2}), where ρ is the maximal Mordell–Weil rank over K of the genus-1 curves Z_j ⊄ D.

*Proof.* (a) is the gap lemma (a) for X. For (b): the points of F contribute ≤ B. A curve Z_j ⊂ D contributes no points outside D. Suppose Z_j ⊄ D and Z_j(K) is finite. Then the case analysis in the gap lemma's proof applies (not defined over K: ≤ B^{N+1}; genus 0 with Z̃_j(K) = ∅: ≤ B^{2N}; genus 1, finite: ≤ T_K + B^{2N}), so #Z_j(K) ≤ T_K + B^{16}. Summing gives #(X(K) ∖ D) ≤ B(T_K + B¹⁶ + 1). Otherwise some Z_j ⊄ D has Z_j(K) infinite, and gap lemma (c) gives its type. (c): π(Z_j) is a curve, because π is finite. If it were a line, Theorem 2.2 would force it to be a = 0, b = 0 or c = 0. The first two lie in D, and the third is excluded by Lemma 3.1. (d) is gap lemma (d), restricted to X ∖ D, plus the factor 2⁸. ∎

**Corollary 4.2 (finiteness and definability).** For K = ℚ (more generally, real K), 𝔐(K) is infinite iff it has more than 2⁻⁸B(T_K + B¹⁶ + 1) elements, a Σ⁰₁ statement. 𝔐(ℚ) is nonempty iff a finite search succeeds or one of the at most finitely many curves of genus ≤ 1 on V (Bruin–Thomas–Várilly-Alvarado), none of which lies over a line except a = 0, b = 0, c = 0, carries a nondegenerate rational point.

## 5. What is still missing

The list asks whether 𝔐(ℚ) is nonempty. Theorem 4.1 does not decide this. Three ingredients are missing:

1. the explicit list of curves of genus ≤ 1 on V lying over plane curves of degree ≥ 2 (this is the analogue of Stoll–Testa's Question 7.5 for the cuboid; Bruin–Thomas–Várilly-Alvarado prove the list is finite but could not compute it);
2. the Mordell–Weil ranks of the genus-1 curves on that list;
3. an explicit height bound for points of V(ℚ) off those curves, which none of the 41 statements gives in a computable form (statement 27 bounds heights off an exceptional set that is not explicit).

With 1 and 2 in hand, (b) turns "infinitely many" into a finite list of rank questions. With 3 as well, existence becomes a finite search.

## 6. Self-check

- Gap lemma hypotheses: X ⊂ C⁸ is cut out in degree 2, N = 8 ≤ σ, [K:ℚ] ≤ σ, and X is irreducible of general type (Lemma 1.2; general type is a birational property of the resolution).
- The enumeration in Theorem 2.2 is exhaustive. A line with m ≤ 4 not in the arrangement must contain two points of multiplicity ≥ 2, and all such points are among the 20 intersection points. The program prints the triple points, lines with m ≤ 4, and the count 69.
- Weakest step: we use Lemma 2.1 for components over lines that pass through triple points, where V is singular. The genus computed is that of the normalization, which is what the gap lemma uses.
