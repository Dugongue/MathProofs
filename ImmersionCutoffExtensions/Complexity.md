# Complexity inside and around the decidable range (even codimension c)

This file collects complexity results for smooth immersibility of closed m-manifolds in R^{m+c}, with c even. Each result is marked as proved (written informal proof), plausible, or open.

## 0. Input model

**Normal-map model.**
- The input is a finite simplicial set M, triangulating a closed oriented m-manifold.
- It comes with a simplicial map ν: M → Gr, classifying the stable normal bundle. Here Gr is a fixed finite triangulation of an oriented Grassmannian that approximates BSO through dimension m+1.
- The size is the number of simplices.

In the rational piecewise-polynomial C¹ model of Manin–Weinberger (§2.2.2), producing ν requires a subdivision controlled by Lipschitz bounds. Whether that subdivision is polynomial in the bit size has not been checked. So every "P" below means "P relative to computing the Gauss map" in that model.

**Unary characteristic numbers.** Every characteristic number is the pullback of a fixed cocycle on Gr, evaluated on the fundamental cycle. So |p_I(ν)[M]| ≤ C(m,c)·n, and all Pontryagin numbers are effectively unary. This rules out factoring-type hardness.

Manin–Weinberger (§1.4) note that their algorithms give no complexity information. We found no prior complexity result on immersibility.

## 1. Polynomial time below dimension 2c (proved, modulo the model)

**Theorem T1.** For every c ≥ 2, any fundamental group, and oriented M with m ≤ 2c−1, immersibility in R^{m+c} is in P.

**Proof.**
1. By Hirsch–Smale, immersibility is equivalent to lifting ν through BSO(c) → BSO.
2. Replace these by fixed finite simplicial models Y → B. Both are simply connected, and the homotopy fibre is (c−1)-connected.
3. Čadek–Krčál–Vokřínek, Theorem 1.3: for simply connected finite Y and B with d-connected homotopy fibre, the existence of a lift over a finite simplicial set X of dimension ≤ 2d+1 is decidable, in polynomial time when d is fixed.
4. Take d = c−1. Then dim X ≤ 2d+1 is exactly m ≤ 2c−1.

X is an arbitrary finite simplicial set, so no hypothesis on π1 is needed. This holds for either parity of c.

## 2. Explicit criteria in codimension 2 (proved)

**(a) m = 4.** A closed simply connected smooth M⁴ immerses in R⁶ iff its signature is even and its intersection form is indefinite or zero.

1. By Dold–Whitney, oriented stable bundles over a 4-complex are determined by w₂ and p₁.
2. A rank-2 lift is a class u ∈ H²(M; Z) that is characteristic and satisfies u² = p₁(ν)[M] = −3σ.
3. **Odd indefinite form**, p⟨1⟩ ⊕ q⟨−1⟩ with p, q ≥ 1. The characteristic vectors are the all-odd vectors, and their norms fill σ + 8Z. So the condition is −3σ ≡ σ (mod 8), that is, σ even.
4. **Even indefinite form**, aE₈ ⊕ bH with b ≥ 1. Write u = 2x; then x² = −3σ/4 must be represented. By Rokhlin, 16 | σ, so this number is even, and H represents every even number. The answer is always yes.
5. **Definite form with b₂ > 0.** By Donaldson the form is ±I. Then u² has the sign of σ, while −3σ has the opposite sign. The answer is always no.
6. **b₂ = 0.** u = 0 works.

Checking the criterion is integer linear algebra, so it is in P.

Sanity checks:
- CP² does not immerse in R⁶, the classical case.
- K3 and CP² # −CP² do immerse.

**(b) m = 5.** A closed simply connected smooth M⁵ immerses in R⁷ iff W₃(M) = 0.
1. [M, BSpin] = H⁴(M; Z) = 0.
2. So w₂: [M, BSO] → H²(M; Z/2) is injective.
3. BSO(2) = CP^∞, so a lift exists iff w₂ has an integral lift.

The Wu manifold does not immerse in R⁷. So in codimension 2 the whole decidable range m ≤ 5 is in P.

## 3. The structure at m = 2c (plausible)

Let M be closed and simply connected, of dimension 2c, with Λ = H^c(M; Z)/torsion and unimodular intersection form Q. In polynomial time one can compute the following.
- A finitely generated abelian group A of lifts of ν to the last stable Postnikov stage. This uses the group structure of Čadek–Krčál–Vokřínek, Thms 4.13–4.16.
- An affine Euler-class map u: A → Λ, with image u₀ + U′, where L·Λ ⊆ U′ ⊆ 2Λ for a constant L = L(c).
- The unary integer P = p_{c/2}(ν)[M].
- A quadratic map τ: A → T into a fixed finite group.

**Claim.** M immerses iff ∃a ∈ A with Q(u(a)) = P and τ(a) = 0.

The fibre SO/SO(c) has rational homotopy only in degrees c, 2c−1 and 4k−1 ≥ 2c+3. A 2c-manifold has one top cell, so there is a single unstable obstruction in π_{2c−1}(SO/SO(c)). Rationally that obstruction is u² − p_{c/2}(ν). **Not checked:** that the first unstable k-invariant, pulled back along the stable lift group, is a polynomial map of degree ≤ 2 computable in polynomial time.

**Consequences.**
- **Definite Λ: in NP.** Q(u) = P ≤ Cn forces u to be short.
- **Indefinite Λ.** NP membership would follow from polynomial-bit small-solution bounds. This is plausible, but not checked.
- **The torsion condition τ alone is never hard.**

**Lemma F (proved).** Fix k, D and e. Deciding whether k given polynomials F₂^N → Z/2^e of degree ≤ D have a common zero is in P.

Proof:
1. Rewrite each equation as e bit-equations of bounded degree.
2. A common zero exists iff the multilinear reduction of Π_j(1 + g_j) is a nonzero polynomial.
3. That polynomial has bounded degree and can be expanded in time O(N^{deg}).

Odd primes are handled the same way, using 1 − g^{p−1}.

**Contrast with source complexes.** For lifting problems over finite complexes, torsion Whitehead pairings can give NP-completeness, because a complex can have many top cells. A closed manifold has one top cell, so the torsion part collapses to P. Hardness at m = 2c can only come from the single integral quadratic over the middle lattice, together with linear parity constraints.

## 4. One definite quadratic equation is strongly NP-complete (proved)

**Lemma Q.** Deciding Q′(z) = N, for a positive definite integral quadratic form Q′ with polynomially bounded entries and unary N, is strongly NP-complete. No congruence condition is needed.

**Membership.** Q′(z) = N bounds z.

**Hardness**, from positive 2-in-4-SAT. This is NP-complete by Schaefer's theorem, because "exactly two of four" is not 0- or 1-valid, Horn, dual-Horn, bijunctive or affine.
1. Pad so that the number of variables n is ≡ 1 (mod 4).
2. Let A be the clause–variable 0/1 matrix and G = I + AᵀA.
3. Set Q′(w, x₀) = xᵀGx with x = 2w + x₀·**1**, and ask whether Q′ = n.

**(⇐)** A satisfying y ∈ {±1}^n has Ay = 0. Take x₀ = 1 and w = (y − **1**)/2.

**(⇒)** Every coordinate of x is ≡ x₀ (mod 2).
- If x₀ is even, then Q′ ≡ 0 (mod 4), which differs from n.
- So x is all odd, and |x|² ≥ n. Equality forces x ∈ {±1}^n and Ax = 0, which is a satisfying assignment. ∎

## 5. NP-hardness at m = 2c+1 with π1 = Z (proved, normal-map model)

**Theorem.** For every even c ≥ 2, immersibility in R^{3c+1} of closed orientable (2c+1)-manifolds with π1 = Z is NP-hard under polynomial-time many-one reductions.

**Proof outline.** Apply the construction of [AnyFundamentalGroup.md](AnyFundamentalGroup.md) §3 with one row (s = 1) to the instances of Lemma Q. Two changes make it explicit and polynomial.

**1. A finite block library.** The library depends only on c, and each block is triangulated once:
- the variable block (S^c × S^{c+1}) minus a ball;
- chain cells, which realise an embedded c-sphere representing ±m[S^c] with O(m) cells;
- the torus summand (S^c × S^c) minus a ball;
- the anchor P_* minus a ball. It carries a fixed Gauss map that is constant outside one top ball, and core spheres split into two colour classes, which is possible because the E8 tree is bipartite;
- necks;
- surgery replacements cone(Σ) × S^c, of size O(m).

**2. Explicit routing of the tubes.** The 2T tubes, where T is the number of nonzero coefficients, run inside a box [0, 3E]³ × [0,1]^{2c−2}. Arc e is the polygonal path

(a_e,0,0) → (a_e,0,3e) → (a_e,3e,3e) → (b_e,3e,3e) → (b_e,0,3e) → (b_e,0,0).

Distinct arcs stay at distance ≥ 1, so unit tubes around them are disjoint. The box needs O(T³) unit cubes.

**Framings.** Framings are additive under tube sum. They are automatic unless c ≡ 0 (mod 8); in that case each block type uses one of two fixed library framings.

**The output** is just (M, ν). The map h: M → X appears only in the correctness proof, so the certificate search of the general construction is not needed.

**Size.** O(r + T + K·A + B) blocks, where:
- r is the number of variables;
- A = Σ|a_il|;
- B = |N|;
- K is a constant depending on c.

Unary coefficients are legitimate because Lemma Q is strongly NP-complete.

**Promise checks.**
- π1(M) = Z, since the anchor is (c−1)-connected and the surgeries have index c+1 ≥ 3.
- b_1 = 1.

**For review:**
- the c ≡ 0 (mod 8) framing constants;
- a polynomial-size description in the C¹ model of Manin–Weinberger. Each block has a fixed rational C¹ description and the gluings are affine, so this is plausible.

## 6. NP membership at m = 2c+1, b_1 = 1 (open)

**Proposition (exponential Euler classes).** For every even c ≥ 2 there are closed orientable (2c+1)-manifolds M_n with these properties:
- π1(M_n) = Z;
- the size of M_n is O(n);
- M_n immerses in R^{3c+1};
- for every oriented rank-c bundle F stably equal to ν, |⟨e(F), S_A⟩| ≥ (2+√3)^{2^{n−1}} on a fixed sphere S_A.

Exhibiting the Euler class is therefore never a polynomial certificate.

**Construction.**
1. Take the variables x_A, x_{B_0}, …, x_{B_n} and the row x_A² − 3x_{B_n}² = 1.
2. Add surgeries on the classes S_{B_{i+1}} − 2S_{B_i}. These are linear relation surgeries.
3. On the complex side, attach (c+1)-cells along ι_{B_{i+1}} − 2ι_{B_i}. The bundle extends over them because π_{c+1}BSO(c) → π_{c+1}BSO is onto.

So M_n immerses iff x² − 3·4^n·y² = 1 is solvable.

**Arithmetic.** The solutions are x + Y√3 = ±(2+√3)^j. For n ≥ 2, 2^n | Y_j exactly when 2^{n−1} | j. ∎

**This family is still in NP.** Take j in binary as the certificate, and check Y_j ≡ 0 (mod 2^n) by repeated squaring. So membership needs succinct certificates, in the style of Lagarias, not small solutions.

**Partial membership (proved, modulo a polynomial-time test of coset admissibility).** Reduce the quadratic part modulo its radical.
- **Definite quadratic part:** in NP.
- **Quadratic part of rank ≤ 2:** in NP. The equation is a binary inhomogeneous quadratic with congruence conditions, covered by Lagarias, *Succinct certificates for the solvability of binary quadratic Diophantine equations*, [arXiv:math/0611209](https://arxiv.org/abs/math/0611209), Thm 1.2(i).
- **Bounded rank ≥ 3 with unary coefficients:** plausible, by Dietmann-type small-solution bounds. Linear terms and congruences are not covered by those bounds.
- **General case:** open. It is equivalent to an NP certificate theory for one inhomogeneous integral quadratic with congruences in unboundedly many variables. We did not find one in the literature.

## 7. Simply connected, m = 2c: where NP-hardness would have to come from

**Parity obstruction (proved).** Let c ≡ 2 (mod 4), c ≥ 6, and let M^{2c} be closed and oriented with H_2(M; Z/2) = 0. Then x·x is even for every x ∈ H^c(M; Z).

Proof:
- The Adem relation Sq²Sq^{c−2} = C(c−3, 2)·Sq^c + Sq^{c−1}Sq¹ holds with C(c−3, 2) odd.
- So ρ(x)² = Sq²Sq^{c−2}ρ(x).
- The middle class lies in H^{2c−2}(M; Z/2) ≅ H_2(M; Z/2) = 0. ∎

**Even lattices still carry NP-hardness (proved).** EVEN-AFFINE-NORM asks, for Λ = E8^a, F₂-linear checks on Λ/2Λ with syndrome s, and unary T, whether ∃z ∈ Λ with the checks satisfied and |z|² = T. It is strongly NP-complete.
- **Inhomogeneous case, from X3C.** Use one E8 block per triple, with each block's class forced into {0, r̄} for a root r. Add one check per element and ask for T = 2q.
- **Homogeneous case (s = 0)**, from Vardy's minimum-distance theorem (IEEE Trans. IT 43, 1997). Replicate each coordinate 4 times and ask for T = 8w + 4. This uses that a chosen block has norm ≡ 2 (mod 4) and realises 2, 6, …

**Sign constraint (proved).** Suppose p_i(M) = 0 for 0 < i < c/2. Then Hirzebruch gives σ = s_k·p_k(τ)[M] with s_k > 0, so the target P = −σ/s_k has the sign opposite to Q(u). Such M never immerse. Hard instances therefore need nonzero intermediate Pontryagin classes.

**Connected sums are useless (proved, modulo τ).** If M is a connected sum of pieces of bounded middle rank, a knapsack dynamic program over the unary budget decides the instance in polynomial time.

**Open existence question.** Given S ∈ F₂^{k×8a}, construct, in polynomial size, a closed simply connected smooth M^{2c} with:
- free cohomology in degrees 0, c−2, c, c+2, 2c;
- H^c ≅ ±E8^a;
- Sq²: H^{c−2}(Z/2) → H^c(Z/2) equal to S;
- suitable Pontryagin classes.

The handle construction works up to one point: whether the boundary of the (c−2)- and c-handlebody is diffeomorphic to #(S^{c−2} × S^{c+1}) for suitable framings. By Thom, Sq²(PD[Z]) = PD i_*(w_2(Z) ∩ [Z]). So the checks must come from c-submanifolds with w_2 ≠ 0, such as CP² × S^{c−4}.

## 8. Minimal hard data at m ≥ 2c+2

**Fixing too much makes the problem decidable (proved).**
- Within a fixed tangential homotopy type, immersibility is constant.
- With the homotopy type and the rational Pontryagin classes both fixed, only finitely many stable classes remain, so the problem is decidable.

**Fixing either one alone is not enough (proved).**
- The base theorem fixes the homotopy type.
- Homogenising the Diophantine system fixes the rational data instead:
  - rows Σ a x x − b_j x_d x_e = 0;
  - an anchor row x_d x_e = 1;
  - the input parameter moved into the coefficients.

  This gives, for every m ≥ 2c+2, a computable family V_t that immerses iff t halts. In this family, p_{c/2}(ν) is the pullback of one fixed class, and all lower rational Pontryagin classes vanish.

**Stabilisation (partial).** c.e.-completeness persists for V_t # (S^c × S^{m−c}). Open: whether the hard family can be chosen with all stabilised members pairwise diffeomorphic.

## Summary (even c)

| m | π1 | Complexity |
|---|---|---|
| ≤ 2c−1 | any | P |
| 2c | trivial | decidable; NP for definite middle form; c = 2: P; hardness open (§7) |
| 2c+1 | trivial | decidable; P plausible (one top obstruction in a fixed finite group, Lemma F) |
| 2c+1 | Z (b_1 = 1) | decidable and NP-hard; NP membership open |
| 2c+1 | b_1 = 2 | open ([TwoQuadraticEquations.md](TwoQuadraticEquations.md)) |
| 2c+1 | b_1 ≥ s₀ | c.e.-complete |
| ≥ 2c+2 | trivial | c.e.-complete |
