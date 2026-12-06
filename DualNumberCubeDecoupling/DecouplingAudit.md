# The dual-number cube: audit of the twist theorems, a scalar-parts normal form, and limit slopes of rigid vertices

**Verdict.** The four main statements of the twist note (integer twists, boundedness of rigid slopes, decoupling of slope registers, dual criterion) are correct. Four defects were found, none fatal: (E1) the bookkeeping of vertices with scalar part 0 (zero-scalar pins and registers) is incomplete; (E2) the vertex model omits affine lines in general position, lines through the origin, lines with non-primitive direction and ε-registers of scalar part 0, all of which the frame lemma allows; every theorem survives, with the modifications stated below; (E3) the sentence "two of the eight forms of the crux are impossible" overstates: VIS into an integer slope is impossible, but the swap J and the lower unipotent map on free vectors are only confined to a cone of bounded slopes (their known sufficiency proofs die, the relations themselves do not); (E4) the gauge remark misidentifies the Farey triangle of a frame with an odd cycle of determinant edges: frames are bipartite and carry a one-parameter gauge. The claim "equivalent to instances without slope registers" was asserted without proof; it is proved here. New: fibre-finiteness (the strongest form of the decoupling), boundedness of every scalar-determined slope, a scalar-parts-only normal form with an explicit Smith-normal-form list of exact equations and congruences, the cone confinement of J and of the lower unipotent map, and a limit-slope theorem forcing every VIS gadget to make v non-rigid for almost all residues.

---

## 0. Conventions

A vector is v = (n_v, b_v) = n_v + b_v ε ∈ Z[ε], ε² = 0, and T(x, y, z) = ℓ(xyz) = n_x n_y b_z + n_x n_z b_y + n_y n_z b_x with ℓ(n + bε) = b. For n_v ≠ 0 the slope is θ_v = b_v/n_v. For a hyperedge e with all scalar parts nonzero, N_e is the product of its three scalar parts and T = N_e Σ_{v∈e} θ_v.

An instance in PAIR(T) consists only of free vertices and labelled hyperedges (a *raw* instance). Pins and restrictions to affine lines are abbreviations for gadgets of free vertices (frame lemma). A line is {p + s q : s ∈ Z} with p, q ∈ Z², q ≠ 0. Types, by the direction q = (q_n, q_b):

- *scalar register*: q_b = 0, i.e. {(s, μ)}, μ fixed (μ = 0 allowed);
- *slope register*: q_n = 0, i.e. {(ν, t)}, ν fixed, t in a progression p_b + q_b Z;
- *affine register*: q_n q_b ≠ 0. Then n ∈ p_n + q_n Z and, with δ = q_n p_b − q_b p_n, b = (q_b n + δ)/q_n and θ = q_b/q_n + δ/(q_n n).

A solution has a *pattern*: the set of vertices (free, pins, registers) with scalar part 0. V′ is the set of free vertices and slope registers with nonzero scalar part; E′ the set of hyperedges none of whose vertices has scalar part 0; M′ the E′ × V′ incidence matrix. There are finitely many patterns.

---

## 1. Audit

### 1.1 What is correct

**Lemma 1 (integer twists).** Correct. It is the action of the unit group {±1 + kε} of Z[ε]: for κ ∈ ker M′ ∩ Z^{V′}, multiply each w ∈ V′ by 1 + κ_w ε. On e ∈ E′ the product of the units is 1 + (Σ_{w∈e} κ_w) ε = 1, so ℓ(xyz) is unchanged; a hyperedge outside E′ reads b_x n_y n_z = c with n_x = 0 and sees only scalar parts of its other vertices, which units of the form 1 + kε do not change. For a slope register with non-primitive direction (t ∈ p_b + q_b Z) one must restrict to κ with q_b | κ_w ν; this is a sublattice of finite index and nothing below changes.

**Theorem 2 (rigid slopes are bounded).** Correct. The constant is uniform because |N_e| ≥ 1 and |n_r| ≥ 1 for every register r with n_r ≠ 0, and φ_w depends only on M′. Uniformity is essential (it is where integrality enters; over Q the γ_e are unbounded). A stronger normal form follows from the same proof:

**Proposition 1.1 (bounded representative).** There is a computable C such that every solution can be changed by an integer twist, keeping all scalar parts, into a solution with |b_w| ≤ C |n_w| for every w ∈ V′. *Proof.* With Smith normal form P M′ Q = diag(d_1, …, d_ρ, 0, …) put G = Q_1 diag(d_i)^{-1} P_{≤ρ}, where Q_1 is the first ρ columns of Q. Then θ* = Gγ solves M′θ = γ (the exact relations hold because the solution exists), |θ*| ≤ ‖G‖ C₁, and θ − θ* ∈ ker_Q M′. The integer kernel is a full lattice in ker_Q M′, so subtracting a lattice vector brings θ − θ* into a fixed bounded fundamental domain. ∎

**Theorem 3 (decoupling).** Correct, with one sharpening and one imprecision in the proof. The phrase "Theorem 2 applied to the complement of U" should read: π(θ) ∈ π(Gγ) + U with |Gγ| bounded (Proposition 1.1). Sharpening of (ii): for fixed scalar parts the solutions form one coset of the group ker_Q M′ ∩ ∏_w (1/n_w)Z, so the set of t is a single coset of a lattice Λ_n with Λ ⊆ Λ_n ⊆ Z^k ∩ diag(ν)U; only finitely many intermediate lattices exist.

The clean form of (iii) is:

**Theorem 3′ (fibre-finiteness).** Let W be a set of vertices of a raw instance whose scalar parts take only finitely many values over all solutions (slope registers are the basic example). Let ρ be the relation, defined by the instance, between the ε-parts b_W and any family σ of scalar parts. Then the fibre map σ ↦ ρ_σ = {b_W : (b_W, σ) ∈ ρ} takes only finitely many values, each a finite union of cosets of lattices in Z^W; equivalently ρ = ⋃_{i≤m} K_i × S_i with K_i lattice cosets.

*Proof.* Refine the pattern by the values n_W (finitely many refined patterns). In a raw instance γ_e = c_e/N_e and |γ_e| ≤ max|c|. For a refined pattern P, b_W ∈ diag(n_W) π_W(Gγ + ker_Q M′); integer points of a bounded tube about the subspace diag(n_W)π_W(ker_Q M′) form finitely many cosets of Λ_P = diag(n_W)π_W(ker M′ ∩ Z^{V′}) (cocompact in that subspace). For fixed scalar parts the set of b_W is Λ_P-invariant by Lemma 1. Let F be the finite family of all these cosets over all P. Each fibre ρ_σ is a union of members of F, hence equals ⋃{K ∈ F : K ⊆ ρ_σ}, and there are at most 2^{|F|} such sets. Take S_K = {σ : K ⊆ ρ_σ}. ∎

Theorem 3′ needs no special vertex types and so also covers the implementation of registers and pins by raw gadgets. It also covers ε-registers of scalar part 0, (0, t): on a hyperedge with the other two scalar parts nonzero, t n_y n_z = c forces |t| ≤ |c|; otherwise t is free. So their fibres are ∅, a bounded singleton, or Z.

**Corollary 4.** Correct as stated, including "on any infinite set": each listed relation has infinitely many distinct fibres. Theorem 3′ kills more: s | t (fibres sZ), t ≡ s̄ (mod s′), t = s², t ≡ b̄ (mod a) for a modular inverse, and any relation whose t-fibres or s-fibres are not eventually periodic in finitely many classes. Conversely, finitely many classes do occur: with the slope register S = (2, t), the determinant edge H(S, x) = 2b_x + t n_x = 1 is solvable iff t and n_x are both odd; the relation is {t odd} × {n_x odd}.

**Proposition 5 (dual criterion).** Correct when every hyperedge has N_e ≠ 0 (see E1). The proof is the standard duality for the finitely generated subgroup L = M′ diag(1/n) Z^{V′} of Q^{E′}.

### 1.2 Errors and corrections

**E1 (zero scalar parts).** The note defines the zero pattern through free vertices only and uses pin slopes in C₁. A pin of scalar part 0, such as (0, 1), and a scalar register at s = 0 also take their hyperedges out of E′; such a hyperedge reads b_x n_y n_z = c (a condition on scalar parts only, or 0 = c if two scalar parts vanish). *Correction.* Patterns include pins and registers; E′ excludes every hyperedge through any vertex of scalar part 0; Proposition 5 is applied to E′, and the hyperedges outside E′ contribute the scalar conditions (Z) of Theorem 5 below. Theorems 2 and 3 are unaffected.

**E2 (incomplete vertex model).** The frame lemma gives every affine line. *Correction.* (a) An affine register is rigid: a twist b ↦ b + κn keeps q_n b − q_b n = δ only if κ n = 0. Its slope is q_b/q_n + δ/(q_n n), bounded by |q_b/q_n| + |δ|, so it enters γ like a scalar register with μ/s replaced by q_b/q_n + δ/(q_n n), its value n ranging over a progression modulo q_n. (b) A register through the origin (δ = 0, e.g. (s, 0) or (s, s)) has constant slope: its scalar part enters γ only inside N_e, never as a reciprocal. (c) Slope registers with non-primitive direction: see Lemma 1 above. (d) ε-registers of scalar part 0: see Theorem 3′. With these, Theorems 2 and 3 hold verbatim, and the exact relations of Proposition 5 remain affine equations with constant coefficients in the 1/N_e and the reciprocals 1/n_r of registers with δ_r ≠ 0.

**E3 (overstatement in §3).** "Two of the eight sufficient forms of the crux are impossible." Form 8 (VIS into an integer slope) is impossible in every version (Theorem 3′; and for an integer-slope free vertex (n, tn), by Corollary 2′ below). Form 5 is impossible only in its stated example (θ ↦ 1/θ between integers and unit fractions). The swap J on free vectors, and the lower unipotent map of form 6, are not killed: they are confined to a cone (Proposition 6). The known proofs that forms 5 and 6 suffice for undecidability ran through the register version, so both forms lose their sufficiency proofs; whether their cone versions suffice is open. Correct reading: form 8 dead; forms 5, 6 survive only on cones and are no longer known to be sufficient.

**E4 (gauge remark).** "On an odd cycle of determinant edges (a Farey triangle) the only gauge is ±1, and each scalar part is determined by the products." The algebra is right for genuine odd cycles, but a Farey triangle of a frame is not one. In a frame, the triangle z₁, z₂, z₃ = z₁ + z₂ lies in one slot and is joined by determinant edges only to y₁, y₂ in another slot: the determinant graph is bipartite (K_{2,3}), and n_Y ↦ t n_Y, n_Z ↦ n_Z / t (t ∈ Q*) is a one-parameter gauge fixing every N_e. *Check (frame Λ = I).* z₁ = (p, r), z₂ = (q, s′), D = ps′ − qr = ±1, y₁ = D⁻¹(−q, s′), y₂ = D⁻¹(p, −r). The left kernel of the 6 × 5 incidence matrix is spanned by sign patterns with zero row and column sums; with N_ij = n_{y_i} n_{z_j} and labels 1, 0, 0, 1, 1, 1 the exact relations are 1/N₁₁ + 1/N₂₂ = 0 and 1/N₁₁ − 1/N₁₃ + 1/N₂₃ = 0. Substituting N₁₁ = −pq/D, N₂₂ = pq/D, N₁₃ = −q(p+q)/D, N₂₃ = p(p+q)/D gives 0 in both. Eliminating the y-parts gives n_{z₃} = n_{z₁} + n_{z₂}, which is gauge-covariant, while n_{z₁} itself is determined only up to the gauge; the identification n_{y₂} = ±n_{z₁} is an integrality fact (D = ±1), not an exact relation. Genuine odd cycles are different objects: for a triangle of determinant edges with nonzero labels (|λ| ≤ Λ) the incidence matrix is invertible (no exact relations at all), the three slopes are rigid, θ_u = ½(λ_uv/N_uv + λ_uw/N_uw − λ_vw/N_vw), and from 2 b_u n_v n_w = λ_uv n_w + λ_uw n_v − λ_vw n_u and its permutations, at least two of the three scalar parts satisfy |n| ≤ 3Λ/2 (when b_u = 0 the content bound |n_u| ≤ Λ applies instead). So an odd determinant triangle never carries a Farey triangle with large denominators.

**E5 (unproved claim).** "The problem is equivalent to its restriction to instances without slope registers, up to a finite case distinction." True; proved as Theorem 4.

### 1.3 Tests against known gadgets

| Gadget | Prediction of Theorem 3′ | Direct check |
|---|---|---|
| T((1,t₁),(1,t₂),(1,t₃)) = c | one coset of {Σ = 0} | t₁ + t₂ + t₃ = c ✓ |
| T((1,t),(s,1),(w,1)) = stw + s + w = c | finitely many t-classes | sw ≠ 0: |t| ≤ |c| + 2; s = 0: w = c, t free (coset Z) ✓ |
| product (s,1)(1,t) = (s, 1 + st), free product vertex | Λ = Z | every t occurs for every s ✓ |
| frame with basis vector (1,t) | t enters as a twist | it is the t-twist of [[1,q],[0,±1]] ✓ |
| H((2,t), x) = 1 | finitely many classes | {t odd} × {n_x odd} ✓ |
| one-hyperedge table rows 6, 9, 10 (register-slope rows) | t bounded or free | agrees (divisor-finite or degenerate) ✓ |

No counterexample.

### 1.4 Why the argument fails for the split cube

For T = x₁y₁z₁ + x₂y₂z₂ the analogue of Corollary 4 is false at once: x = (1, t), y = (s, 1), z = (1, 1) gives T = s + t, a thick link between the "ratio" sort and the "scalar" sort. The step special to the dual numbers is Lemma 1: ℓ(xyz) has total degree one in the ε-parts (because ε² = 0), so for fixed scalar parts the solution set is a coset of a lattice, and the unit group ±1 + Zε of Z[ε] is infinite and preserves scalar parts. In Z × Z the units are {±1}², the ratios x₂/x₁ multiply (torus law in Q*), and fixing first coordinates leaves a trilinear system in the second coordinates, with no translation symmetry. Uniform boundedness of γ (|N_e| ≥ 1) is the second DN-specific ingredient; it has no analogue for multiplicative ratios.

### 1.5 Earlier statements

No previously proved statement contradicts the twist note. The axis-register theorem (n-register and b-register values satisfy disjoint linear systems after branching) is the special case of Theorem 3′ for that fragment; the one-hyperedge table agrees. Statements that become vacuous or superseded: the EQ criterion (both its sufficiency half and its restricted non-definability half, now subsumed by Corollary 4); the sufficiency theorem for VIS into an integer slope; the kills of EQ through one shared tester, through products of registers with line conditions, through slope registers in frames, and through slope readouts on one rigid piece; the suggestion to look for VIS through the ε-side. The forms "J on any thick set" and "lower unipotent map" of the crux list lose their known sufficiency (E3).

### 1.6 A corollary of Theorem 2 used below

**Corollary 2′ (scalar-determined slopes are bounded).** Let v be a distinguished vertex of a gadget. If, among the solutions, b_v takes only finitely many values once the scalar parts of the distinguished vertices are fixed, then |b_v| ≤ C|n_v| in every solution with n_v ≠ 0. *Proof.* If v is not rigid in some solution, Lemma 1 gives solutions with all scalar parts unchanged and b_v + jκ_v n_v for all j ∈ Z, infinitely many values. So v is rigid, and Theorem 2(a) applies. ∎

---

## 2. The problem in scalar parts only

**Theorem 4 (removing slope registers). PROVED.** For an instance I with slope registers S₁ = (ν₁, t₁), …, S_k = (ν_k, t_k) one can compute a finite set F ⊂ Z^k such that I is solvable iff for some t⁰ ∈ F the instance I[t⁰], in which each S_i is replaced by the pin (ν_i, t⁰_i), is solvable.

*Proof.* (⇐) is clear. (⇒) For each pattern P compute M′, G, a basis of ker M′ ∩ Z^{V′}, U_P and Λ_P (Theorem 3), and the radius R_P of a fundamental domain of Λ_P in diag(ν)U_P together with the bound ‖diag(ν)π(Gγ)‖ ≤ B_P. Let F be the set of integer vectors of norm ≤ max_P (B_P + R_P). Given a solution with pattern P and register values t, write t = diag(ν)π(Gγ) + u with u ∈ diag(ν)U_P and choose λ ∈ Λ_P with ‖u − λ‖ ≤ R_P; then t⁰ := t − λ ∈ F, and by Lemma 1 the twisted solution has register values t⁰ and the same scalar parts. It solves I[t⁰]. ∎

So, after a computable disjunction, every free vertex whose ε-part is unconstrained by a line is either hidden (scalar part varying) or a pin. The visible sort is the scalar registers.

**Theorem 5 (explicit scalar-parts form). PROVED.** Fix a pattern and write m = |V′|. Let P M′ Q = diag(d₁, …, d_ρ, 0, …) be the Smith normal form, Q = [Q₁ | Q₂] with Q₂ the last m − ρ columns (a Z-basis of ker M′ ∩ Z^m), G = Q₁ diag(d_i)⁻¹ P_{≤ρ}, and, for nonzero scalar parts n,

γ_e(n) = c_e/N_e − Σ_{registers r ∈ e} θ_r(n_r) − Σ_{pins in e} θ_pin,  b*_w(n) = n_w (Gγ(n))_w.

Then I has a solution with this pattern and these scalar parts iff

- (Z) for every hyperedge outside E′: if it has two vertices of scalar part 0 then c_e = 0; if it has exactly one, x, then b_x n_y n_z = c_e, where b_x is the fixed ε-part when x is a pin or scalar register, and for a free x all such hyperedges give the same integer c_e/(n_y n_z);
- (E) for i = ρ + 1, …, |E′|: Σ_e P_{ie} γ_e(n) = 0 (exactly |E′| − ρ equations);
- (C) Σ_w k_w b*_w(n) ∈ Z for every k in a Z-basis of K_n = {k ∈ Z^m : Q₂ᵀ diag(n) k = 0}, a lattice of rank ρ (so ρ conditions).

Consequently PAIR(T) is equivalent, by a computable disjunction over patterns (and over F of Theorem 4), to the existence of integers n (registers in their progressions, nonzero off the pattern) satisfying (Z), (E), (C). No ε-part remains.

*Proof.* Solvability on V′ is: there is θ ∈ L_n := ∏_w (1/n_w)Z with M′θ = γ. Rows ρ + 1, … of P span the left kernel of M′ over Z, which gives (E) as the exact part. Given (E), the rational solutions are Gγ + ker_Q M′, so the condition is Gγ ∈ L_n + ker_Q M′. This group is the preimage of a full lattice of Q^m/ker_Q M′; a vector lies in it iff every functional ψ that vanishes on ker_Q M′ and is integral on L_n is integral on it. Such ψ are exactly ψ_w = n_w k_w with k ∈ Z^m and Q₂ᵀ(n ∘ k) = 0, and ψ · Gγ = Σ_w k_w b*_w. Vertices of scalar part 0 and hyperedges outside E′ are handled by (Z). ∎

The gain over the raw linear system A(n)b = c(n), whose coefficients are products of two scalar parts, is that the rational data (E) and the vectors b* are explicit rational functions with constant coefficients in the reciprocals, and the only n-dependent lattice, K_n, is the integer kernel of a matrix whose entries κ_w n_w are linear in n.

**Corollary 5.1 (small kernels).**
(a) Rigid case, ker M′ = 0: (C) says b*_w(n) ∈ Z for every w. These are the divisibility conditions; e.g. one hyperedge with registers (s, 1), (w, 1) and a free vertex of scalar part n: b* = (c − n(s + w))/(sw) ∈ Z.
(b) Kernel of rank one, spanned by κ: (C) holds iff b*_w ∈ Z for w ∉ supp κ and, for all w, w′ ∈ supp κ, with a_w = κ_w n_w,

gcd(a_w, a_{w′}) divides b*_w a_{w′} − b*_{w′} a_w (as a rational number, i.e. the quotient is an integer).

*Proof of (b).* (C) says b* ∈ Z^m + Q(κ ∘ n), i.e. there is λ ∈ Q with λ ∈ (b*_w + Z)/a_w for all w ∈ supp κ. Two cosets (b*_w + Z)/a_w and (b*_{w′} + Z)/a_{w′} of subgroups of Q meet iff the displayed divisibility holds, and pairwise meeting cosets of subgroups of Q have a common point (after scaling by a common denominator this is the Chinese remainder theorem for cosets r_i + m_i Z). ∎

*Checks.* Determinant edge H(u, v) = λ: M′ = [1 1], κ = (1, −1), b* = (λ/n_v, 0); (b) gives gcd(n_u, n_v) | λ, the correct criterion. One label-c hyperedge on three free vertices: kernel of rank two, K_n = {k : n_u k_u = n_v k_v = n_w k_w}, and (C) becomes lcm(n_u, n_v, n_w) · c/(n_u n_v n_w) ∈ Z, i.e. gcd(n_u n_v, n_u n_w, n_v n_w) | c; this is the direct criterion, since gcd of the pairwise products equals N/lcm (valuations x ≤ y ≤ z give x + y on both sides).

---

## 3. What Theorem 2 does to the remaining forms of the crux

**Proposition 6. PROVED.**

| Form | Verdict | Reason |
|---|---|---|
| J: (n, b) ↦ (b, n) on free vectors | confined to a cone | every pair (v, Jv) in the relation with n b ≠ 0 has C⁻¹ ≤ |b/n| ≤ C |
| θ ↦ 1/θ between integers and unit fractions | killed | Theorem 3′ (and Corollary 2′ for integer-slope free vertices) |
| lower unipotent (n, b) ↦ (n + b, b) on free vertices | confined to a cone | |b| ≤ C|n| and |b| ≤ C|n + b| |
| denominator divisibility D(ψ) ∣ D(θ) | untouched | relation on scalar parts and contents, both twist-invariant |
| modular inverse into a free vertex of scalar part a | untouched | residues are twist-invariant |
| modular inverse into a slope register (t ≡ b̄ mod a) | killed | fibres are the cosets b̄ + aZ, infinitely many (Theorem 3′) |
| VIS, EQN, coprime multiplication | untouched by Theorems 2, 3 | relations among scalar parts only; constrained by §4 |

*Proof for J.* Let (v, v′) be in the relation, n_v ≠ 0. If v were not rigid, Lemma 1 would give a solution with b_v changed and every scalar part, in particular n_{v′}, unchanged, contradicting n_{v′} = b_v. So v is rigid and |b_v| ≤ C|n_v|. If b_v ≠ 0, the same argument on v′ (whose ε-part must equal n_v, which twists do not change) gives |n_v| = |b_{v′}| ≤ C|b_v|. *For the unipotent map.* A twist of v changes b_v but not n_{v′} − n_v = b_v, so v is rigid; then a twist with κ_{v′} ≠ 0 has κ_v = 0 and changes b_{v′} but not b_v, so v′ is rigid as well. ∎

The cone versions are not killed: an affine register (n, n + 1) and its image (n + 1, n) both have bounded slopes, and Theorem 2 says nothing more. "With twists the lower unipotent map generates SL₂(Z), hence J" remains true, but it produces J only on cones, which is consistent and does not reach the integer slopes needed by the known sufficiency proof. Whether J on a cone of slopes suffices for undecidability is open; composing J with a twist by a slope register yields one step of the Gauss map, and each gadget performs only boundedly many such steps.

---

## 4. The scalar side: limit slopes of rigid vertices

**Theorem 7 (limit slopes). PROVED.** For each pattern P and each vertex w rigid for P there are a rational λ_{w,P} and a constant C, both computable, with

|θ_w − λ_{w,P}| ≤ C (max_{e ∈ E′, c_e ≠ 0} 1/|N_e| + max_{r : δ_r ≠ 0} 1/|n_r|)

in every solution of pattern P (r ranges over scalar registers with μ_r ≠ 0 and affine registers with δ_r ≠ 0). The denominator of λ_{w,P} divides d_ρ times the lcm of the denominators of pin slopes and of the q_b/q_n of affine registers.

*Proof.* θ_w = φ_w · γ exactly. Split γ_e = c_e/N_e − Σ_{r∈e} (κ_r + δ′_r/n_r) − Σ_{pins} θ_pin, where κ_r is the constant part of a register slope (0 for scalar registers, q_b/q_n for affine ones) and δ′_r = μ_r or δ_r/q_n. Put λ_{w,P} = −Σ_e φ_{w,e}(Σ_{r∈e} κ_r + Σ_{pins∈e} θ_pin). The remainder is bounded by ‖φ_w‖₁ (max|c| · max 1/|N_e| + 3 max|δ′| · max 1/|n_r|). ∎

So a rigid slope is within O(1/(smallest nonzero-label product or register)) of a single rational per pattern: its limit configuration is the solution of M′θ = γ with all 1/N_e and all register reciprocals set to 0.

**Corollary 7.1 (rigid slopes form a thin set). PROVED.** The closure of {θ_w : solutions in which w is rigid} is a countable compact set of rationals of Cantor–Bendixson rank at most k + 1, where k is the number of nonzero-label hyperedges plus registers. Its image in R/Z is closed, countable, nowhere dense and of measure zero. *Proof.* The values lie in λ + Φ(X^k) for a rational linear map Φ, where X = {0} ∪ {1/m : m ∈ Z ∖ 0} is compact, countable, of rank 2. Continuous images of compact sets are compact; for continuous f on a compact space f(Y)′ ⊆ f(Y′), so ranks do not increase; all points of Φ(X^k) are rational. ∎

**Corollary 7.2 (VIS needs non-rigidity). PROVED.** Let a gadget have a distinguished free vertex v and a register r such that for every s in an infinite set and every unit residue class β mod s some solution has n_v = s and b_v ≡ β (mod s); VIS is the case of all s. Let Z_v ⊂ R/Z be the closed countable set of Corollary 7.1 (union over patterns in which v is rigid). Then every residue with β/s ∉ Z_v is realised only in patterns in which v is not rigid, and for every ε > 0 and all large s at least (1 − ε)φ(s) of the unit residues mod s are of this kind. *Proof.* The first claim is Corollary 7.1. Cover Z_v by finitely many open arcs of total length < ε (measure zero). The number of units mod s in an arc of length L is Lφ(s) + O(2^{ω(s)}) (Möbius inversion), and 2^{ω(s)} = o(φ(s)). ∎

In particular a VIS gadget must place v in the support of an integer kernel vector of M′ for some pattern: every hyperedge of E′ through v must contain another vertex of V′, and v cannot lie on an odd cycle of determinant edges. Frames pass this test (the twist +k on one side, −k on the other); vertices read by a hyperedge whose other two vertices are pins or scalar registers fail it.

**Corollary 7.3 (bounded scalar parts in rigid patterns). PROVED.** If v is rigid in a solution with residue β/s at distance ≥ η from λ_{v,P} mod 1, then some nonzero-label hyperedge of E′ has |N_e| ≤ C/η, or some register has |n_r| ≤ C/η. In non-rigid patterns no such constraint exists: a label-0 hyperedge on free vertices v, x, y with n_x = s′ and n_y = s s′ (gcd(s, s′) = 1) realises every residue of v with all scalar parts large and no nonzero label at all.

**Proposition 8 (gauge and VIS). PROVED.** Call t ∈ (Q*)^{hidden} a gauge if ∏_{w∈e} t_w = 1 on every hyperedge with c_e ≠ 0 (hidden = free vertices of varying scalar part; registers, pins and slope registers have t = 1). The equations (E) and (Z) are invariant under n ↦ t ∘ n. Hence if some gauge has t_v ≠ ±1, the rational points of (E) and (Z) do not imply n_v = ±s for a register s, and a VIS gadget for v must use the congruences (C). In a frame with readers every vertex is gauge-variant (t on one side, 1/t on the other), so VIS through frames is necessarily an integrality phenomenon. *Proof.* (E) involves hidden scalar parts only through N_e with c_e ≠ 0 (label-0 hyperedges contribute only register and pin terms); (Z) involves n_y n_z on hyperedges with c_e ≠ 0, or the condition c_e = 0. Both are fixed by gauges. ∎

Answers to the two questions. A VIS gadget is forced to keep v non-rigid for all residues outside a countable closed set (Corollary 7.2). It is forced to contain bounded scalar parts only in the residues it realises rigidly (Corollary 7.3); in non-rigid patterns it is not.

---

## ESTABLISHED

- Audit: integer twists, Theorem 2, Theorem 3, Corollary 4 and Proposition 5 of the twist note are correct; defects E1–E4 corrected, claim E5 proved.
- Proposition 1.1: every solution is twist-equivalent to one with |b_w| ≤ C|n_w| on all of V′.
- Theorem 3′ (fibre-finiteness) for any set of vertices of bounded scalar part in a raw instance, including ε-registers of scalar part 0.
- Corollary 2′: a slope that is finitely determined by distinguished scalar parts is bounded.
- Theorem 4: slope registers can be replaced by pins over a computable finite set.
- Theorem 5: explicit scalar-parts-only form (Z) + (E) + (C) via Smith normal form; Corollary 5.1: rigid and rank-one kernels as explicit divisibility lists. Checked on two cases.
- Proposition 6: J and the lower unipotent map are confined to cones; modular inverse into a slope register is killed; denominator divisibility, modular inverse into a free vertex, VIS, EQN, CM untouched.
- Theorem 7 and Corollaries 7.1–7.3: rigid slopes lie within O(max 1/|N_e| + max 1/|n_r|) of one rational per pattern; VIS needs v non-rigid for almost all residues.
- Proposition 8: exact relations are gauge-invariant; VIS for a gauge-variant vertex must come from congruences.
- The step special to the dual numbers: degree one in the ε-parts plus the infinite unit group ±1 + Zε.

## KILLED

- "Two of the eight forms of the crux are impossible" as stated (J and the lower unipotent map survive on cones).
- "On a Farey triangle the only gauge is ±1" (frames are bipartite with a one-parameter gauge; genuine odd determinant triangles have two bounded scalar parts).
- Modular inverse of slopes landing in a slope register; s | t, t = s², or any non-periodic link between a slope register and scalar parts.
- The analogue of the decoupling theorem for the split cube (T = s + t from one hyperedge).

## SURVIVES

- VIS, EQN, denominator divisibility, modular inverse into free vertices, coprime multiplication: all purely scalar; any gadget must make v non-rigid (Corollary 7.2) and, if v is gauge-variant, must work through the congruences (C).
- J and the lower unipotent map on cones of slopes; whether either suffices for undecidability.

## NEXT

1. For non-rigid v, describe the residues of v for fixed scalar parts: they form one coset of the subgroup π_v(ker_Q M′ ∩ L_n) of (1/n_v)Z/Z. Determine which scalar configurations make this subgroup all of (1/n_v)Z/Z and whether (C) can then still tie n_v to a register.
2. Decide whether J on a cone of slopes implies VIS or EQN.
3. Apply Theorem 5 to the frame-plus-readers configuration and write (C) explicitly; Proposition 8 says the whole VIS question for frames lives there.

## Weakest steps

- Theorem 5's congruence list is finite only after a basis of K_n is computed, and that basis depends on n; the statement is explicit, not uniform.
- Corollary 7.2 controls residues realised rigidly; it says nothing about how a non-rigid vertex could be tied to a register, which is the actual open question.
- The rank-one case of Corollary 5.1 relies on the Chinese remainder theorem for cosets of subgroups of Q; the higher-rank case is left in the dual form.
