# The even-codimension cutoff for closed manifolds with arbitrary fundamental group

**Theorem.** Fix an even integer c ≥ 2. Consider smooth immersibility in R^{m+c} of closed, connected, orientable smooth m-manifolds, given in the rational piecewise-polynomial C¹ model of Manin–Weinberger. No hypothesis is placed on π1.

1. **Decidable for m ≤ 2c.** For m ≤ 2c−1 this is Manin–Weinberger, Thm 3.1(i). The new case is m = 2c.
2. **c.e.-complete for every m ≥ 2c+1.** At m = 2c+1 the hard family has fixed π1 = F_s, free of a fixed rank. Its integral homology is fixed: Z, Z^s, Z^d, Z^d, Z^s, Z in degrees 0, 1, c, c+1, 2c, 2c+1, and zero elsewhere.
3. **Refinement at m = 2c+1.**
   - Immersibility is decidable on inputs with b_1 ≤ 1.
   - On inputs with b_1 = s, it Turing-reduces to the integral solvability of s simultaneous quadratic equations, by a finite disjunction over lattice cosets.
   - Conversely, every system of s integral quadratic forms with integer right-hand sides many-one reduces to immersibility on b_1 = s.

For c = 2 this recovers the [closed 5-manifold result](../LensFourProblems/Immersion.md). In the simply connected case the cutoff is one dimension higher ([base theorem](../SmoothImmersionCutoff/README.md)). So the fundamental group lowers the threshold by exactly one.

## 1. Arithmetic input and the complex X

Fix a system Σ_{i≤l} a^j_{il} x_i x_l = b_j, for 1 ≤ j ≤ s, in r integral unknowns. Diagonal terms are allowed. Write 2c = 4k and p = p_k.

Constants:
- α generates π_{2c}BSO = Z, and D = ⟨p(α), [S^{2c}]⟩ ≠ 0.
- P_* is a fixed anchor manifold (§2), with π_* = p_k[P_*] ≠ 0.
- K > 0 is divisible by π_* and by the exponent of the finite group π_{2c−1}BSO(c). The latter is finite because the rational homotopy of BSO(c) lies in even degrees.

Let W = ∨_{i=1}^r S^c_i. Attach s cells of dimension 2c, cell j along K·Σ a^j_{il}[ι_i, ι_l], and call the result X. Let q: X → X/W = ∨_j S^{2c}_j. The cup-square formula for Whitehead products gives, for w ∈ H^c(X) = Z^r,

⟨w², cell_j⟩ = 2K·Q_j(w),  where Q_j(w) = Σ a^j_{il} w_i w_l.

**Lift from a solution.** Let x solve the system. Put E|S_i = x_i[TS^c] ∈ π_c BSO(c), which has Euler number 2x_i and is stably trivial. E extends over the 2c-cells, because K kills π_{2c−1}BSO(c). Then

⟨e(E)², cell_j⟩ = 8K·b_j.

Its stabilization is pulled back from X/W. Since p is injective on π_{2c}BSO, it is the class q^*(−θ_t), where θ_t ∈ ⊕_j π_{2c}BSO has p-values −8K·b_j.

## 2. The anchor

p_k[P] cannot be prescribed freely. What is needed is a single closed, oriented, (c−1)-connected, almost parallelizable 2c-manifold P_* with p_k[P_*] ≠ 0.

- **c = 2.** Take the K3 surface: p_1 = −48.
- **c = 2k ≥ 4.** Take the Milnor–Kervaire manifold: the boundary connected sum of |bP_{4k}| copies of the E8-plumbing of tangent disc bundles of S^{2k}, capped with a disc. It has signature 8|bP_{4k}| ≠ 0 and p_i = 0 for i < k, so by Hirzebruch p_k[P_*] ≠ 0.

Because P_* is almost parallelizable, τ_{P_*} = col^*(n_*α) for a degree-one collapse col: P_* → S^{2c}, where n_*D = π_*. Maps from a closed 2c-manifold into a wedge of 2c-spheres are classified by their degrees. So τ is pulled back along any degree-one map.

For row j, let Q_j = #(S^c × S^c), with one summand per nonzero coefficient. Let A_j be a connected sum of 8K|b_j|/|π_*| copies of ±P_*, chosen so that p_k[A_j] = −8K·b_j. Put P_j = Q_j # A_j. The stable tangent bundle of a connected sum is pulled back along the pinch map (proof: the connected sum is a boundary component of the cobordism (M_1 × I) ∪ 1-handle ∪ (M_2 × I), which is homotopy equivalent to M_1 ∨ M_2).

## 3. The manifold M^{2c+1} and the map h: M → X

**Step 1.** Let

M_0 = #_j (S¹ × P_j) # #_i (S^c × S^{c+1}).

Define h_0: M_0 → X by the pinch map, then:
- on S¹ × P_j: projection to P_j, then the base construction's map on Q_j (top-cell degree one on cell j, and middle spheres sent to W with degrees K·a^j_{il} on axis i and 1 on axis l), and constant on A_j;
- on S^c × S^{c+1}: projection to S^c_i.

Then τ_{M_0} ≅ h_0^*q^*θ_t stably.

**Step 2.** Let 𝒦 ⊂ H_c(M_0) be spanned by:
- (row sphere) − (prescribed multiple of S_i), for each middle sphere of each Q_j;
- the generators of H_c(A_j).

𝒦 is a direct summand with complement spanned by the S_i.

**Step 3.** Represent a basis of 𝒦 by disjoint embedded c-spheres in the complement of the slices V_j = {t_j} × P_j, using parallel slices, tubes, and general position in dimension 2c+1. Each sphere maps null to X. So the stable tangent bundle is trivial on it, and its rank-(c+1) normal bundle is trivial (stable range).

**Step 4.** Choose framings compatible with the stable trivialization; this is possible since π_c SO(c+1) → π_c SO is onto. Then do the surgeries. The map h_0 extends, giving h: M → X with ν_M ≅ h^*q^*(−θ_t).

**Step 5 (homology).**
- By Poincaré duality, H_{c+1}(M_0) maps onto Hom(𝒦, Z), so the meridians die.
- H_c(M) ≅ H_c(M_0)/𝒦 ≅ Z^r, and h^*: H^c(X) → H^c(M) is an isomorphism.
- The slices V_j avoid the surgeries and satisfy h_*[V_j] = [cell_j].
- π1(M) = F_s, since the surgeries have index c+1 ≥ 3.

## 4. Exact equivalence

**Claim.** M immerses in R^{3c+1} if and only if the system is solvable.

- **(⇐)** Let F = h^*E. Then TM ⊕ F is stably trivial of rank 3c+1 > 2c+1, hence trivial, and Hirsch–Smale gives an immersion.
- **(⇒)** Let F be an oriented rank-c bundle with stable class ν_M. Write e(F) = h^*w.
  - On each variable sphere σ_i, the bundle F lies in the kernel of π_c BSO(c) → π_c BSO, which is Z·[TS^c]. Hence w_i = 2x_i with x_i ∈ Z.
  - On each slice, p_k(F) = e(F)² gives 8K·Q_j(x) = ⟨e², [V_j]⟩ = ⟨p_k(ν_M), [V_j]⟩ = 8K·b_j.

The (⇒) direction uses only h, the isomorphism on H^c, the classes [V_j], the spheres σ_i and the identity ν_M ≅ h^*q^*(−θ_t). This makes the following certificate search correct.

## 5. Effectiveness

Dovetail over candidate smooth closed (2c+1)-manifolds M' in the Manin–Weinberger model, together with:
- simplicial maps h': M' → X;
- spheres σ'_i with h'σ'_i ≃ ι_i;
- cycles v'_j with h'_*v'_j = [cell_j];
- a finite homotopy certifying ν_{M'} ≃ h'^*q^*(−θ_t);
- a Smith normal form check that h'^* is an isomorphism on H^c;
- Tietze certificates for π1 = F_s.

Section 3 guarantees that the search halts, and every accepted output satisfies §4. Immersibility is c.e. by searching for a normal complement. For m ≥ 2c+2, use the simply connected base theorem, or M × S^{m−2c−1}.

A polynomial-size version of this construction, for s = 1, is in [Complexity.md](Complexity.md).

## 6. The decidable side at m = 2c

The algorithm of the base theorem, §5, applies verbatim.
- Its periodicity lemma is proved on spaces with simply connected targets, BSO(c) × BSO → A × BSO. It is then pulled back along maps from M, so obstruction coefficients are untwisted for any source.
- The group [M, BSO] is finitely generated, and its rationalization is detected by Pontryagin classes.
- For connected orientable M of dimension 2c, H^{2c}(M; Z) = Z.
- Torsion in H^c affects only the finite coset test.

Each accepted coset therefore contributes one inhomogeneous integral quadratic equation, which is decidable by Grunewald–Segal.

At m = 2c+1, H^{2c}(M; Q) ≅ H_1(M; Q) has rank b_1, which gives exactly b_1 equations per coset. That proves part 3 of the theorem. No other immersion-theoretic data adds a quadratic row: the only relation in H*(BSO(c); Q) = Q[p_1, …, p_{c/2−1}, e] is p_{c/2} = e².

## Points for review
1. The stable tangent bookkeeping in Steps 1 and 4: the connected-sum lemma and the framing choice.
2. The death of the meridians in Step 5. It uses Poincaré duality on a closed manifold and fails for manifolds with boundary.
3. A single homotopy type is **not** claimed for the hard family at m = 2c+1.
