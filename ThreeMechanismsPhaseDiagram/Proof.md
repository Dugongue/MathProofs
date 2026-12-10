# Three mechanisms and the phase diagram (rank, terms, ring): proofs

Status: informal, not independently audited.

## 0. Setting and the phase diagram

R is a commutative ring with 1. B_r is the standard pairing on R^r, B_r(u, v) = Σ_b u_bv_b. A *t-term B_r-system* has unknown rows u_i ∈ R^r, unknown columns v_j ∈ R^r and equations Σ_{k ≤ t} a_k B_r(u_{i_k}, v_{j_k}) = c with a_k, c ∈ R given (integers when R = ℤ). One-term systems with right sides in R are exactly matrix completion with a pinned identity block (Lemma 4.1 of FixedObjectUniversalityForDecisionProblems; over a domain, rank is taken over the fraction field and the factorisation through the anchor block is integral). H10(R) denotes solvability of polynomial systems over R.

Every t-term system is a polynomial system, so all problems below reduce to H10(R); "≡ H10(R)" means the converse reduction also holds.

**Phase diagram.**

| ring | t = 1, r = 1 | t = 1, r = 2 | t = 1, r ≥ 3 | t ≥ 2, r ≥ 1 |
|---|---|---|---|---|
| ℤ | decidable [FO 4.2] | decidable [Theorem A] | fixed universal pattern [FO 4.3; for every integral form: RankLaw 2.1]; ≡ H10 [Shitov] | fixed universal pattern (Thm 1.1) |
| field k, ∣k∣ ≥ 8 | polynomial time (Thm 4.1) | ≡ ∃Th(k) (Thm 3.1) | ≡ H10(k) [Shitov] | ≡ H10(k) (Thm 1.1) |
| domain R ⊇ field k, ∣k∣ ≥ 8, retraction R → k (e.g. ℚ[t], ℚ[x, y]/(f) with a rational point) | open in general | ∃Th(k)-hard (Thm 3.1); undecidable for k = ℚ | ≡ H10(R) [Shitov] | ≡ H10(R) (Thm 1.1) |
| ℤ[1/p], O_K with infinitely many units | decidable for ℤ[1/p] (Thm 4.2) | **open** (predicted undecidable, Conj. 5.2) | ≡ H10(R) [Shitov] | ≡ H10(R) (Thm 1.1) |
| ℤ[i] and other rings with finite unit group (ℤ[t], F_q[t]) | decidable for ℤ[i] (Thm 4.2) | **open here** (predicted decidable, Conj. 5.2) | ≡ H10(R) [Shitov] | ≡ H10(R) (Thm 1.1) |
| any R, one argument fixed (affine) | decidable over ℤ, every r and t [FO 3.1] | | | |

FO = FixedObjectUniversalityForDecisionProblems; Theorem A = RankTwoIntegerMatrixCompletionIsDecidable (first in ManinAIFrontiers/completion); RankLaw = RankLawForIntegralBilinearForms; Shitov = arXiv 1611.01559, Theorem 7 (rank-three completion over R ⊂ S ≡ polynomial systems over S). By Bhargava–Burungale (ℤ Diophantine in ℚ) and Koymans–Pagano (H10 undecidable for every infinite finitely generated ring, arXiv 2412.01768), "≡ H10" means undecidable in every row except possibly fields with decidable existential theory (ℝ, ℂ, ℚ_p, finite fields), where it means "as hard as the existential theory".

Over ℤ the diagram collapses to: **decidable iff one term and rank ≤ 2**. Over a field: **easy iff one term and rank 1**.

## 1. The terms axis: two terms are already enough in rank one

### Theorem 1.1
Let R be an integral domain. Two-term B_1-systems are ≡ H10(R). Over R = ℤ there is a fixed universal two-term pattern (two right sides e, n). Consequently two-term B_r-systems are ≡ H10(R) for every r ≥ 1 (pin coordinates 2, …, r to 0), and over ℤ two-term systems for every nonzero integral bilinear form have a fixed universal pattern.

*Proof.* *Frame.* Unknown row E and column F with EF = 1 (one term). Then E is a unit; the substitution u ↦ E^{−1}u on rows, v ↦ Ev on columns preserves all products and makes E = F = 1. So: every row value x = x·F can be used as a linear term, and so can every column value.

*Available relations* (each is one equation with at most two terms):
- copy: x_row·F − E·x_col = 0 (so every value is available on both sides);
- product: x_row·y_col − z_row·F = 0, i.e. z = xy;
- two-variable linear: a·x·F + b·y·F = c, in particular y = x + 1 and y = x + 2 and y = −x;
- constant pins: x·F = c, and the parameter pins x·F = e, x·F = n.

*Addition is existential.* J. Robinson's identity: in any commutative ring

  (xz + 1)(yz + 1) − (z²(xy + 1) + 1) = z(x + y − z).

So in a domain, the relation P(x, y, z): "(xz + 1)(yz + 1) = z²(xy + 1) + 1" holds iff z = 0 or z = x + y, and P is a conjunction of products and successors (a = xz, b = a + 1, c = yz, d = c + 1, f = xy, g = f + 1, h = zz, k = hg, bd = k + 1). Now

  P(x + 1, y, z + 1) ∧ P(x + 2, y, z + 2)  ⟺  z = x + y.

(⇐ is clear. ⇒: the first conjunct gives z = −1 or z = x + y, the second z = −2 or z = x + y; −1 ≠ −2 in every ring with 1 ≠ 0.) The shifts x + 1, z + 1, … are two-variable linear relations.

So every system of equations of the forms z = x + y, z = xy, z = c is expressible, which is H10(R). Over ℤ apply this to the system 𝒮 of Lemma 1.1 of FO (parameters only in z_E = E, z_N = N): the result is a fixed two-term pattern with right sides e and n in two pins.

For a nonzero integral form B: by the Smith reduction (RankLaw §0) B(u, v) = Σ d_bu_bv_b with d_1 ≥ 1; pin all coordinates except the first to 0 by frame pins with right side 0, and use frame value B(E, F) = d_1 and right sides multiplied by d_1. ∎

Remark. Theorem B of the rank-two package ("two- or three-term systems on ℤ² universal") is sharpened: two terms suffice, already in rank one. The identity is J. Robinson's (J. Symbolic Logic 14 (1949)), used there to define addition from multiplication and successor.

## 2. The rank axis

### Theorem 2.1
For every commutative ring R and every r ≥ 3, one-term B_r-systems are ≡ H10(R).

*Proof.* Shitov, arXiv 1611.01559, Theorem 7 (rank-three completion over R ⊂ S ≡ polynomial systems over S), with R = S; rank r > 3 by adjoining a pinned identity block with prescribed zero cross entries. Alternatively, the carrier construction of FO Theorem 4.3 is ring-independent: the frame E Fᵀ = I gives E ∈ GL_3(R), which normalises to I, and every link, product and sum gadget only uses the pins 0, 1 and the relations x + y + 1 = 1, xy′ + w + 1 = 1. ∎

Over ℤ, the fixed-pattern version holds for every integral form of rank ≥ 3 (RankLaw, Theorem 2.1).

### Proposition 2.2 (why rank two cannot carry the construction)
In a one-term system over B_2 with a normalised frame, call a coordinate of an unknown vector *pinned* if some equation fixes it against a frame vector. An equation between a row u and a column v is affine in the unknowns iff every coordinate product u_bv_b has a pinned factor. Hence: (i) a vector with both coordinates unpinned (the only place where the result of a product xy can sit together with a second variable, as in (x, 1)·(y, w) = xy + w) enters affine equations only against a fully pinned (constant) vector, which relates its own two coordinates and nothing else; (ii) every other equation involving it is bilinear in unknowns. So the output w of a product can never be transported by an affine link. In rank 3 the third coordinate is pinned on both sides and (0, 1, s)·(y, w, 1) = w + s reads w off (FO 4.3); with two terms the output goes into the second term z·F (Theorem 1.1); over a field, xu = 1 transports x^{−1} across (Theorem 3.1). These are the only three readout mechanisms in the constructions, and the phase diagram is the statement that each of them is necessary and sufficient in its row of the table, for the rings where the diagram is filled.

This proposition is an explanation of the constructions, not a decidability proof; decidability of the rank-two cell over ℤ is Theorem A.

## 3. The ring axis: invertibility as the third mechanism

### Theorem 3.1
Let R be an integral domain containing a field k with |k| ≥ 8, and assume there is a ring homomorphism ρ : R → k with ρ|_k = id. Then the existential theory of k (ring language with 0, 1) many-one reduces to rank-2 completion over R with a pinned I_2 and all specified entries in {0, 1, −1}. In particular rank-2 completion is undecidable over ℚ[t_1, …, t_m] and over the coordinate ring of every geometrically integral affine ℚ-variety with a rational point; it is ∃ℝ-hard over ℝ[t].

*Proof.* The gadgets below are the field construction for rank-two completion (they appear in the companion analysis of the ℤ-versus-ℚ contrast in this release); we re-derive them and observe that they only ever use inverses of the scalars they create.

*Step 1 (over k).* An existential formula over k becomes, in polynomial time, a system of gates z = x + y, z = xy, z = 1 (standard; atoms f = 0 and their negations are handled with auxiliary bits b(b − 1) = 0, bf = 0, (1 − b)(fw − 1) = 0). Replace every scalar x by x⁺ − x⁻ with both nonzero (possible in k: choose x⁻ ∉ {0, −x}). An addition gate becomes x⁺ + y⁺ + z⁻ = x⁻ + y⁻ + z⁺ and a multiplication gate x⁺y⁺ + x⁻y⁻ + z⁻ = x⁺y⁻ + x⁻y⁺ + z⁺; each side is accumulated from a fresh nonzero start s by binary additions all of whose partial sums are nonzero (at most seven forbidden values, and |k| ≥ 8). The result is a *nonzero gate system*: gates z = x + y, z = xy, z = 1, with the requirement that every label is nonzero, solvable over k iff the formula holds in k.

*Step 2 (gadgets).* Rows and columns in R², entry = u_1v_1 + u_2v_2; anchor rows and columns e_1, e_2 (pinned I_2), so a single entry against an anchor pins a coordinate to 0 or 1. Fixed vectors (1, 1), (1, −1), (−1, 0), (0, −1) on both sides are pinned with entries in {0, 1}. For each label x:
- row R_x = (x, 1); column U_x = (u, 0) with R_x·U_x = 1. **This forces x ∈ R^× and u = x^{−1}.**
- row D_x = (d_1, d_2) with D_x·(1, −1) = 0, D_x·U_x = 1: forces D_x = (x, x); column V_x = (0, v) with D_x·V_x = 1: v = x^{−1};
- column K_x = (−1, k) with R_x·K_x = 0: k = x; row Q_x = (0, w) with Q_x·K_x = 1: w = x^{−1}; column L_x with (1, −1)·L_x = 0, Q_x·L_x = 1: L_x = (x, x); row P_x = (s, 0) with P_x·L_x = 1: s = x^{−1}.
A new row is forced to have first or second coordinate x by an entry 1 against U_x or V_x; a new column likewise via P_x or Q_x.
- z = xy: a row forced to (x, z), a column forced to (y, −1) (last coordinate by an entry 1 against the fixed row (0, −1)), entry 0.
- z = x + y: labels u′, v′ with u′z = x, v′z = y (multiplication gadgets), a row forced to (u′, v′), entry 1 against the column (1, 1). Since z is a unit, u′ + v′ = 1 gives x + y = z.
- z = 1: pin both coordinates of R_z.

*Step 3 (correctness over R).* If the formula holds in k, the nonzero gate system has a solution in k^× (for addition put u′ = x/z, v′ = y/z, nonzero), all gadget vectors lie in k² ⊆ R², and filling the free entries with the pairings gives a completion of rank ≤ 2. Conversely a completion of rank ≤ 2 over R factors through the anchor block with integral factors, so all gadget equations hold in R; the gadgets force every label to be a unit of R satisfying the gates, so the original polynomial system has a solution in R; applying ρ gives a solution in k, so the formula holds in k.

For the examples: evaluation at a rational point is a retraction onto ℚ; ∃Th(ℚ) is undecidable by Bhargava–Burungale (ℤ is Diophantine in ℚ). ∎

**What the theorem isolates.** Over ℤ the same gadgets collapse (every label is ±1), which is the precise point where the field reduction does not contradict Theorem A. The proof shows that only the **units** of R are used; so the size of R^× (not the structure of SL_2(R)) is what feeds the gadgets. For ℤ[1/p] the gadget system is a system of S-unit equations with addition gates, which has finitely many solutions; the gadget method therefore says nothing there.

## 4. Rank one, one term

### Theorem 4.1
Over a field, one-term B_1-systems are decidable in polynomial time.

*Proof.* Equations u_iv_j = c_ij. Let G⁺ be the bipartite graph of edges with c ≠ 0. Using the symmetry (u, v) ↦ (λu, λ^{−1}v) on each component of G⁺, set one vertex to 1 and propagate v_j = c_ij/u_i, u_i = c_ij/v_j; the system is solvable iff propagation is consistent on every component and no edge with c = 0 joins two vertices of G⁺ (vertices outside G⁺ are set to 0, which satisfies every zero edge at them). ∎

### Theorem 4.2
Over every principal ideal domain R with computable ideal arithmetic, in particular ℤ, ℤ[i], ℤ[1/p], one-term B_1-systems are decidable.

*Proof.* As in 4.1, on a component of G⁺ fix a root vertex; every vertex value is λa (rows) or λ^{−1}b (columns) for the root value λ and fixed nonzero a, b in the fraction field. Integrality of all vertex values says (λ) ⊆ ∩(a)^{−1} and (λ) ⊇ (b) for every such b; between two nonzero fractional ideals of a Dedekind domain there are finitely many, so there are finitely many candidate ideals (λ), each giving λ up to a unit ε. Replacing λ by ελ multiplies row values by ε and column values by ε^{−1} on that component (or the reverse), which preserves integrality and all equations. So one candidate per ideal suffices, and the check is finite. ∎

## 5. The law

### Theorem 5.1 (the three mechanisms, as proved)
For the standard pairing and the rings in the filled cells of the table: a one-term or multi-term B_r-system class over R is as hard as H10(R) (or ∃Th(R)) as soon as one of the following holds, and in every filled cell where none holds it is decidable:
(M1) t ≥ 2 (a second term) — Theorem 1.1;
(M2) r ≥ 3 (a third, affine coordinate; the unipotent radical of the Borel subgroup of SL_r is the non-abelian Heisenberg group) — Theorem 2.1;
(M3) r ≥ 2 and R has a subfield of units with a retraction (invertibility: the torus of SL_2(R) acts on the root group R by multiplication with an infinite group of units) — Theorem 3.1.
The decidable cells are ℤ with (t, r) ∈ {(1, 1), (1, 2)} and fields and PIDs with (1, 1).

### Conjecture 5.2 (Borel criterion)
Let R be a finitely generated integral domain with H10(R) undecidable and r ≥ 2. One-term rank-r completion over R is decidable iff the Borel subgroup of SL_r(R) is virtually abelian, i.e. iff r = 2 and R^× is finite.

*Evidence.* ℤ (Theorem A); r ≥ 3 (Theorem 2.1); domains with a subfield of units and a retraction (Theorem 3.1, units infinite). Earlier unpublished notes of this project report rank-2 completion NP-complete over the five norm-Euclidean imaginary quadratic rings; their unit groups are finite and their SL_2 are Bianchi groups, which are not virtually free. If that is right, it separates the Borel criterion from the alternative candidate "rank 2 decidable iff SL_2(R) virtually free", in favour of the Borel criterion. *Test cells*: ℤ[1/p] and ℤ[(1 + √5)/2] (units infinite, predicted undecidable; the Borel subgroup contains ℤ[1/p] ⋊ ℤ, a Baumslag–Solitar group BS(1, p²), whose own Diophantine problem is reported open); ℤ[t] and F_q[t] (units finite, predicted decidable).

### Remark 5.3 (affine ceiling)
If one argument of every pairing is a fixed constant vector, every system is affine and every answer set with linear parameters is a coset or semilinear (FO Theorem 3.1). So the minimal universal mechanism needs both arguments unknown plus one of (M1)–(M3).

## 6. Quadratic forms: binary versus ternary
A single quadratic equation over ℤ in any number of variables is decidable (Siegel; effective versions by Grunewald–Segal) — we have not opened these sources and cite them only as background. Systems of quadratic equations are ≡ H10. Theorem 1.1 shows that already systems of *two-term bilinear* equations reach H10. The binary/ternary threshold for one-term data is RankLaw: realisation of partial Gram/cross-Gram data in a fixed lattice is decidable for rank ≤ 2 and universal for rank ≥ 3. So the classical slogan "binary forms are governed by reduction theory and class groups, forms in ≥ 3 variables are not" has an exact counterpart for families of vectors with prescribed pairings: SL_2(ℤ) is virtually free, the pair group of a rank-3 form is not, and the third coordinate is exactly the affine readout slot (M2).
