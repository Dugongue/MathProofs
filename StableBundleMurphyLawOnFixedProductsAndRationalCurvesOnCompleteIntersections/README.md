# Fixed hosts in algebraic geometry: two combination theorems

## Headline

**Theorem 1.** Let (S, H) be the fixed polarized surface over Q from the repository note OnePolarizedSurface. Take any smooth projective Y over Q with H^i(Y, O_Y) = 0 for all i > 0, for example Y = P^k. Then on the single variety S × Y, with the polarization H ⊠ A for any ample A on Y, every nonempty connected projective scheme over Q̄ (after base change to C) is isomorphic as a scheme to an entire connected component of the moduli of slope-stable vector bundles.

This gives one fixed simply connected host, defined over Q, in **every dimension n ≥ 2**. Dimensions 3 and 4 were not covered before. The repository note StableBundleSingularities needs n ≥ 5, and even there it gives only singularity types, not whole components.

**Theorem 2.** Whether a smooth rational curve exists on a smooth complete intersection is c.e.-complete in every fixed codimension c and every large ambient dimension N, once the first degree is large. When Σ(d_j + 1) ≤ 2N − 2 the answer is always yes.

Both theorems are short upgrades of the repository notes OnePolarizedSurface and SmoothRationalCurveExistence; neither answers a named question from the literature. The named targets examined are listed under Open questions: Vakil's Murphy's law for curves in P^3, for points on threefolds, and for vector bundles on P^3 and P^4. None was reached.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Every connected projective scheme over Q̄ is a full connected component of the slope-stable bundle moduli on the fixed S × Y (any Y with H^{>0}(O_Y) = 0), in every dimension ≥ 2. | PROVED, assuming the repository note OnePolarizedSurface (itself unrefereed) |
| 1.1 | Corollary: for each n ≥ 2 there is one simply connected smooth projective n-fold over Q, namely S × P^{n−2}, with Murphy's law for full connected components of stable bundle moduli. | PROVED (same input) |
| 2 | For each c ≥ 1 there is N_0(c). For every N ≥ N_0(c) there is d_0(N). Existence of a smooth rational curve on a smooth CI X ⊂ P^N_Q of type (d_1, …, d_c), with d_1 ≥ d_0(N) and d_j ≥ ℓ + 1 for j ≥ 2, is c.e.-complete. | PROVED, assuming the repository note SmoothRationalCurveExistence (unrefereed) |
| 2.1 | Every CI with Σ(d_j + 1) ≤ 2N − 2, smooth or not, contains a line, so the problem is trivially yes there. | PROVED (classical input) |
| Q | Lower d_0(N) to linear order in N, ideally 2N − 2; Murphy's law for stable bundles on P^3 and on P^4. | OPEN |

---

## 1. Full components on fixed hosts of every dimension

**Setting.** The repository note OnePolarizedSurface, Theorem in §1 and its §8, supplies the following.

- A smooth simply connected projective surface S with an ample class H, both over Q.
- For every nonempty connected projective scheme W_0 over Q̄, with W = W_0 ⊗ C, local families of slope-stable vector bundles on S parametrized by W. Distinct closed points give non-isomorphic bundles. At each closed point w, the family pro-represents deformations: maps Spec R → W centred at w correspond naturally and bijectively to isomorphism classes of deformations of E_w over R, for every local Artin C-algebra R.
- These properties are exactly the hypotheses of its §8. That section concludes that W is a connected component of the Gieseker moduli.

Let Y be smooth, projective and geometrically connected over Q, with H^i(Y, O_Y) = 0 for i > 0. Let A be ample on Y, put X = S × Y with projections p and q, and set L = p^*H ⊗ q^*A. Let k = dim Y and n = k + 2.

**Theorem 1.** For every W as above, the assignment w ↦ p^*E_w identifies W with a connected component of the Gieseker moduli scheme of (X, L) for the appropriate Hilbert polynomial. Every point of that component is a slope-stable vector bundle.

**Lemma 1.1 (stability of pullbacks).** If E is μ_H-stable on S, then p^*E is μ_L-stable on X.

*Proof.* Expanding L^{n−1}, only the terms p^*H^a · q^*A^b with a ≤ 2, b ≤ k and a + b = k + 1 survive. These are (a, b) = (1, k) and (2, k − 1). For any torsion-free G on X this gives

deg_L G = (k+1)(A^k) · deg_H(G|_{S×y}) + binom(k+1, 2)(H^2) · (c_1(G) · [s × Γ]).

Here y is a general point of Y, s is a general point of S, and Γ is a general complete-intersection curve in the class A^{k−1}. For k = 1, Γ is the point class times Y.

- For G = p^*E the second term is zero.
- Let F ⊂ p^*E be saturated with 0 < rk F < rk E. The quotient is torsion-free, hence flat over a dense open subset of Y and over a dense open subset of S (generic flatness).
- So F|_{S×y} ⊂ E is a subsheaf of the same rank as F. Stability gives μ_H(F|_{S×y}) < μ_H(E).
- F|_{s×Γ} is a subsheaf of the trivial bundle O_Γ^r, so its degree is ≤ 0.
- Dividing by ranks gives μ_L(F) < μ_L(p^*E). ∎

**Lemma 1.2 (deformations agree).** Let R be a local Artin C-algebra. The functor E_R ↦ p^*E_R, from deformations of E over R to deformations of p^*E over R, is an equivalence. Its inverse is p_*.

*Proof.* Let 𝓔 be a flat deformation of p^*E over X_R. For every i, R^i p_*(p^*E) = E ⊗ H^i(Y, O_Y). This vanishes for i > 0. By cohomology and base change along the proper flat morphism p_R : X_R → S_R, p_*𝓔 is an R-flat deformation of E, and its formation commutes with restriction to the closed fibre. The adjunction map p^*p_*𝓔 → 𝓔 is an isomorphism modulo the maximal ideal of R, so it is surjective. Its kernel vanishes by flatness and Nakayama. Conversely p_*p^*E_R = E_R ⊗ H^0(O_Y) = E_R. Both constructions are natural in R. ∎

**Proof of Theorem 1.**

1. Pull back the local families on S along p. By Lemma 1.1 this gives local families on X of μ_L-stable bundles, so of Gieseker-stable bundles.
2. They have constant Hilbert polynomial with respect to L, because the class in K_0 is constant along each family.
3. This defines a morphism f : W → M, where M is the projective Gieseker moduli scheme of (X, L).
4. f is injective on closed points: p_*p^*E = E, so p^*E ≅ p^*E' implies E ≅ E'.
5. At a stable sheaf, the completed local ring of M pro-represents isomorphism classes of deformations. This is the argument in OnePolarizedSurface §8, which uses the PGL-torsor of the stable Quot scheme and only needs stability, so it applies on X unchanged.
6. By Lemma 1.2 and the pro-representation property of W, f induces isomorphisms of completed local rings at every closed point.
7. The rest of OnePolarizedSurface §8 applies verbatim. f is proper (W is projective and M separated) and quasi-finite, hence finite. Completed local rings are isomorphic, so f is an open and closed immersion. W is connected, so its image is one entire connected component with its full scheme structure. ∎

**Corollary 1.1.** For each n ≥ 2, the variety S × P^{n−2} over Q, which is simply connected, is a single host on which every connected projective scheme over Q̄ occurs as a full component of stable bundle moduli. In particular arbitrarily non-reduced components and components with any finite number of singularity types occur on one fixed threefold and one fixed fourfold.

*Remarks.*
- The argument works for any host surface satisfying the conclusions of OnePolarizedSurface. So any future fixed-surface theorem propagates to all products with Y.
- The varieties S × Y are not the "every fixed X" statement of StableBundleSingularities. That statement is a different kind of result: weaker in content (singularity types only), stronger in generality (every host of dimension ≥ 5).

---

## 2. Smooth rational curves on complete intersections in every codimension

**Inputs.**

- (a) SmoothRationalCurveExistence, §§2–6.
  - It gives fixed projective schemes S_n^+ ⊂ P^q over Q, computable uniformly in n, whose ideal sheaves are generated by forms of one degree ℓ.
  - The smooth rational curves contained in S_n^+ are exactly the curves indexed by the integer solutions of G(n, z) = 0, where G is a fixed polynomial with c.e.-complete solubility in n.
  - Its §6: for every N ≥ 5 with N > 2q and every d = D + ℓ with D > N[m^2(ℓ+1) + ℓ] and m ≥ dim H^0(P^N, O(ℓ)) + 5N + 2, there is an effectively computable smooth hypersurface H_n ⊃ S_n^+ of degree d in P^N whose geometric rational curves all lie in S_n^+.
- (b) LinesOnCompleteIntersections, Lemma A.1: the Kleiman–Altman count along S via the invariant κ, together with Bertini for unramified maps off S.

Put κ_0 = max over n of κ(S_n^+). This is finite: Gröbner specialization makes all but finitely many members fibres of one family, and each remaining member contributes a single value. Set N_0(c) = max(5, 2q + 1, κ_0 + c). Set d_0(N) = N[m^2(ℓ+1) + ℓ] + ℓ + 1 with m as above.

**Theorem 2.** Fix c ≥ 1, N ≥ N_0(c), d_1 ≥ d_0(N) and d_2, …, d_c ≥ ℓ + 1. Consider the decision problem: given a smooth complete intersection X ⊂ P^N_Q of type (d_1, …, d_c), does X_C contain a smooth embedded rational curve? This problem is c.e.-complete. On the instances produced, every smooth rational curve is defined over Q, so the answer is the same over every extension field.

*Proof.*

1. *Upper bound.* This is the enumeration argument of SmoothRationalCurveExistence §7 applied to the c defining equations: search over degrees and parametrizations, testing each by elimination. The problem is therefore c.e.
2. *Reduction.* For input n, compute H_n = V(G_1) by (a). Then search for forms G_j ∈ H^0(I_{S_n^+}(d_j)), j = 2, …, c, with rational coefficients such that X_n = V(G_1, …, G_c) is a smooth complete intersection of dimension N − c. Test each candidate with the Jacobian criterion and a Gröbner basis.
3. *The search halts.* We use the proof of Lemma A.1 with G_1 held fixed.
   - Off S_n^+: V(G_1) ∖ S_n^+ is smooth. The systems |I_{S_n^+}(d_j)| define unramified maps there, because d_j − 1 ≥ ℓ and I(ℓ) is globally generated. So Bertini makes V(G_1, …, G_j) ∖ S_n^+ smooth of the expected dimension at each step.
   - Along S_n^+: let z have tangent dimension e. The differential dG_1(z) is nonzero because H_n is smooth. G ↦ dG(z) maps H^0(I(d_j)) onto the conormal space C_z, of dimension N − e.
   - Failure means that the images of dG_2(z), …, dG_c(z) in C_z/⟨dG_1(z)⟩, of dimension N − e − 1, are dependent. That locus has codimension (N − e − 1) − (c − 1) + 1 = N − e − c + 1.
   - Summing over the strata S_e of S_n^+, the incidence has dimension below the dimension of the parameter space because dim S_e + e + c ≤ κ_0 + c ≤ N.
   - So a dense open set of tuples works, and rational points are dense in it. As in step (ii) of Lemma A.1, no component of X_n lies inside S_n^+.
4. *Confinement.* X_n ⊂ H_n, so every rational curve on X_n lies in S_n^+ by (a). Conversely S_n^+ ⊂ X_n.
5. *Conclusion.* The smooth rational curves on X_n are exactly those of S_n^+. These exist if and only if G(n, z) = 0 is solvable, which is c.e.-complete. ∎

**Proposition 2.1 (trivial region).** If Σ_j (d_j + 1) ≤ 2N − 2, every complete intersection of type (d_j) in P^N, smooth or not, contains a line. A line is a smooth rational curve.

*Proof.* The scheme of lines is the zero scheme of a section of ⊕_j Sym^{d_j} U^∨ on Gr(2, N+1). This bundle has rank Σ(d_j + 1) ≤ dim Gr = 2N − 2, and its top Chern class is nonzero (Debarre–Manivel, Math. Ann. 312 (1998), Thm. 2.1). A section with empty zero scheme would force that class to vanish. ∎

So for fixed c and large N, the problem is trivial for Σ(d_j + 1) ≤ 2N − 2 and c.e.-complete for d_1 ≥ d_0(N). The gap between these two bounds is polynomial in N, not constant (Question 1).

---

## What is new relative to the sources

- **1:** OnePolarizedSurface gives one fixed surface. StableBundleSingularities gives singularity types on every X with dim ≥ 5. Vakil (math/0411469, M6) gives singularity types for rank-one sheaves on P^5. Ganz (Hexagon 2612.01901) lets the surface vary. New here: full components on one fixed host in every dimension ≥ 2, by Künneth plus a stability lemma for pullbacks. The method is elementary; the content comes from OnePolarizedSurface.
- **2:** SmoothRationalCurveExistence covers hypersurfaces (c = 1) at one (N, d). New here: every codimension c, every large N, all large first degrees, and the matching trivial region. This is a routine combination with Lemma A.1 of LinesOnCompleteIntersections.

## Enumeration-only data

None. No computation was needed.

## Checks on the sources

- OnePolarizedSurface §8: the claim that f has finite closed fibres uses injectivity on closed points. That is fine. The upper-semicontinuity remark is redundant once injectivity is known.
- SmoothRationalCurveExistence §6 states its degree bound only in the form "there exist N, d". As noted above, its own proof gives every N > 2q with N ≥ 5 and every d above a polynomial bound in N.
- No errors were found in the parts used.

## Open questions

1. For smooth hypersurfaces in P^N, is "contains a smooth rational curve" c.e.-complete for every d ≥ 2N − 2, at least for N ≥ N_0? This would need a version of the Clemens–Ein–Voisin theorem for general hypersurfaces containing a fixed subscheme S, with degree loss O(ℓ) rather than polynomial in N.
2. (Vakil, math/0411469, §2 "Further questions") Does the Hilbert scheme of smooth curves in P^3 satisfy Murphy's law?
   - If yes, Vakil's Proposition on lci ideal sheaves applies (it needs h^1(O) = h^2(O) = 0, which holds on P^3). So does the Mistretta–Butler step of StableBundleSingularities §2, which needs n ≥ 3 and H^1(O) = 0.
   - Together these would give Murphy's law for slope-stable vector bundles on P^3 itself.
3. Murphy's law for stable bundles on P^4. Vakil's surfaces in P^4 have non-Cohen–Macaulay double points, so the ideal-sheaf comparison fails. A codimension-two smooth input is needed.
4. Can Theorem 1 be made to work with Y = an arbitrary smooth projective variety (with H^1(O_Y) ≠ 0 allowed), by fixing determinants on the Y factor?

## Credits

- R. Vakil (Murphy's law, Invent. Math. 164 (2006); Proposition in the proof of M6).
- B. Fantechi and R. Pardini.
- D. C. Butler; E. C. Mistretta.
- O. Debarre and L. Manivel (lines on complete intersections).
- S. Kleiman, A. Altman, J.-P. Jouanolou (Bertini).
- D. Huybrechts and M. Lehn (moduli of sheaves).
- Yu. Matiyasevich, M. Davis, H. Putnam, J. Robinson.
- Repository notes: OnePolarizedSurface, StableBundleSingularities, SmoothRationalCurveExistence, LinesOnCompleteIntersections (and, through it, Hexagon 2612.00619).
