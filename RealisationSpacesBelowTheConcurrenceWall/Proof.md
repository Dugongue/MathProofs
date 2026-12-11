# Realisation spaces below the concurrence wall — proofs

Status: informal, not independently audited. Definitions of line-schemes, faithful realisations, simple rank-3 matroids and strict realisations are as in ConcurrenceWallForMatroidsAndArrangements §0. Vectors in K³ represent points and lines; ⟨x, y⟩ = 0 is incidence, and × is the cross product.

**Genericity principle.** Let Π be an irreducible scheme, smooth and rational over K, and let finitely many conditions f_i ≠ 0 be given, where no f_i vanishes identically on Π. If K is infinite, they hold simultaneously at some K-point of Π.

## 1. Theorem A (faithful, point-degree ≤ 2)

Let S = (𝒫, ℒ, I) have every point on ≤ 2 lines. Write 𝒫_d for the points of degree d. Put

  Π_S = ∏_{ℓ ∈ ℒ} P²*  ×  ∏_{p ∈ 𝒫₁} {(y, x) ∈ P²* × P² : ⟨x, y⟩ = 0}  ×  ∏_{p ∈ 𝒫₀} P².

For p ∈ 𝒫₁ on the line ℓ, the middle factor is identified with the factor of ℓ, so it is the incidence P¹-bundle over that P²* factor. Π_S is smooth and projective over ℤ, and every geometric fibre of it is irreducible and rational.

**Theorem A.**
1. Forgetting the points of degree 2 is an isomorphism of R(S) onto an open subscheme W_S ⊂ Π_S.
2. For an infinite field K, W_S(K) ≠ ∅ iff no two points of 𝒫₂ lie on the same two lines.
3. R(S) is smooth over ℤ. Its fibres over fields are empty or geometrically irreducible and rational. If R(S) ≅ PGL₃ × R₀, then R₀ is smooth as well.

*Proof.*
1. *Isomorphism.* For p ∈ 𝒫₂ on ℓ ≠ m, the cross product y_ℓ × y_m is nonvanishing where the two lines are distinct, and it satisfies both incidences identically. So the inverse sends a point of Π_S to the configuration with x_p := y_ℓ × y_m. The defining equations ⟨x_p, y_ℓ⟩ = ⟨x_p, y_m⟩ = 0 of R(S) say exactly that x_p is proportional to y_ℓ × y_m, on the open set where y_ℓ ∧ y_m ≠ 0, which faithfulness requires. The remaining conditions (non-incidences, distinctness) are open, so they cut out W_S.
2. *Nonemptiness.* Every condition defining W_S is f ≠ 0 for one polynomial f on Π_S. We list them and check which vanish identically.
   - Lines distinct: not identically violated.
   - p ∈ 𝒫₂ on (ℓ, m) not on a third line n: three generic lines are not concurrent.
   - p ∈ 𝒫₁ on ℓ not on n ≠ ℓ: a generic point of ℓ is off n.
   - p ∈ 𝒫₀ off every line: fine.
   - Distinct points:
     - two points of 𝒫₂ on line pairs {ℓ, m} ≠ {ℓ′, m′}: distinct for generic lines (if they share ℓ, then ℓ ∩ m ≠ ℓ ∩ m′);
     - pairs involving a point of degree ≤ 1: that point is generic on its line or in the plane;
     - two points of 𝒫₂ on the **same** pair of lines: they coincide identically.

   So W_S ≠ ∅ over an infinite field exactly when the last case does not occur (genericity principle).
3. W_S is open in a smooth scheme. If R ≅ PGL₃ × R₀, the projection to R₀ is smooth and surjective, so R₀ is smooth. ∎

Part 2 recovers LineSchemeRecognitionDichotomy (3efa3e5). The point of Theorem A is part 1: every faithful realisation space of point-degree ≤ 2 is an open subscheme of a rational smooth projective ℤ-scheme. So no singularity occurs.

## 2. Theorem B (strict, element degree ≤ 2)

Let M be a simple rank-3 matroid on E with lines 𝓛 and every element on ≤ 2 lines. Write E_d for the elements of degree d. Define Π_M exactly as Π_S above, with 𝓛 in the role of ℒ and E₁, E₀ in the roles of 𝒫₁, 𝒫₀.

**Theorem B.**
1. R^str(M) is isomorphic to a dense open subscheme of Π_M.
2. R^str(M)(K) ≠ ∅ for every infinite field K.
3. R^str(M) and the thin Schubert cell Gr_M ⊂ Gr(3, |E|) are smooth over ℤ, with geometrically irreducible rational fibres.

*Proof.*
1. *Isomorphism.* For each line L choose two of its elements a_L, b_L. The map R^str(M) → Π_M sends φ to:
   - y_L := φ(a_L) × φ(b_L) for each line;
   - (y_L, φ(e)) for e ∈ E₁ on L;
   - φ(e) for e ∈ E₀.

   The inverse sets φ(e) := y_L × y_{L′} for e ∈ E₂ on L ≠ L′. For a dependent triple {a_L, b_L, c} ⊂ L, det(φ(a_L), φ(b_L), φ(c)) = ⟨y_L, φ(c)⟩. So the dependence equations and the incidence equations generate the same ideal on the open set where the elements are distinct. Every dependent triple of L is a consequence of those containing a_L, b_L, given distinctness. The open conditions (independent triples non-collinear, distinct elements) cut out an open subscheme W_M.
2. *Nonemptiness.* By the genericity principle it suffices that no condition vanishes identically on Π_M.
   - *Distinctness.* Two elements of E₂ never lie on the same two lines, because two lines of a matroid share at most one element. Then argue as in Theorem A.
   - *An independent triple {a, b, c} with c of degree ≤ 1.* If c ∈ E₀, it is generic in P², so it avoids the line ab (a ≠ b generically). If c ∈ E₁ lies on L, then c is generic on L, and it lies on the line ab identically only if a and b lie on L identically.
     - An element of E₂ on lines L₁, L₂ ∌ L is off L for generic lines (three generic lines are not concurrent).
     - An element of E₁ on L′ ≠ L, generic on L′, is off L.
     - An element of E₀ is off L.

     So a, b ∈ L identically forces a, b to be elements of L. Then {a, b, c} ⊂ L would be dependent, a contradiction.
   - *An independent triple with a, b, c ∈ E₂ on line pairs A, B, C.* These are three distinct 2-subsets of 𝓛.
     - If one line lies in A ∩ B ∩ C, then a, b, c are elements of that line, so the triple is dependent. Excluded.
     - If |A ∪ B ∪ C| = 3, the pairs are the three edges of a triangle of lines. The three vertices of a triangle of non-concurrent lines are not collinear.
     - Otherwise some line, say m ∈ C = {m, n}, lies in exactly one of the pairs. Fix all other lines generically and move m. Then c = m ∩ n slides along n, while a and b stay fixed. If the triple were collinear for all m, the line ab would be n. For generic lines, a ∈ n iff n ∈ A. So n ∈ A ∩ B ∩ C, which was excluded.
3. Smoothness and irreducibility follow from part 1. For Gr_M, let V_M ⊂ A^{3×|E|} be the open subscheme of matrices with matroid M. The maps V_M → Gr_M (a GL₃-torsor) and V_M → R^str(M) (a G_m^E-torsor) are smooth and surjective with irreducible rational fibres. So Gr_M is smooth over ℤ with geometrically irreducible fibres, and it is unirational, being dominated by the rational variety V_M. We do not claim that Gr_M is rational. ∎

*Remark (arrangement form and prior art).* Dually, Theorem B concerns line arrangements in which every line passes through ≤ 2 points of multiplicity ≥ 3. Over ℂ, irreducibility of their realisation spaces also follows by iterating Nazir–Yoshinaga, arXiv 1009.0202, Lemma 3.2 (read from an excerpt): adding a line through ≤ 2 multiple points preserves irreducibility. Deleting any line keeps the class, so induct on the number of lines. Our contribution is the scheme structure over ℤ (smooth, rational, every characteristic, every infinite field) and its place in the wall dichotomy.

## 3. Theorem C (real topology)

**Input (cited by name, not opened).** *Mnëv's universality theorem for planar order types in general position* (N. Mnëv, 1988; see also P. Shor, 1991, and J. Richter-Gebert, "Mnëv's universality theorem revisited", 1995). For every primary basic semialgebraic set V defined over ℤ, there is an order type χ of n points in general position in ℝ² such that the normalised realisation space of χ is stably equivalent to V, and in particular homotopy equivalent to V.

**Normalisation.** Let C_n^0 be the set of (p₁, …, p_n) ∈ (ℝ²)^n with no three collinear and with (p₁, p₂, p₃) = ((0,0), (1,0), (0,1)). This is an open subset of ℝ^{2n−6}. It is the slice of the real strict realisation space of the uniform matroid U_{3,n} (every element of degree 0) obtained by requiring all points to be affine and normalising by the affine group, which acts simply transitively on positively oriented ordered triples.

**Theorem C.** For every primary basic semialgebraic set V over ℤ there is n such that a union of connected components of C_n^0 is homotopy equivalent to V. It is stably equivalent to V when the realisation space in the cited theorem is normalised by an affine frame. Dually, the same holds for the slice of the faithful real realisation space of K_n, the scheme of n lines with all C(n, 2) pairwise intersections declared (every point of degree 2), consisting of the arrangements with no line through a fixed point.

*Proof.*
- On C_n^0 the order type (the signs of all 3×3 determinants of the lifted points (p_i, 1)) is locally constant, since no determinant vanishes. So R_χ := {order type χ} is open and closed in C_n^0, and it is a union of connected components.
- For χ with p₁, p₂, p₃ positively oriented, R_χ is the realisation space of χ normalised by fixing an affine frame. By the input it is stably equivalent to V for suitable χ.
- If the input normalises by a projective frame of four points instead, the two normalisations differ by a fibration whose fibres are open convex cones (the positive half-spaces containing all lifted vectors), which are contractible. So the homotopy type agrees.
- *Dual statement.* Use the duality (a, b) ↦ the line y = ax − b. It sends collinear triples of points to concurrent triples of lines and the affine plane to the non-vertical lines. So the configurations of C_n are exactly the dual arrangements avoiding the vertical point at infinity, with no three lines concurrent (in P²). These are the faithful realisations of K_n with that one open condition added. ∎

**Consequence.** Real-topological universality is not a degree phenomenon. It is present at strict degree 0 and faithful degree 2, where the unoriented decision problems are trivial (Theorem B) or linear-time (Theorem A). The hard oriented decision problem at degree 0, simple stretchability, is ∃ℝ-complete by Shor's theorem (cited by name). So orientation, not concurrence, carries the real-closed-field structure below the wall.

## 4. Theorem D (complement topology)

**Theorem D.** Let 𝒜, 𝒜′ be complex line arrangements with the same intersection lattice L, in which every line passes through ≤ 2 points of multiplicity ≥ 3. Then P² ∖ ⋃𝒜 and P² ∖ ⋃𝒜′ are diffeomorphic. In particular they have isomorphic fundamental groups and isomorphic Milnor fibrations of the cone.

*Proof.* L is the lattice of a simple rank-3 matroid M with element degree ≤ 2 (lines ↔ elements, points of multiplicity ≥ 3 ↔ lines of M). By Theorem B, R^str(M)(ℂ) is a nonempty open subset of an irreducible complex variety, hence path-connected. A path joining 𝒜 to 𝒜′ is a lattice-isotopy, and Randell's lattice-isotopy theorem (R. Randell, Proc. AMS 1989, cited by name, not opened) gives diffeomorphic complements. ∎

*Contrast.* At element degree exactly 3, ConcurrenceWallForMatroidsAndArrangements (Cor S.2) gives lattices whose complex moduli spaces have exactly φ(m) components. So the hypothesis of Theorem D is sharp for the method, as connectedness of the moduli space fails at 3. Whether the topology of the complement actually changes between such components is open.

## 5. Self-check

- Theorem A part 2 agrees with the published linear-time criterion.
- Theorem B part 2: the case analysis covers every independent triple. Either some element has degree ≤ 1 (first two items), or all three have degree 2 (last item).
- Theorem C depends on the cited form of Mnëv's theorem. Our own content is the observation that components of C_n^0 are realisation spaces of order types, plus the normalisation comparison.
