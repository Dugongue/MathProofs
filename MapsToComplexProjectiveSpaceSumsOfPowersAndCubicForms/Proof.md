# Maps to CP^n: sums of powers, cubic forms, and closed-manifold NP-hardness in dimension 6

Status: written proof, not independently audited.

## 1. Degrees and homotopy classes of maps to CP^n

**Theorem 1 (classical; restated).** Let M be a closed oriented 2n-manifold. Then:
- f ↦ f*(u) is a bijection [M, CP^n] → H²(M; Z);
- deg f = ⟨x^n, [M]⟩, where x = f*(u).
Hence
D(M, CP^n) = { ⟨x^n, [M]⟩ : x ∈ H²(M; Z) },
and the number of homotopy classes of maps of degree d equals #{x ∈ H²(M) : ⟨x^n, [M]⟩ = d}.

Proof.
- CP^∞ = K(Z, 2), and CP^n → CP^∞ has homotopy fibre S^{2n+1}.
- Existence and uniqueness of compressions: the obstruction and difference groups are H^{k+1}(M; π_k S^{2n+1}) and H^k(M; π_k S^{2n+1}). They vanish, because π_k S^{2n+1} = 0 for k ≤ 2n and H^j(M) = 0 for j > 2n.
- The degree formula comes from ⟨u^n, [CP^n]⟩ = 1. ∎

(For n = 2 this is the starting point of the companion package on intersection forms. Duan and Wang treat maps between 2n-manifolds in general, in Non-zero degree maps between 2n-manifolds, Acta Math. Sinica 2004.)

## 2. Connected sums of CP^n: Waring problems

**Theorem 2.** D(#_k CP^n, CP^n) = W_n(k) := { x₁^n + … + x_k^n : x ∈ Z^k }. The number of homotopy classes of maps of degree d is the number of representations r_{k,n}(d).

Proof.
- H²(#_k CP^n) = Z^k with generators x_i.
- Products of classes coming from different summands vanish in positive degree below the top: they are supported in disjoint pieces. And x_i^n is the orientation class.
- Hence (Σ a_i x_i)^n = Σ a_i^n.
- Apply Theorem 1. ∎

This also follows from the connected-sum additivity D(#M_i, N) = Σ D(M_i, N) when π_{m−1}(N) = 0 (here π₅(CP³) = π₅(S⁷) = 0), as stated in the literature on mapping degree sets (Costoya, Muñoz, Viruel and coauthors), together with D(CP^n, CP^n) = {a^n}.

**Corollary 3 (the cubic table, n = 3, 6-manifolds).**

| k | D(#_k CP³, CP³) | membership |
|---|---|---|
| 1 | cubes | P |
| 2 | {x³ + y³} | decidable, in NP |
| 3 | S₃ = sums of three cubes, which misses every d ≡ ±4 (mod 9) | decidability OPEN (it is the sums-of-three-cubes problem); P if Heath-Brown's conjecture holds |
| 4 | ⊇ all d ≢ ±4 (mod 9) (Demjanenko); the classes ±4 (mod 9) are open | P if every integer is a sum of four cubes (conjectured) |
| ≥ 5 | Z | P |

Proofs of the rows.
- k = 2:
  - d = 0 is trivial.
  - Otherwise s = x + y divides d and x² − xy + y² = d/s ≥ (x² + y²)/2, so x² + y² ≤ 2|d|. Witnesses have polynomial size and the search is finite.
- k = 3:
  - Cubes are ≡ 0, ±1 (mod 9), so sums of three cubes are never ≡ ±4 (mod 9).
  - Heath-Brown's conjecture (D. R. Heath-Brown, The density of zeros of forms for which weak approximation fails, Math. Comp. 1992) predicts that every other integer is a sum of three cubes. Under it the degree set is {d ≢ ±4 (mod 9)}.
  - Unconditionally no algorithm is known.
- k = 4: V. A. Demjanenko (1966): every integer ≢ ±4 (mod 9) is a sum of four cubes. Cited.
- k ≥ 5:
  - The identity 6t = (t + 1)³ + (t − 1)³ + (−t)³ + (−t)³ handles multiples of 6.
  - Given d, choose r ≡ d (mod 6). Since r³ ≡ r (mod 6), d − r³ = 6t. So d is a sum of five cubes; pad with zeros for k > 5.

So #3CP³, a fixed closed smooth simply connected spin 6-manifold, has a mapping degree set onto CP³ whose decidability is exactly the sums-of-three-cubes question. (An earlier package realised S₃ as a degree set of 8-manifolds with hyperbolic pieces; here it is the simplest possible pair.)

**Corollary 4 (n = 4, 8-manifolds).**
- D(#_k CP⁴, CP⁴) = sums of k fourth powers (nonnegative). Membership is in NP (bounded search).
- For k ≥ 16 it is in P: by Deshouillers, Kawada and Wooley (2005; cited), every integer > 13792 is a sum of at most 16 fourth powers; a finite table handles the rest, and zeros pad to exactly k summands.

## 3. Closed 6-manifolds: NP-hardness and #P-hardness without any boundary or functional

Wall (Classification problems in differential topology V: on certain 6-manifolds, Invent. Math. 1 (1966); cited) classified closed smooth simply connected spin 6-manifolds with torsion-free homology by (H = H²(M) ≅ Z^b, b₃, μ, p₁). Here μ is the symmetric trilinear cup form and p₁ ∈ Hom(H, Z). The conditions are:
- (Wall-1) μ(x, x, y) ≡ μ(x, y, y) (mod 2);
- (Wall-2) p₁(x) ≡ 4μ(x, x, x) (mod 24).
Every system satisfying them is realised.

**Lemma 5.** For every integral cubic form F in b variables there is a closed smooth simply connected spin 6-manifold M_F, specified by Wall invariants of size polynomial in F, with
D(M_F, CP³) = 12 · F(Z^b),
and with the homotopy classes of maps of degree d in bijection with {x : 12F(x) = d}.

Proof.
- Let μ be the polarisation of G = 12F, so μ(x, x, x) = G(x).
- Its coefficients are μ_iii = 12 f_iii, μ_iij = 4 f_iij and μ_ijk = 2 f_ijk. All are even, so (Wall-1) holds.
- p₁ = 0 satisfies (Wall-2), because 4G = 48F ≡ 0 (mod 24).
- Take b₃ = 0. Then apply Theorem 1. ∎

**Theorem 6.** On closed smooth simply connected spin 6-manifolds given by Wall invariants:
(a) "Is there a map M → CP³ of degree d?" is NP-hard (deterministic many-one), already for d = 12.
(b) Counting homotopy classes of maps M → CP³ of degree 12 is #P-hard, by a parsimonious reduction from #X3C.

Proof. Take an X3C instance S₁, …, S_k on U = {1, …, 3q} and define
Q̃(x, t) = Σ_{e ∈ U} (Σ_{j : e ∈ S_j} x_j − t)² + Σ_j (x_j² − x_j t) + t²,
F(x, t) = t · Q̃(x, t),
an integral cubic form with coefficients O(k).

Suppose 12F(x, t) = 12, that is, F = 1.
- Then t divides 1, so t = ±1.
- If t = 1: Q̃(x, 1) = Q(x) + 1, where Q(x) = Σ_e (Σ x_j − 1)² + Σ_j x_j(x_j − 1) ≥ 0 on Z^k. So F = 1 iff Q(x) = 0, iff x is the indicator vector of an exact cover.
- If t = −1: F = −Q̃(x, −1) = −Q̃(−x, 1) = −(Q(−x) + 1) ≤ −1, so there is no solution.

Therefore the degree-12 maps M_F → CP³ correspond bijectively to exact covers. Lemma 5 and Theorem 1 finish (a) and (b). X3C is NP-complete (Karp). #X3C is #P-complete under parsimonious reductions (cited: Hunt, Marathe, Radhakrishnan and Stearns). ∎

**Comparison with dimension 4.** For closed 4-manifolds the form is quadratic and unimodular. Representation by indefinite forms is in P and by smooth definite forms is in P (except rank 2), while for topological definite forms NP-hardness is open (companion package). In dimension 6 there is no unimodularity constraint on the cubic form (Wall), and NP-hardness and #P-hardness hold for closed smooth simply connected manifolds outright.

## 4. Upper bounds and decidability

- For Wall manifolds the problem is "does the cubic form 12F represent d". Its decidability is open in general: it contains the sums-of-three-cubes problem (F = x³ + y³ + z³ gives 12·S₃, and #3CP³ gives S₃ itself).
- Membership in NP is open: cubic forms can have only huge solutions, or none known.
- For b ≤ 2:
  - b = 1 is trivial;
  - b = 2 gives binary cubic forms. Thue equations are decidable by Baker's method, degenerate forms (a linear factor) by divisor and Pell-type arguments. So it is decidable; the complexity with F in the input is not settled here.

## 5. Self-check

- The vanishing of cross products in #_k CP^n: for i ≠ j, x_i ∪ x_j = 0, because x_i is supported in the i-th summand minus a ball, and those supports are disjoint after deformation. Checked.
- The polarisation coefficients for G = 12F:
  - G's coefficient of x_i²x_j is 3μ_iij, so μ_iij = 4 f_iij;
  - the coefficient of x_i x_j x_k (distinct) is 6μ_ijk, so μ_ijk = 2 f_ijk.
  Checked.
- t = −1 case: Q̃ is homogeneous of degree 2, so Q̃(x, −1) = Q̃(−x, 1). Checked.
- F = t·Q̃ is a cubic form (homogeneous of degree 3). Checked.

Weakest step: Wall's realisation theorem (cited, not re-read) for Lemma 5 and Theorem 6. Corollary 3 (k = 3, 4) quotes Heath-Brown's conjecture and Demjanenko's theorem.
