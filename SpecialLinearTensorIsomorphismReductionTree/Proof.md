# Proofs: the reduction tree of Open Question 1.9

Status: informal, not independently audited. Edges marked **(new)** are proved here. Edges marked **(cited)** are theorems of earlier packages. For those we recheck the statement and the step we use, not the whole proof.

## 0. Conventions

- F = F_q, with q given in binary, and m = q − 1.
- A 3-tensor of format (n_1, n_2, n_3) is T ∈ V_1 ⊗ V_2 ⊗ V_3 with V_i = F^{n_i}.
- G = GL_{n_1} × GL_{n_2} × GL_{n_3} acts by (g_1, g_2, g_3)·T. This is the TI_G action of CGQTZ (arXiv 2306.03135, §1, "Complexity classes TI_G").
- TI_SL asks for a transporter in SL_{n_1} × SL_{n_2} × SL_{n_3}. TI^S asks for one with det g_i = 1 for i ∈ S. So TI^∅ = TI and TI^{123} = TI_SL.
- For a transporter g write d_i = det g_i and π(g) = d_1d_2d_3. In general formats π is replaced by π_fmt = ∏ d_i^{L/n_i}, L = lcm(n_i).
- "≤" means a polynomial-time Turing reduction, randomised with bounded error unless stated otherwise.

OQ 1.9 is the statement "TI_SL ≤ TI over every F_q". For the converse, TI ≤ TI_SL holds by zero padding: one zero slice frees a mode (ScalarAbsorptionLaw…, Theorem 3.2).

**Almost-everywhere version.** OQ_ae(n, q) asserts that there is a PPT TI-oracle machine A and exceptional sets E_n of n × n × n tensors with |E_n| / q^{n³} negligible in n, such that A is correct with probability ≥ 2/3 on every pair (T, T′) with T ∉ E_n. This is the "almost every orbit, worst case inside the orbit" notion of ChargePseudorandomnessForSpecialLinearTI, Theorem 2.

**Charge.** The charge of (T, T′) is the class of det g₀ in (F*)³ / det Aut(T). Every Aut(T) contains the scalar kernel K = {(λ, μ, ν) : λμν = 1}. Strongly rigid means Aut(T) = K.

## 1. Routing

**Lemma 1.1 (routing).** Let the instance space be partitioned into classes 𝒞_1, …, 𝒞_r. Suppose:
- membership of T in 𝒞_j is decidable in (randomised) polynomial time with a TI oracle, and
- TI_SL ≤ TI on each 𝒞_j.

Then TI_SL ≤ TI. If membership is not decidable but each branch algorithm is self-certifying (it never answers wrongly and abstains off its class), the conclusion also holds on ∪𝒞_j.

*Proof.* Route, or run all branch algorithms and take any non-abstaining answer. ∎

The routable nodes below are: field size, format, conciseness and minimal rank. Rigidity is **not** a routable node: recognising Aut(T) = K is a tensor-automorphism problem with no known polynomial algorithm, even with a TI oracle. So rigidity enters only through the almost-everywhere version (Section 5).

## 2. The routable part of the tree (worst case, all inputs)

### Edge F2 (q = 2): closed (new, trivial)

F_2* = 1, so SL_n(F_2) = GL_n(F_2) and TI_SL = TI over F_2.

### Edge Z (zero tensor or a mode of dimension 1): closed in deterministic polynomial time (new)

T = 0 is trivial. Suppose n_3 = 1, so T is an n_1 × n_2 matrix M and (g_1, g_2, c)·M = c·g_1 M g_2ᵀ, with g_3 = c ∈ F*.

1. By the concise-core edge (C below), pass to the core: an invertible r × r matrix N (r = rank M), with S′ = S ∩ ({1 : r = n_1} ∪ {2 : r = n_2} ∪ {3}).
2. Aut(N) = {(x, c^{−r}x^{−1}, c)} on determinants. Indeed c g_1 N g_2ᵀ = N forces det g_2 = c^{−r} det(g_1)^{−1}, and every x, c occurs (take g_1 = diag(x, 1, …, 1)).
3. One transporter is g₀ = (I, (N^{−1}N′)ᵀ, 1), with det g₀ = (1, δ, 1) and δ = det N′ / det N.
4. TI^{S′} holds iff (1, δ, 1)·(x, c^{−r}x^{−1}, c) is 1 on S′ for some x, c. Case analysis:
   - S′ ∌ 1 or S′ ∌ 2: always solvable.
   - S′ = {1, 2}: holds iff δ ∈ F*^r.
   - S′ = {1, 2, 3}: holds iff δ = 1.
   - Smaller S′: always solvable.

   Test δ ∈ F*^r by δ^{m/gcd(r,m)} = 1. ∎

### Edge C (non-concise → partial SL on the concise core): equivalence (new; ScalarAbsorptionLaw…, Theorem 3.2)

TI^S(T, T′) ⟺ the mode-ranks of T and T′ agree and TI^{S′}(T_c, T′_c) holds, where S′ = {i ∈ S : T concise in mode i}. Deterministic polynomial time. Non-concise modes impose no determinant condition, because the complement block can have any determinant.

### Edge P (partial SL): closed when gcd(n_i, q−1) = 1 for i ∈ S; otherwise pure Kummer (new; ScalarAbsorptionLaw…, Proposition 2.3 and Theorem 3.1(a))

For S ≠ {1, 2, 3}, the scalar kernel alone has det_S-image ∏_{i∈S} F*^{n_i}. So the charge lives in ∏_{i∈S} F*/F*^{n_i}, and TI^S = TI identically when every gcd(n_i, q−1) = 1.

### Edge M (minimal rank, concise cube): closed in randomised (Las Vegas) polynomial time, no oracle (new)

Let 𝒪 = G·⟨n⟩, where ⟨n⟩ = Σ_i e_i ⊗ e_i ⊗ e_i is the unit tensor. Then 𝒪 is exactly the set of concise n × n × n tensors of F_q-rank n: a rank-n expression Σ u_i ⊗ v_i ⊗ w_i of a concise tensor has invertible U, V, W, so T = (U, V, W)·⟨n⟩.

**(i) Uniqueness.** Let T = (U, V, W)⟨n⟩ = (U′, V′, W′)⟨n⟩ with all six matrices invertible. For φ ∈ V_3* let T_φ = U diag(φ(w_i)) Vᵀ.

Choose φ, ψ over an extension field so that T_φ is invertible and the ratios ψ(w_i)/φ(w_i) are pairwise distinct. This is possible: the w_i are pairwise non-proportional, so for i ≠ j the polynomial ψ(w_i)φ(w_j) − ψ(w_j)φ(w_i) is nonzero.

Then T_ψT_φ^{−1} = U D U^{−1} = U′D′U′^{−1} with D diagonal with distinct entries. So the columns of U′ are those of U up to a permutation and scalars. The same holds for V, and W is then determined. Hence Aut(⟨n⟩) = {(PA, PB, PC) : P a permutation, A, B, C diagonal, ABC = I}.

**(ii) Determinant image.** det Aut(⟨n⟩) = {(sx, sy, sz) : xyz = 1, s = sgn P} = {(X, Y, Z) : XYZ = ±1}. To realise x, y, z, put them in the first diagonal entries of A, B, C. For n ≥ 2 both signs occur.

**(iii) Algorithm.**
1. Take s with q^s ≥ 4n², and choose φ, ψ uniformly from F_{q^s}^n.
2. Check that T_φ is invertible, and compute the eigenvalues of T_ψT_φ^{−1}. They are ψ(w_i)/φ(w_i) ∈ F_{q^s}; find them by randomised root finding.
3. For each eigenvalue, compute an eigenvector and normalise its first nonzero coordinate to 1. It is F_q-rational, being a rescaling of u_i ∈ F_q^n.
4. Do the same with transposes for V, then solve linearly for W, and verify.

By Schwartz–Zippel the failure probability is ≤ n/q^s + n²/q^s ≤ 1/2. If T ∉ 𝒪, the verification fails and we route elsewhere. The branch is therefore recognisable and self-certifying.

**(iv) Deciding.** For T, T′ ∈ 𝒪 with computed g, g′, the matrix h = g′g^{−1} is a transporter. TI_SL holds iff det h ∈ g·det Aut(⟨n⟩)·g^{−1} = det Aut(⟨n⟩), i.e. iff π(h) = ±1. For partial S the condition is empty, because the image {XYZ = ±1} projects onto any two coordinates. ∎

### Edge A (search + algebraic stabiliser): closed (new; ScalarAbsorptionLaw…, Theorem 4.1)

On any routable class where a transporter is computable and det Aut(T) has a computable Smith description, TI_SL is in polynomial time.

**Cited closed classes (statements as in SpecialLinearTensorIsomorphismIndex):**
- two modes with commutative semisimple point-fixing algebras (TwoCommutativeModeTensorDeterminants);
- many small simple factors or commutative factors (TorusKernelTensorDeterminants);
- the self-certifying char-p torus reduction (CharacteristicPTorusHingeForSpecialLinearTI, Theorem 5(a′)).

Each is self-certifying or routable as stated there. We did not re-derive them.

### Edge K (Kummer-free formats): equivalence with the geometric problem, all inputs (new; ScalarAbsorptionLaw…, Theorem 3.1(b))

If gcd(e_j, q−1) = 1 for the elementary divisors e_j of the format, then TI_SL(T, T′) ⟺ some transporter has π_fmt = 1. This covers:
- cube formats with gcd(n, q−1) = 1, where π_fmt = d_1d_2d_3;
- pairwise coprime formats for every q.

## 3. The splitting theorem (worst case, any format)

Let Kum = (F*)³ / det K, the Kummer part of the format charge group, of order γ_fmt = ∏ gcd(e_j, m). For a cube, |Kum| = γ² with γ = gcd(n, q−1). Representatives: in the cube case, h_{a,b} = (diag(a, 1, …), diag(b, 1, …), diag((ab)^{−1}, 1, …)) with a, b running over representatives of F*/F*^n.

Define two problems on all inputs:
- **GEO:** given T, T′, decide PSL_fmt(T, T′) := ∃ transporter g with π_fmt(g) = 1.
- **KUM:** given T, T′ with PSL_fmt(T, T′) true (promise), decide TI_SL(T, T′).

**Theorem 3.1 (splitting).** OQ 1.9 ⟺ [GEO ≤ TI] ∧ [KUM ≤ TI]. KUM is vacuous (always "yes") in Kummer-free formats. In particular, for cube formats with gcd(n, q−1) = 1:

  TI_SL ≤ TI ⟺ PSL ≤ TI.

*Proof.* (⇐) First decide PSL with the GEO reduction. If "no", answer no. If "yes", the KUM promise holds; run the KUM reduction.

(⇒) KUM is a restriction of TI_SL. For GEO we show PSL ≤ TI_SL with γ_fmt queries:

  PSL_fmt(T, T′) ⟺ ∃ h ∈ Reps(Kum) with π_fmt(h) = 1 and TI_SL(T, hT′).

Take the cube case for concreteness. The transporters T → hT′ are h·g with g a transporter T → T′. Some h·g is special-linear iff det g = det h^{−1} for some transporter g. As h runs over the γ² representatives (a, b, (ab)^{−1}) and g is multiplied by scalars in K ⊆ Aut(T) (which change (d_1, d_2, d_3) by (λ^n, μ^n, ν^n), λμν = 1), this covers exactly the transporters with π = 1.

The pairs (T, hT′) keep the same first tensor T. So the a.e. version is preserved as well.

Kummer-free formats: Edge K. ∎

Neither GEO nor KUM is yet a smaller problem in the worst case; Theorem 3.1 only says that the two are the whole question. The shrinking happens on the generic core.

## 4. Field-size and fixed-dimension nodes

- **q = 2:** closed (Edge F2).
- **q = 3:** the cube charge group is {±1} × (Z/gcd(n, 2))², of order ≤ 8. GEO is one bit: the quadratic character of π.
- **q ≤ poly(n):** ChargePseudorandomness…, Theorem 3 (cited; approximate-period step sketched there). On the rigid core the TI-computable characters form a subgroup C of the character group Q^, and OQ_ae ⟺ C = Q^. See Section 6 for the refinement.
- **Large q:** Theorem 3.1 and Section 5 hold for every q. The character formulation is not available, since |Q| is exponential.
- **Fixed n ≤ 7, q → ∞:** not routed to anything proved here. TI_SL for fixed n is a polynomial system in a fixed number of variables over F_q; we did not open the relevant algorithmic literature, so this leaf is marked "not examined".
- **Prime versus prime power:** no edge proved here. A transfer from larger fields (OQ over F_{q^{mn}} ⇒ GEO over F_q) is being developed in a parallel round-4 package on field transfer; if it lands, it is an edge into GEO.

## 5. The measure node: the generic (rigid) core

**Edge R (cited; TensorStructureQueriesSeeOnlyDeterminants, Lemma R).** For n ≥ 8, a uniform n × n × n tensor over F_q is strongly rigid with probability ≥ 1 − 64q^{−n²+6n+3}.

**Corollary 5.1.** For n ≥ 8, OQ_ae(n, q) holds iff TI_SL ≤ TI on almost every strongly rigid T. The non-rigid tensors are a negligible exceptional set.

**Edge CP (cited; ChargePseudorandomness…, Theorem 2).** For any q: OQ_ae on the rigid core ⟺ charge pseudorandomness CP fails. Also CP ⇒ P ≠ NP (Proposition 5 there), so no unconditional "no" is expected.

**Edge RS (new on the rigid core; RigidChargeSplitting…, Proposition 1).** For strongly rigid T in cube format:

  TI_SL(T, T′) ⟺ TI(T, T′) ∧ π(g₀) = 1 ∧ d_1(g₀) ∈ F*^n ∧ d_2(g₀) ∈ F*^n,

and π(g₀) ∈ F* is well defined.

*Proof.* det K = {(a^n, b^n, c^n) : abc = 1} has π = 1. Membership requires d_1 = a^n and d_2 = b^n, after which c = (ab)^{−1} and d_3 = c^n holds iff π = 1. ∎

So on the rigid core:
- GEO_ae: decide π(g₀) = 1;
- KUM_ae: under π = 1, decide d_1, d_2 ∈ F*^n.

**KUM_ae reduces to the one-mode test.** The mode transposition (1 2) preserves the uniform distribution. So a machine deciding d_1 ∈ F*^n on a.e. rigid pairs decides d_2 ∈ F*^n on the transposed pairs. The exceptional sets E and E^{(12)} are both negligible.

**Edge F (cited; CoprimeInvariantDegreesOfCubeTensors, Theorem 2; plus Schwartz–Zippel, new remark).** For every n ≥ 3 and q there is a nonzero SL_n³-invariant f over F_p with f(gT) = π(g)^d f(T) and gcd(d, q−1) = 1. If f(T) ≠ 0, then f(T′) = f(T) ⟺ π(g₀)^d = 1 ⟺ π(g₀) = 1. So:

  GEO_ae ⟺ deciding f(T′) = f(T) under the promise T′ ∈ G·T, on tensors with f(T) ≠ 0.

By Schwartz–Zippel, Pr_T[f(T) = 0] ≤ dn/q. So this covers almost all T only when q ≫ dn. The degree d is not controlled (the Frobenius number of D_n is open). For fixed small q, f may vanish on every F_q-tensor. **The invariant formulation of GEO is a large-field statement.** For small fields, use the bounded character group (Section 4).

**Edge S2D (cited; ContainmentConstrainedTensorIsomorphism, Corollaries 2.1–2.2).** Polynomial search-to-decision for TI on strongly rigid tensors (q ≤ poly) is equivalent to TI_⊆|rigid ≤ TI, and implies GEO_ae ∧ KUM_ae. With a transporter in hand, membership in det K is tested by n-th-power residues and π, with no discrete logarithm. This is a sufficient edge, not an equivalence.

## 6. Character-lattice refinement for q ≤ poly(n) (new)

Cube format, rigid core. Q^ = {(ψ_1, ψ_2, ψ_3) ∈ (F*^)³ : ψ_1^n = ψ_2^n = ψ_3^n}. To check: a character of (F*)³ kills det K iff ψ_1(a^n)ψ_2(b^n)ψ_3((ab)^{−n}) = 1 for all a, b, iff ψ_1^n = ψ_3^n = ψ_2^n.

Two subgroups:
- G^ = {(ψ, ψ, ψ)}, the geometric characters (characters of π);
- K^ = {(κ_1, κ_2, κ_3) : κ_i^n = 1}, the Kummer characters, ≅ (Z/γ)³.

Then:
- Q^ = G^·K^: write ψ = ψ_3; then ψ_iψ^{−1} has trivial n-th power.
- G^ ∩ K^ = {(κ, κ, κ) : κ^n = 1}.
- K^ is generated by the S_3-orbit of (κ_0, 1, 1), where κ_0 has order γ.

**Proposition 6.1.** Assume Theorem 3 of ChargePseudorandomness… (C is a subgroup) and that C is S_3-stable (permuting modes preserves the uniform distribution and the TI oracle). Then:

  C = Q^ ⟺ (κ_0, 1, 1) ∈ C ∧ G^ ⊆ C.

Moreover, once (κ_0, 1, 1) ∈ C (hence K^ ⊆ C), the condition G^ ⊆ C depends only on the image of C in G^/(G^ ∩ K^), and:
- the geometric characters of order dividing γ are already in C, since (κ, κ, κ) = (κ, 1, 1)(1, κ, 1)(1, 1, κ);
- so the Kummer test computes π modulo F*^γ;
- what is left of GEO is the value of π inside its F*^γ-coset.

*Proof.* Immediate from the displayed decompositions and the subgroup property. ∎

Consequently, for q ≤ poly(n), the KUM leaf is **one character**: the γ-th power-residue symbol of d_1. The GEO leaf is the ℓ-primary parts of π for the primes ℓ | q−1, with exponent above v_ℓ(γ) only. There are O(log q) prime-power characters; no relation among different ℓ is available.

## 7. Separations between leaves (cited, rechecked at statement level)

- **KUM is not reducible to GEO by algebraic constructions:** Kummer conservation (RigidChargeSplitting…, Theorem 2 and Corollary 3). Any algebraic equivariant construction maps Kummer charge to Kummer charge. Into a Kummer-free format it maps it to 1, so it forgets KUM. This holds over F̄-equivariance; finite-group constructions are excluded from the statement, and Proposition 4 there shows that they can see Kummer.
- **Neither leaf is reachable inside model S:** Theorem G / Corollary G1 of TensorStructureQueriesSeeOnlyDeterminants. Neither is reachable in model S+_alg when γ > 1 (Theorem M5), nor by containment or covariant-mark queries beyond matching covariant lists (CovariantMarkQueriesForTensorSearch).
- **No oracle-free GEO under PRA:** GeometricChargeInvariantsOfThreeTensors, Theorem 7. A TI oracle is necessary for any polynomial GEO, unless the pseudorandom-action assumption fails.

## 8. Failed edges (recorded so that they are not retried)

1. **Rigidifying the non-rigid branch.** Any equivariant construction Φ satisfies Aut(T) ↪ Aut(Φ(T)), so it cannot make a non-rigid tensor rigid. Non-equivariant randomised gadgets (T ↦ T + R with the same R on both sides) do not preserve the orbit relation. So the worst-case tree keeps the non-rigid part inside GEO/KUM unsplit.
2. **Moving cube Kummer into a pairwise coprime format** (to make KUM vacuous): blocked by Kummer conservation, as in Section 7.
3. **Worst case to almost everywhere across orbits:** the orbit self-reduction (ChargePseudorandomness…, Lemma 1) randomises within an orbit only. Average-case TI-completeness results (arXiv 2604.00591, opened: Theorems 1.1–1.4) give polynomial algorithms on 1/Θ(q) fractions for algebra isomorphism, matrix code conjugacy and 4-tensors, and on 1 − 1/poly(n) for orthogonal 3-tensors. None covers the three-mode 3-tensor action, and none is a cross-orbit self-reduction.
4. **GEO via invariants at small q:** f may vanish on all of F_q^{n³}; see Edge F.

## 9. The speck

**Theorem 9.1 (residual).**
(a) For every format and q: OQ 1.9 ⟺ GEO ≤ TI ∧ KUM ≤ TI. KUM is vacuous in Kummer-free formats, including cube formats with gcd(n, q−1) = 1 and pairwise coprime formats.
(b) For cube formats, n ≥ 8, almost every orbit:

  OQ_ae ⟺ GEO_ae ∧ KUM_ae,

where
- GEO_ae: a TI oracle decides whether π(g₀) = 1 on generic tensors. For q ≫ dn this is: f(T′) = f(T) for one invariant f of weight prime to q − 1.
- KUM_ae, only when γ = gcd(n, q−1) > 1: a TI oracle decides whether d_1(g₀) is an n-th power, under π = 1. For q ≤ poly(n) this is one character, the γ-th power-residue symbol of d_1.

Every other branch is closed (Edges F2, Z, M, A, P with coprime dimensions), equivalent to one of these (Edges C, P, K), or lies on the negligible non-rigid set.

**What is not shrunk.**
- In the worst case, GEO and KUM range over all concise tensors with all dimensions ≥ 2 and non-minimal rank. Only the routable classes listed are removed.
- Fixed n ≤ 7 with large q was not examined.
- The speck is therefore small on the generic core (one invariant test plus one Kummer symbol), not in the worst case.
