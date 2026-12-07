# Hilbert's tenth problem for continuous functions of one complex variable is decidable

Informal written proof. Not independently audited. Priority not established; see §8.

## 0. Setting and statements

Let C(C, C) be the ring of continuous complex-valued functions on the complex plane, with the constant z (the identity function). A *system* is a finite list P₁, …, P_s ∈ K[z, u₁, …, u_m] with K = Q̄ ∩ C (algebraic coefficients; the plain language {0, 1, +, ·, z} is the case K = Q, i.e. coefficients in Z[z] after clearing denominators). It is *solvable in a ring R* with C[z] ⊆ R ⊆ C(C, C) if there are u₁, …, u_m ∈ R with P_j(z, u(z)) ≡ 0 for all j.

Put V := {(z, u) ∈ C × C^m : P_j(z, u) = 0 ∀ j}, an affine variety over K, and f : V → C, f(z, u) = z. Then:

> **(0.1)** The system is solvable in C(C, C) iff f has a continuous section C → V.

**Theorem 1 (decidability).** There is an algorithm that decides, given a system with coefficients in Q̄[z], whether it is solvable in C(C, C). Equivalently: existence of a continuous section of a complex algebraic map V → A¹ is decidable.

**Theorem 2 (criterion).** Let B ⊂ C be a finite set such that f is a locally trivial fibration over C ∖ B. Fix x₀ ∈ C ∖ B and disjoint simple arcs α_b (b ∈ B) from x₀ to points q_b very close to b, avoiding B otherwise. Then f has a continuous section iff there is a path component c of V_{x₀} such that for every b ∈ B there is a point p ∈ V_b for which the local Milnor monodromy of f at p fixes a path component of the Milnor fibre M_p whose image in V_{q_b} lies in τ_b(c), the transport of c along α_b.

**Theorem 3 (no uniform reduction in one variable).** There is no computable map G ↦ S_G from integer polynomial systems to systems over Z[z] such that, for every G,
 (i) G solvable in Z ⇒ S_G solvable in C[z], and
 (ii) G unsolvable in Z ⇒ S_G unsolvable in C(C, C).
In particular no reduction of the "sandwich" type (one family working for all rings between the polynomial ring and the continuous functions) exists in one complex variable, in contrast to two or more variables.

**Corollary 4 (where hardness must live).** Let R be any ring with C[z] ⊆ R ⊆ C(C, C) (for instance O(C), entire functions of order ≤ ρ, exponential polynomials). If A ⊆ N is not recursive and n ↦ S_n is a computable map with n ∈ A ⇔ S_n solvable in R, then the set {n : S_n solvable in C(C, C) but not in R} is not recursive; in particular it is infinite.

**Proposition 5 (the gaps are real).**
 (a) The system u v = 1, (1 − u) w = 1, u − 2 = z h₁, u − 3 = (z − 1) h₂ is solvable in C(C, C) but not in O(C).
 (b) The system u v = 1, u − 1 = z h₁, u − 2 = (z − 1) h₂ is solvable in O(C) but not in C[z].

Together with Denef's theorem (H10 over C[z] with coefficients in Z[z] is undecidable) the interval C[z] ⊆ R ⊆ C(C, C) has an undecidable bottom and a decidable top. Together with the sandwich theorem for two or more variables (undecidable for every ring between Q[z₁, z₂] and C(C², C)) this gives a dimension dichotomy for continuous complex functions: undecidable in complex dimension ≥ 2, decidable in dimension 1.

---

## 1. Topological input

All spaces below are complex algebraic or semialgebraic, hence triangulable and locally contractible; path components equal components.

**(T1) Generic fibration (Verdier 1976; Thom–Mather).** For a morphism f : V → A¹ of complex algebraic varieties there is a finite set B ⊂ C such that f is a C⁰ locally trivial fibration over C ∖ B. One such B is computable: compactify V in P^N × C, compute a Whitney stratification of the closure in which V is a union of strata, and take the critical values of the proper projection restricted to the strata (finite by algebraic Sard; computable by elimination). The topological triviality over the complement is Thom's first isotopy lemma. Computability of Whitney stratifications: Mostowski–Rannou (1991), Helmer–Nanda (Found. Comput. Math., 2023).

**(T2) Lê's fibration theorem (Lê Dũng Tráng 1977).** Let p ∈ V_b. There is ε₀ > 0 such that for every 0 < ε ≤ ε₀ there is δ(ε) > 0 with: for 0 < δ ≤ δ(ε),
 f : T_ε := V ∩ B̄_ε(p) ∩ f^{-1}(D̄_δ(b) ∖ {b}) → D̄_δ(b) ∖ {b}
is a locally trivial fibration. Its fibre M_p is the Milnor fibre and its monodromy h_p around b is the Milnor monodromy. (V may be singular and may have components inside V_b; those do not meet T_ε.)

**(T3) Collar retraction.** For 0 < ε′ < ε ≤ ε₀ there is δ′ > 0 such that, over D̄_{δ′}(b) ∖ {b}, the tube T_ε deformation retracts onto T_{ε′} through a fibre-preserving deformation (each stage commutes with f). Reason: for |t − b| small the spheres S_r(p), ε′ ≤ r ≤ ε, are transverse to every stratum of V ∩ f^{-1}(t) (curve selection together with Thom's a_f condition, which holds for Whitney stratifications with V_b a union of strata by Briançon–Maisonobe–Merle 1994); integrate a controlled stratified vector field that is tangent to the fibres of f and decreases |w − p|. This is the standard proof that the Milnor fibration is independent of ε.

**(T4) Constancy along strata.** Let 𝒮 be a Whitney stratification of V with every V_b (b ∈ B) a union of strata. If p, p′ lie in one connected stratum S ⊂ V_b, then for a common small δ the sets Φ(p) and Φ(p′) defined in §3 agree. Reason: along a path in S the Milnor tubes form a locally trivial family (relative version of (T2)–(T3), via a_f and Thom's second isotopy lemma), so a monodromy-fixed component at p is carried to one at p′ inside the fibre V_q.

**(T5) Sections over a circle.** A locally trivial fibration E → S¹ with fibre M and monodromy h has a section iff h fixes a path component of M. Indeed a section through a point x of the fibre is a path in M from x to h(x), possibly after a homotopy.

(T1)–(T4) are cited. They are the only non-elementary inputs besides DPRM and Denef's theorem, and they are the weakest points of this note (§9).

---

## 2. Proof of (0.1)

A solution u ∈ C(C, C)^m gives s(z) := (z, u(z)) ∈ V, a continuous section. Conversely the coordinates of a section are a solution. ∎

---

## 3. The local lemma

Fix b ∈ B and a radius δ_b > 0 so small that D̄_{δ_b}(b) contains no other point of B. Let q be a point with 0 < |q − b| ≤ δ_b. For p ∈ V_b with Milnor radius δ(p) take q_p := b + δ(p)·(q − b)/|q − b|. Define Φ(p) ⊆ π₀(V_q) as the set of components of V_q that contain the radial transport (along the segment from q_p to q, which lies over the punctured disc where f is a fibration) of the image of some h_p-fixed component of M_p ⊆ V_{q_p}.

**Lemma 3.1.** Let 0 < r ≤ δ_b and let σ be a continuous section of f over the closed disc D̄_r(b) with σ(b) = p. Then the component of V_q (q at radius r, or transported radially) containing σ(q) belongs to Φ(p).

*Proof.* Take ε ≤ ε₀ and then 0 < r′ < min(r, δ(ε)) with σ(D̄_{r′}(b)) ⊂ B_ε(p), by continuity at b. On the circle |z − b| = r′, σ is a section of the Milnor fibration T_ε. By (T5) its values lie in an h_p-fixed component of the fibre. Transport radially to q along σ itself: σ restricted to the radial segment is a path in V over the segment, so the components match. ∎

**Lemma 3.2.** Let κ ∈ Φ(p). There is a continuous section σ of f over D̄_{r}(b), for some 0 < r ≤ δ_b, with σ(b) = p and σ(q′) in the radial transport of κ, where q′ is the point of the radius through q at distance r.

*Proof.*
1. Choose ε₀ ≥ ε₁ > ε₂ > ⋯ → 0 and δ₀ ≥ δ₁ > δ₂ > ⋯ → 0 such that δ_k ≤ δ(ε_k) and, by (T3), over D*_{δ_{k}} := D̄_{δ_k}(b) ∖ {b} there is a fibre-preserving deformation retraction H^k_t of T_{ε_{k−1}} onto T_{ε_k} (t ∈ [0,1], H^k_0 = id, H^k_1 ∈ T_{ε_k}, f∘H^k_t = f).
2. Scale 0. The fixed component κ₀ of M_p (the one defining κ) gives, by (T5), a section of T_{ε₀} over the circle |z − b| = δ₀. The punctured disc D*_{δ₀} deformation retracts onto that circle, so by homotopy lifting the section extends to a section σ₀ of T_{ε₀} over D*_{δ₀}.
3. Induction. Given a section σ_{k−1} of f over D*_{δ₀} whose values over D*_{δ_k} lie in T_{ε_{k−1}}, let λ_k : [δ_k/2, δ_k] → [0, 1] be linear with λ_k(δ_k) = 0, λ_k(δ_k/2) = 1, and put
 σ_k(z) := σ_{k−1}(z) for |z − b| ≥ δ_k,
 σ_k(z) := H^k_{λ_k(|z−b|)}(σ_{k−1}(z)) for δ_k/2 ≤ |z − b| ≤ δ_k,
 σ_k(z) := H^k_1(σ_{k−1}(z)) for |z − b| ≤ δ_k/2.
 This is continuous, still a section (H preserves fibres of f), equal to σ_{k−1} outside D_{δ_k}, and lies in T_{ε_k} over D*_{δ_k/2}. Shrinking, we may assume δ_{k+1} ≤ δ_k/2, so σ_k lies in T_{ε_k} over D*_{δ_{k+1}}, which is the hypothesis of the next step.
4. The σ_k stabilise on every set {|z − b| ≥ η > 0}. Their limit σ is a continuous section over D*_{δ₀} with σ(z) ∈ B̄_{ε_k}(p) for |z − b| ≤ δ_{k+1}. Setting σ(b) := p gives continuity at b.
5. On the outer circle σ = σ₀, which lies in κ₀; transport radially. Take r := δ₀. ∎

So: *a continuous local section through p exists iff Φ(p) ≠ ∅, and the components of V_q reached by local sections through p are exactly Φ(p).* Put Φ_b := ∪_{p ∈ V_b} Φ(p) ⊆ π₀(V_q).

---

## 4. Proof of Theorem 2 (global criterion)

Write B = {b₁, …, b_k}. If k = 0, f is a fibration over the contractible C, and a section exists iff V ≠ ∅ (lift the contraction). Assume k ≥ 1. Choose x₀ and arcs α_b as in the statement, ending at q_b with |q_b − b| = r_b, where r_b is small enough for Lemma 3.2 for each of finitely many representative points (see §5; for the proof of Theorem 2 any r_b ≤ δ_b works after radial transport). Let τ_b : π₀(V_{x₀}) → π₀(V_{q_b}) be transport along α_b (a bijection, since α_b ⊂ C ∖ B).

**Claim.** f has a continuous section iff there is c ∈ π₀(V_{x₀}) with τ_b(c) ∈ Φ_b for every b ∈ B.

*Necessity.* Let s be a section. Put c := the component of s(x₀). For b ∈ B, s|_{α_b} is a path from s(x₀) to s(q_b), so s(q_b) ∈ τ_b(c). By Lemma 3.1 applied to p := s(b) and σ := s|_{D̄_{r_b}(b)}, τ_b(c) ∈ Φ(s(b)) ⊆ Φ_b.

*Sufficiency.*
1. For each b pick p_b ∈ V_b with τ_b(c) ∈ Φ(p_b), and by Lemma 3.2 a section σ_b over a closed disc D̄_b := D̄_{r_b}(b) with σ_b(b) = p_b and σ_b(q_b) ∈ τ_b(c). Shrink so that the discs are disjoint and each α_b meets ∪ D̄_{b′} only at its endpoint q_b ∈ ∂D̄_b. (Shrinking the disc moves the endpoint radially; the component condition is preserved because σ_b itself gives the radial path.)
2. Let D_b^½ be the open disc of radius r_b/2 about b, Y := C ∖ ∪_b D_b^½, A_b := D̄_b ∖ D_b^½ (closed annuli), and L := ∪_b A_b ∪ ∪_b α_b.
3. **L is a strong deformation retract of Y.** Y is a planar surface with k boundary circles; π₁(Y, x₀) is free on the k loops "α_b, around ∂D_b^½, back". L is a connected graph-like complex homotopy equivalent to a wedge of k circles, and the inclusion L → Y sends those generators to those generators, so it is a π₁-isomorphism between spaces with contractible universal covers (one-dimensional homotopy types), hence a homotopy equivalence (Whitehead). For a CW pair this gives a strong deformation retraction (Hatcher, Cor. 0.20).
4. **Section over L.** On A_b use σ_b. On α_b: V|_{α_b} is trivial, so choose a path in it, over α_b, from a fixed point v₀ ∈ c ⊆ V_{x₀} to σ_b(q_b); it exists because σ_b(q_b) ∈ τ_b(c). The arcs share only x₀ and all start at v₀, so these pieces glue to a continuous section s_L over L.
5. **Extension over Y.** Y ⊂ C ∖ B, so f is a Hurewicz fibration over Y. Let ρ_t be a strong deformation retraction of Y onto L, ρ₀ = id, ρ₁(Y) ⊆ L, ρ_t|_L = id. Then s_L∘ρ₁ is a lift of ρ₁. By relative homotopy lifting for the CW pair (Y, L), lift the homotopy t ↦ ρ_{1−t} starting at s_L∘ρ₁ and stationary over L; its end lifts ρ₀ = id. That is a section s_Y over Y with s_Y|_L = s_L.
6. **Glue.** Define s := s_Y on Y and s := σ_b on D̄_{r_b/2}(b). They agree on the circles |z − b| = r_b/2 ⊂ A_b. Y and the closed half-discs form a locally finite closed cover of C, so s is continuous. ∎

Note what made this work: the base C ∖ B has *free* fundamental group and the end at infinity imposes no condition, so the k local problems interact only through the choice of one component c. The homotopy classes of the local sections (twisted conjugacy classes in π₁ of the fibre, which could carry word-problem complexity) never have to be compared.

---

## 5. Proof of Theorem 1 (the algorithm)

Input: P₁, …, P_s ∈ Q̄[z, u]. All objects below are semialgebraic over the real algebraic numbers, and the operations used are: quantifier elimination (Tarski–Seidenberg, Collins), computation of connected components of semialgebraic sets and of the component containing a given point, and computation of Whitney stratifications.

1. Compute B by (T1), and a Whitney stratification 𝒮 of V in which each V_b, b ∈ B, is a union of strata.
2. Choose x₀ and the arcs α_b as polygonal paths with rational vertices.
3. For each b ∈ B and each connected component of each stratum of V_b, pick a sample point p (real algebraic coordinates).
4. For each sample point p compute a Milnor radius: the set of r > 0 for which S_r(p) fails to be transverse to some stratum of 𝒮 is semialgebraic, and finite near 0 by curve selection, so ε(p) := half its smallest positive element (or 1) is computable; likewise the set of t near b for which f^{-1}(t) fails to be transverse to S_{ε(p)}(p) on some stratum is finite near b, giving δ(p). Let r_b be the minimum of δ(p) over the sample points of V_b, and of half the distance from b to B ∖ {b}.
5. Compute M_p = V ∩ B̄_{ε(p)}(p) ∩ f^{-1}(q) for q := b + r_b·e (e a fixed unit direction, the end direction of α_b), its components, and which of them are h_p-fixed: a component κ of M_p is fixed iff the component of the tube V ∩ B̄_{ε(p)}(p) ∩ f^{-1}(|z − b| = r_b) containing κ meets M_p only in κ. Record the components of V_q containing fixed components. By (T4) the union over sample points is Φ_b.
6. Compute π₀(V_{x₀}) and the transports τ_b (components of the semialgebraic set V|_{α_b}, intersected with the end fibres).
7. Answer "solvable" iff some c ∈ π₀(V_{x₀}) has τ_b(c) ∈ Φ_b for all b.

Correctness is Theorem 2 and (0.1). Each step terminates. No complexity bound is claimed. ∎

**Remark (more general one-dimensional bases).** The same proof works for C(U, C) with U ⊆ C a connected open semialgebraic set defined over Q̄, and for C(X(C), C) with X a smooth irreducible affine curve over Q̄, the constants being Q̄[X]. The only change: π₁(X(C) ∖ B) is still free, but besides the loops around the points of B it has further free generators γ_j (handles, extra ends, holes of U); a section over γ_j exists in component c iff the monodromy of γ_j fixes c. So the criterion becomes: some c, fixed by the monodromy of every γ_j, with τ_b(c) ∈ Φ_b for all b. Status: sketch (the spine of step 3 must be chosen to contain the boundary annuli; standard for surfaces with boundary).

---

## 6. Proof of Theorem 3 and Corollary 4

*Theorem 3.* Suppose G ↦ S_G is computable with (i) and (ii). Since C[z] ⊆ C(C, C), (i) gives: G solvable ⇒ S_G solvable in C(C, C). With (ii): G solvable ⇔ S_G solvable in C(C, C). By Theorem 1 the right side is decidable, so solvability of integer polynomial systems would be decidable, contradicting DPRM. ∎

*Corollary 4.* Let D := {n : S_n solvable in C(C, C)}, recursive by Theorem 1. Since R ⊆ C(C, C), A ⊆ D. Put E := D ∖ A = {n : S_n solvable in C(C, C) but not in R}. If E were recursive, A = D ∖ E would be recursive. ∎

So any undecidability proof for O(C), or for any ring in the interval, needs a non-recursive supply of instances that are topologically solvable but fail for non-topological reasons (Liouville/degree for C[z], Picard-type rigidity or growth for entire functions). In two or more variables the sandwich theorem produces instances whose negative cases are already topologically unsolvable; Theorem 3 says that this cannot happen in one variable.

---

## 7. Proof of Proposition 5

(a) *Not in O(C).* u and 1 − u are entire without zeros, so u omits 0 and 1, and by Picard's little theorem u is constant. But u(0) = 2 and u(1) = 3 (from the divisibility equations). Contradiction.
*In C(C, C).* Let φ : C → [0, 1] be continuous, φ ≡ 0 on |z| ≤ 1/3, φ ≡ 1 on |z − 1| ≤ 1/3 (Urysohn). Put u := 2 + φ, v := 1/u, w := 1/(1 − u); these are continuous since u takes values in [2, 3]. h₁ := (u − 2)/z is 0 on |z| ≤ 1/3 and continuous elsewhere; h₂ := (u − 3)/(z − 1) likewise. ∎

(b) *Not in C[z].* A unit of C[z] is a non-zero constant, but u(0) = 1 ≠ 2 = u(1).
*In O(C).* u := exp(z log 2), v := 1/u, h₁ := (u − 1)/z and h₂ := (u − 2)/(z − 1) are entire (removable singularities). ∎

The same argument as (a) gives systems solvable in C(C, C) but in no ring of holomorphic functions on C (Picard), and (b)-type systems separate C[z] from any ring containing a non-constant unit.

---

## 8. Relation to earlier work, novelty

- Denef (1978): H10 over R[z] with coefficients in Z[z] is undecidable for every domain R of characteristic 0; in particular over C[z].
- For O(C) with coefficients in Z[z] the problem is open. Undecidable for proper subrings: exponential polynomials (Garcia-Fritz–Pasten, arXiv 2004.00612) and entire functions of order ≤ ρ (Pasten, arXiv 2406.12791). The full first-order theory of O(C) is undecidable (R. Robinson 1951, as quoted by Pheidas–Vidaux). Several variables with an evaluation predicate: Pheidas–Vidaux (arXiv 1711.09412); their Question 1 concerns that predicate in two or more variables and is not addressed here.
- In two or more complex variables every ring between the polynomials and the continuous functions has undecidable H10 (sandwich theorem, earlier package of this repository). Real function rings: undecidable from real dimension 2 (word problem), decidable on curves (earlier packages of this repository).
- The topology of polynomial maps C^n → C via generic fibres, Milnor fibres at critical points and their embeddings into a reference fibre is classical (Neumann–Norbury and many others). Continuous roots of polynomials with continuous coefficients over compacta and continuous closures of ideals (Brenner; Fefferman–Kollár for linear equations) are adjacent but different questions.
- Light web searches (2026-12-07) found no statement of Theorem 1 or Theorem 3. No priority is claimed.

---

## 9. Weakest steps

1. **(T3) and (T4)**: the collar retraction and the constancy of the Milnor data along strata are standard in singularity theory but cited here, not proved. They are needed in the generality of a singular, possibly reducible V. If (T4) were in doubt, the algorithm would need a different way to enumerate the finitely many local types; the criterion (Theorem 2) would be unaffected, since it only uses (T2), (T3), (T5).
2. **Computability in (T1) and step 4 of §5**: relies on computable Whitney stratifications and on the finiteness of non-transversal radii near 0 (curve selection).
3. **Step 3 of §4**: the homotopy-equivalence argument for L ⊂ Y is elementary but written briefly.
4. The remark on general curves and open subsets is a sketch.

---

## 10. Open questions

1. **O(C)** with coefficients in Z[z]: open. Corollary 4 locates the difficulty in the continuous-but-not-holomorphic gap.
2. **Smooth and real-analytic** complex functions of one complex variable (C^∞(R², C), C^ω(R², C)) with the constant z: the global decoupling should survive; the local problem at a point of B becomes a jet problem. Open.
3. **Growth-restricted continuous rings** (continuous semialgebraic functions, continuous functions of polynomial growth): expected to have the same solvable systems as C(C, C); a proof needs a semialgebraic version of the constructions (semialgebraic Thom isotopy, Coste–Shiota; semialgebraic homotopy lifting). Open.
4. **Compact base.** For continuous sections of algebraic families over P¹ (or a compact Riemann surface) the boundary loops satisfy a product relation, and the local section classes must be compared: this becomes a twisted conjugacy or central-element triviality problem in π₁ of the generic fibre, which can be any finitely presented group (every finite simplicial complex is homotopy equivalent to a union of Q-linear affine subspaces, by the nerve theorem). Decidability is open; this is where undecidability could re-enter in one dimension.
5. **Added predicates.** With a predicate for constant functions, or with the conjugate z̄ as an extra constant, the arguments above do not apply.
