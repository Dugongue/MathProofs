# The dual-number cube beyond frames: circuits of hyperedges, their exact relations, and a register-cut theorem for visibility

**Verdict.** No visibility (VIS), equal-denominator (EQN) or coprime-multiplication gadget exists in the class classified here, and none was found outside it. PROVED:

1. A complete list of the minimal dependent configurations (circuits) of at most four hyperedges with at most three free vertices each: nine types (Theorem 2.1). For each type we give the exact relation as a multilinear polynomial in the hidden scalar parts, the gauge group, the twist dimension and the residue congruences (Section 3).
2. A **register-cut theorem** (Theorem 4.3, the dual criterion read top-down). In a VIS gadget, n_v must be a function of the register values of the *free component* of v (the hyperedges reachable from v through shared free vertices) on a set of register tuples that realises every residue. Certificates of the dual criterion never see more than this.
3. A classification theorem for single-circuit free components (Theorem 5.1). Every vertex is either killed outright (merged vertices, circuits without registers, degenerate loci) or has a finite fibre over the registers, cut out by an explicit polynomial. In the second case VIS through the component is equivalent to the rest of the gadget defining that root on a covering set of register tuples. For S2(1), the class C1 case, the root is the Cramer quotient. We show that it is never a register coordinate on a covering set, and that its integrality conditions only restate VIS.
4. Robust kills, valid in every gadget containing the configuration. A pin together with at most one register in a hyperedge at v gives n^{o(1)} residues (Lemma 4.1). Two vertices with the same hyperedge set can be merged (Lemma 4.2). An odd triangle of det-edges has a bounded scalar part (Proposition 1.1).
5. Triple-free hyperedges are det-edges to products: T(x, y, z) = H(x, yz). A block gcd lemma gives the following. A K_{2,2,2} of triple hyperedges with nonzero labels is bounded at every vertex that is the shared index of a nonsingular slice. If no slice is nonsingular, the labels are rank one and two slot-pairs collapse to copies (Theorem 7.3). Two triples sharing two vertices give n_x n_y | c n_w − d n_z (Proposition 7.4). Nothing beyond split forms of coprime pairs is read in these configurations.
6. Correction to the earlier twist note: the Farey triangle relation is an exact relation only when the triangle is realised as a 4-circuit with a label-0 conjugate copy, and then the exact-relation gauge is one-dimensional, not ±1 (Section 1).

---

## 0. Setting

A vector is w = (n_w, b_w) = n_w + b_w ε, ε² = 0, and T(x, y, z) = n_x n_y b_z + n_x b_y n_z + b_x n_y n_z = ℓ(xyz), ℓ(n + bε) = b. Write H(u, w) = ℓ(uw) = n_u b_w + b_u n_w. Each vertex has a slot; each hyperedge takes one vertex from each slot. Vertices are *free* (hidden), *registers* r = (s, μ) (μ ≠ 0 fixed, value s) or *pins* (constant vectors). For n_w ≠ 0, θ_w = b_w/n_w ∈ (1/n_w)Z.

For a hyperedge e let F_e be its set of free vertices, H_e = ∏_{w∈F_e} n_w its *hidden product*, and W_e = (R_e, Q_e) ∈ Z[ε] the product of its registers and pins (W_e = (1, 0) if there are none). Put A_e = c_e/R_e and ρ_e = Q_e/R_e (the sum of the visible slopes). When all scalar parts are nonzero the hyperedge reads

Σ_{w∈F_e} θ_w = γ_e,  γ_e = A_e/H_e − ρ_e.   (1)

M is the incidence matrix (hyperedges × free vertices). A *row* is F_e. A *circuit* is a set of hyperedges whose rows are minimally linearly dependent over Q; φ denotes its unique (up to scale) dependency. The **exact relation** of the circuit is

Σ_e φ_e A_e/H_e = ρ,  ρ := Σ_e φ_e ρ_e.   (2)

It is the left-kernel condition of the dual criterion of the twist note. Hyperedges with label 0 have A_e = 0 and do not see their hidden product.

VIS (residue form): a gadget with free vertex v and register s such that every solution with v primitive has s = ±n_v, and for every n ≥ 2 and every unit class b mod n some solution has n_v = n, b_v ≡ b. Impossibility of this form implies impossibility of the exact-vector form.

---

## 1. Checks of the earlier statements, and one correction

Proposition 5 (dual criterion), Lemma 1, Theorem 2 and Theorem 3 of the twist note were re-derived and are correct. The near-coprimality and residue lemmas of the slope note were used as stated and re-checked.

**Correction (exact relation and gauge of a Farey triangle).** The note gives the Farey triangle relation 1/(nq) = 1/(q n_w) + 1/(n n_w) as an exact relation, and states that the gauge of an odd cycle of det-edges is ±1. In the cube a det-edge (x, y, π), π = (1, 0), is the row θ_x + θ_y, so a triangle of det-edges v–u–w (one per pair of slots) has rows (1,1,0), (0,1,1), (1,0,1). These have determinant 2 and are independent, so no exact relation exists. A Farey triangle a/n, c/q, (a+c)/(n+q) uses *differences* of slopes. In H-language, v = (n, a) and u = (q, −c) pair to −1, u pairs with w = (n+q, a+c), and v pairs with the conjugate w̄, so a copy w′ with θ_{w′} = −θ_w is needed. That costs a label-0 row {w, w′}. The rows {v,u}, {u,w}, {v,w′}, {w,w′} form a circuit of type P1b below with φ = (1, −1, −1, 1). The label-0 row drops out of (2), leaving the stated relation with n_{w′} in place of n_w. The exact-relation gauge is then (t_v, t_u, t_w, t_{w′}) = (t, 1/t, t, 1/t): one-dimensional. Rigidity comes only from the congruences of the copy row (n_{w′} = ±n_w up to a content dividing a label). The conclusion n_w = n ± q stands. The mechanism is a congruence, not the left kernel.

**Proposition 1.1 (pure det-triangles are bounded). PROVED.** Let v, u, w be in slots 1, 2, 3 with det-edges H(v,u) = λ₁, H(u,w) = λ₂, H(v,w) = λ₃ and nonzero scalar parts n, q, m. Then min(|n|, |q|, |m|) ≤ (3/2) max|λ_i|.

*Proof.* Solving (1): θ_v = X/(2nqm), θ_u = Y/(2nqm), θ_w = Z/(2nqm) with X = λ₁m − λ₂n + λ₃q, Y = λ₁m + λ₂n − λ₃q, Z = −λ₁m + λ₂n + λ₃q. Integrality θ_v ∈ (1/n)Z gives 2qm | X, and similarly 2nm | Y, 2nq | Z. Let |m| be the largest, Λ = max|λ_i|; then |X|, |Y| ≤ 3Λ|m|. If X ≠ 0 then |q| ≤ 3Λ/2; if Y ≠ 0 then |n| ≤ 3Λ/2; X = Y = 0 would give 2λ₁m = 0. ∎

*Check.* (1, 0), (7, 1), (−6, 1): H = 1·1 + 0·7 = 1, 7·1 + 1·(−6) = 1, 1·1 + 0 = 1. Smallest scalar part 1. In general (1,0), (q,1), (1−q,1) is a solution for every q.

---

## 2. Classification of small circuits

**Theorem 2.1. PROVED.** Let rows be subsets of size ≤ 3 of a vertex set. A set of at most four rows is a circuit iff, up to renaming, it is one of the following (rows listed in the order of φ; "type" of a vertex = the set of rows containing it).

| type | rows | φ |
|---|---|---|
| S1 | ∅ | (1) |
| S2(k) | F, F with \|F\| = k ∈ {1, 2} | (1, −1) |
| S3 | b ⊔ c, b, c (b, c ≠ ∅, disjoint) | (1, −1, −1) |
| P1a | {x,y}, {z}, {x,z}, {y} | (1, 1, −1, −1) |
| P1b | {x,y}, {z,w}, {x,z}, {y,w} | (1, 1, −1, −1) |
| P1c | {x,y,u}, {u}, {x,u}, {y,u} | (1, 1, −1, −1) |
| P1e | {x,y,u}, {z,u}, {x,z,u}, {y,u} | (1, 1, −1, −1) |
| P1f | {x,y,u}, {z,w,u}, {x,z,u}, {y,w,u} | (1, 1, −1, −1) |
| P2 | {x}, {y}, {z}, {x,y,z} | (1, 1, 1, −1) |
| P3 | {x,y}, {x,z}, {y,z}, {x,y,z} | (1, 1, 1, −2) |
| P4 | {x,y}, {x,z}, {y,z}, {z} | (1, −1, −1, 2) |

In each pattern a vertex may be replaced by several vertices of the same type as long as rows keep size ≤ 3 (by Lemma 4.2 such vertices behave as one vertex whose scalar part is the product). S2(3) does not occur: a hyperedge is determined by its three vertices. All patterns are realisable with three slots.

*Proof.* A vertex lying in exactly one row of a dependency forces that row's coefficient to vanish, so in a circuit every vertex lies in at least two rows, and the condition at a vertex of type S is Σ_{e∈S} φ_e = 0. The rows have rank |rows| − 1 iff the indicator vectors of the occurring types span φ^⊥. Sizes 1 and 2 are immediate. *Size 3:* if a type {1,2,3} occurs together with any pair type, one coefficient vanishes; two pair types {1,2}, {1,3} force φ = (1, −1, −1) and exclude {2,3}; so row 1 is the disjoint union of rows 2 and 3. *Size 4:* we need three independent zero-sum subsets of {1,2,3,4}. If some pair is zero-sum, normalise φ = (1, −1, a, b) and run through the remaining zero-sum conditions a+b, 1+a, a−1, 1+b, b−1, 1+a+b, a+b−1 (the sets {1,2,3}, {1,2,4} are never zero-sum). The consistent pairs of conditions give, up to symmetry, φ = (1,1,−1,−1), (1,1,1,−1) and (1,−1,−1,2). If no pair is zero-sum, two zero-sum triples force φ_i = φ_j = Σφ, three force φ = (1,1,1,−2), and a triple together with the full set forces a zero entry. For (1,1,−1,−1) the possible types are ac, ad, bc, bd, abcd, with ac + bd = ad + bc = abcd. A set of types spans dimension 3 iff it contains three of the four pair types, or two adjacent pair types and abcd. This gives P1a, P1b, P1c, P1e, P1f. For (1,1,1,−1) the types are 14, 24, 34 (P2); for (1,1,1,−2) they are 124, 134, 234 (P3); for (1,−1,−1,2) they are 12, 13, 234 (P4). Row 4 of P2 and P3 has size 3, which excludes repeated types there. ∎

---

## 3. Exact relations, gauge, rigidity

**Proposition 3.1 (gauge = twist kernel). PROVED.** Let M_≠ be M restricted to hyperedges with nonzero label. The exact relations (2) are invariant under n_w ↦ t_w n_w with log t ∈ ker_Q M_≠. When all labels are nonzero this is the rational twist kernel, so a vertex is rigid (twist note, Theorem 2) iff it is gauge-fixed. In that case χ_v = Σ_e a_e χ_{F_e} with rational a_e, and with D a common denominator,

|n_v|^D = ∏_e |H_e|^{D a_e}.

*Proof.* H_e is invariant iff Σ_{w∈F_e} log t_w = 0. The row-space statement is the definition of rigidity. ∎

Multiplying (2) by the product of all hidden scalar parts gives a multilinear polynomial. With x, y, z, w, u the scalar parts named in Theorem 2.1 and A_i, ρ in the order of the rows:

| type | exact relation | gauge dim | twist dim |
|---|---|---|---|
| S2(1) | (ρ_e − ρ_f) n_v = A_e − A_f | 0 | 0 |
| S2(2) | (ρ_e − ρ_f) xy = A_e − A_f | 1 | 1 |
| S3 | ρxy + Cx + By = A, i.e. (ρx + B)(ρy + C) = ρA + BC | 0 | 0 |
| P1a | A₁z + A₂xy − A₃y − A₄xz = ρxyz | 0 | 0 |
| P1b | A₁zw + A₂xy − A₃yw − A₄xz = ρxyzw | 1 | 1 |
| P1c | A₁ + A₂xy − A₃y − A₄x = ρxyu | 0 | 0 |
| P1e | A₁z + A₂xy − A₃y − A₄xz = ρxyzu | 1 | 1 |
| P1f | A₁zw + A₂xy − A₃yw − A₄xz = 0 (no registers, ρ = 0) | 2 | 2 |
| P2 | A₁yz + A₂xz + A₃xy − A₄ = ρxyz | 0 | 0 |
| P3 | A₁z + A₂y + A₃x − 2A₄ = ρxyz | 0 | 0 |
| P4 | A₁z − A₂y − A₃x + 2A₄xy = ρxyz | 0 | 0 |

For S3, write A, B, C for the rows b⊔c, b, c (with b = {x}, c = {y}) and ρ = ρ_a − ρ_b − ρ_c. The three-vertex S3 ({x,y,z} = {x} ⊔ {y,z}) is S3 with y replaced by the product yz. The gauge column assumes nonzero labels; label-0 rows enlarge it.

**Residue congruences.** For each nonzero row e containing w, Lemma 2 of the slope note gives b_w · (H_e/n_w) · R_e ≡ c_e (mod n_w) (for an anchored vertex, b_w ≡ c_e R_e^{−1}). A vertex in two nonzero rows gets the consistency congruence c_e (H_f/n_w)R_f ≡ c_f (H_e/n_w)R_e (mod n_w). In every type with twist dimension 0 the slopes are the unique rational solution of (1), so full integrality is n_w θ_w ∈ Z for that solution. An *anchored* vertex (one with a row {w}) has θ_w = A_e/n_w − ρ_e, so b_w = A_e − n_w ρ_e.

*Numerical checks* with x = (2,1), y = (3,1), z = (5,1), w = (7,2) and registers (1,1), with (2,1) where stated. For P2: A = (5, 7, 11, 31), ρ = 6, and 75 + 70 + 66 − 31 = 180 = 6·30. For P4: A = (11, 17, 23, 11), ρ = 3, and 55 − 51 − 46 + 132 = 90 = 3·30. For P3: A = (11, 17, 23, 31), ρ = 3, and 55 + 51 + 46 − 62 = 90. For P1a with the {z}-row registers (1,1), (2,1): A = (11, 17/2, 17, 7), ρ = −1/2, and 55 + 51 − 51 − 70 = −15 = −½·30. For P1b: A = (11, 52, 17, 34), ρ = 0, and 385 + 312 − 357 − 340 = 0. For P1c: A = (31, 11, 17, 23), ρ = 0, and 31 + 66 − 51 − 46 = 0.

---

## 4. Tools

**Lemma 4.1 (pin kill; robust). PROVED.** Suppose v lies in a hyperedge e whose other two vertices are a pin π = (p₀, q₀) and a register (s, μ), with label c. Then for each n the residues b_v mod n of solutions lie in a set of size at most 2|p₀|·d(|c − np₀μ|) = n^{o(1)}, except for at most one value of n. If the other two vertices are pins, b_v is determined mod n/gcd(n, P), where (P, Q) is their product, and n is bounded if P = 0. So no gadget containing such a hyperedge at v is a VIS gadget.

*Proof.* T = H(v, πr) with πr = (p₀s, p₀μ + q₀s), so s(nq₀ + b p₀) = c − np₀μ. When the right side is nonzero, nq₀ + bp₀ is one of its divisors d, and p₀b ≡ d (mod n). If p₀ = 0 then n q₀ s = c bounds n. Two pins give nQ + bP = c. ∎

*Check.* p₀ = 1, q₀ = 0, μ = 1, c = 1, n = 11: s·b = −10, so b ∈ {±1, ±2, ±5, ±10}, giving residues {1, 2, 5, 6, 9, 10} mod 11. v = (11, 4) never occurs with this label.

**Lemma 4.2 (merging). PROVED.** If free vertices x, y lie in exactly the same hyperedges of a gadget, then replacing (x, y) by ((1, 0), xy) (ring product, in the slots of x and y) is again a solution. So neither x nor y can be the vertex of a VIS gadget.

*Proof.* Every hyperedge containing one contains the other, and (1,0)·xy = xy, so every ℓ(x y W) is unchanged. The new x has scalar part 1 while every register is unchanged. ∎

*Check.* x = (7,3), y = (2,1), r₁ = (5,1), r₂ = (3,2): T(x,y,r_i) = μ_i n_x n_y + s_i H(x,y) = 14 + 5·13 = 79 and 28 + 3·13 = 67. Merged: x′ = (1,0), y′ = (14,13), H(x′,y′) = 13, giving the same labels 79 and 67. Likewise x = (11,4), y = (3,1), r₁ = (5,1): 33 + 5·23 = 148; x′ = (1,0), y′ = (33,23) gives 148.

**Definition.** The *free component* C(v) of v is the set of hyperedges reachable from a hyperedge containing v by repeatedly passing to hyperedges sharing a free vertex. Its register tuple t is the list of register values occurring in C(v). The *fibre* over t is the set of solutions of C(v) with these register values.

**Theorem 4.3 (register cut). PROVED.** Let G be a VIS gadget for (v, s). Then there is a set Σ of register tuples of C(v) such that (i) every pair (n, b) with b a unit mod n is realised by a solution of C(v) with tuple in Σ, and (ii) for t ∈ Σ, every solution in the fibre over t with v primitive has the same |n_v|. In particular |n_v| = F(t) for a function F on Σ.

*Proof.* G = C(v) ∪ Y with Y sharing only registers and pins with C(v). Let Σ be the set of tuples that occur in solutions of G. Fix t ∈ Σ and one solution of Y with these register values; this fixes s, whether s lies in Y or in C(v). Any solution of C(v) over t combines with it, since no free vertex is shared and registers enter only through their values. Soundness gives |n_v| = |s| for all of them. Completeness gives (i). ∎

**Dual form.** By Proposition 5 of the twist note, with all scalar data fixed, the lattice problem of G is the direct sum of those of C(v) and Y, because the free vertices are disjoint and registers are constants. So the certificate set Φ(G) = Φ(C(v)) ⊕ Φ(Y). Y-certificates see only Y-data and register values. A certificate rejecting s ≠ ±n_v must therefore come from C(v), and C(v)-certificates accept every fibre point over t. Theorem 4.3 is exactly what criterion (2) of the twist note requires top-down.

**Lemma 4.4 (size lemma and descent). PROVED.** If a circuit has ρ ≠ 0 in (2), then every solution has a nonzero row e with |H_e| ≤ Σ_f |φ_f A_f| / |ρ|. Fixing the hidden vertices of that row (finitely many choices) absorbs them into the A's and gives a relation of the same shape on the remaining rows. Iterating, the fibre over t is a finite union of pieces. In each piece a set B of hidden vertices takes fixed values, and the rest satisfy either nothing or a *homogeneous* relation Σ_{e∈R} φ_e A′_e/H′_e = 0.

*Proof.* |ρ| ≤ Σ|φ_f A_f|/min|H_f|. ∎

---

## 5. Classification theorem for single-circuit free components

Let 𝒳 be the class of gadgets G whose free component C(v) is a single circuit of Theorem 2.1, with registers in all non-free slots of C(v) and arbitrary labels. Pins are registers whose value the rest of the gadget fixes, so they are covered.

**Theorem 5.1. PROVED** (except where marked).

(a) *Killed:* v is merged with another vertex (S2(2) at both vertices; the product-type vertices of S3 and the multiplicity variants); C(v) has no register (P1f, and any circuit all of whose rows are triples); v lies in a row of the type in Lemma 4.1.

(b) *Finite fibres:* in every other case, the fibre of n_v over t is finite outside an explicit degenerate locus D_X(t), given below. On D_X the fibre is a positive-dimensional family over Q; it is infinite whenever one integral point satisfies the congruences, and in the integral-line cases that suffices. VIS through G holds iff the rest of the gadget defines, on a covering set Σ of tuples outside D_X on which the root is unique, the map t ↦ |n_v|.

(c) *Explicit roots.*
- S2(1): n_v = (A_e − A_f)/(ρ_e − ρ_f), the Cramer quotient (c_e R_f − c_f R_e)/(Q_e R_f − Q_f R_e), with b_v = (c_f Q_e − c_e Q_f)/(Q_e R_f − Q_f R_e). D: ρ_e = ρ_f.
- S3, v = x: n_x = (d − B)/ρ for a divisor d of K = ρA + BC (after clearing denominators) with complementary factor ≡ C (mod ρ). D: ρ = 0 (a line), K = 0 (one coordinate fixed, the other free).
- P2, v = x: by Lemma 4.4 one of x, y, z is bounded by C(t). If x is not the bounded one, x is a Möbius function of the free remaining variable, hence takes finitely many integer values, unless the bounded value is y₀ = A₂/ρ or z₀ = A₃/ρ. D: ρ = 0 or these special values.
- P4, v = x or y: if z = z₀ is bounded, (2A₄ − ρz₀)xy − A₃x − A₂y + A₁z₀ = 0 is a hyperbola. D: z₀ = 2A₄/ρ, or ρ = 0.
- P3, v any: if two of the three are bounded, the third solves (A₁ − ρxy)z = 2A₄ − A₂y − A₃x, etc. D: the coefficient vanishes, or ρ = 0 (a plane).
- P1a, v = x: y or z is bounded (Lemma 4.4); with z₀ fixed, x = (A₃y − A₁z₀)/((A₂ − ρz₀)y − A₄z₀) is Möbius in y. D: z₀ = A₂/ρ or y₀ = −A₄/ρ, or ρ = 0.
- P1c: |u| ≤ min(|xyu|, |xu|, |yu|), so u is bounded; then (A₂ − ρu₀)xy − A₄x − A₃y + A₁ = 0. D: u₀ = A₂/ρ, or ρ = 0.
- P1b, P1e with registers: a row product is bounded when ρ ≠ 0, and the remaining relation is a hyperbola in one gauge-free coordinate pair. With ρ = 0 they are frame relations (twist dimension 1), handled with frames.

*Proof.* (a) Lemmas 4.1 and 4.2. With no register, G = C(v) ⊔ Y shares only pins, so v can be replaced by any other solution of C(v) with a different |n_v| (e.g. a frame changes (p, q)). (b), (c): Lemma 4.4 followed by the listed one- or two-variable equations. A Möbius function (αy + β)/(γy + δ) with αδ − βγ ≠ 0 takes integer values at finitely many integers y, since it equals α/γ + κ/(γy + δ). The finite-fibre case of (b) is Theorem 4.3. On D the remaining equation is linear, so its integral points form an arithmetic progression intersected with periodic congruences. ∎

**S2(1) never puts n_v into a register (PROVED).** All registers of C(v) lie in the two rows at v. If a row has c ≠ 0, then gcd(s_i, n_v) | c, so s_i ≠ ±n_v for |n_v| > |c|. If a row (v, r₁, r₂) has label 0, then θ_v = −(μ₁/s₁ + μ₂/s₂). The condition |n_v| = |s₁| forces s₂ | μ₂s₁, and then b_v ≡ −(μ₁ + k) (mod s₁) with k = μ₂s₁/s₂ ranging over at most 2d(|μ₂s₁|) values. The residues are divisor-thin.

**Can the divisibility conditions of the same configuration supply the cubic quotient? No.** In S2(1) the divisibility conditions are exactly Δ | c_eR_f − c_fR_e and Δ | c_fQ_e − c_eQ_f (Δ = Q_eR_f − Q_fR_e), i.e. integrality of (n_v, b_v). Replacing v by a register (s, β) turns the two rows into visible relations with the same Cramer solution, but now with b = β constant. So the visible version defines s = F(t) only on {t : G(t) = β}, where b_v = G(t), and on that set the residue of v is fixed. A residue-free copy would need "s = F(t)" without G. That is a vertex (s, b) with s a register value and b free, which is VIS itself. The configuration's own conditions add nothing.

### Hand checks of the families

*S2(1) at (7,3).* Rows (v, (2,1), (5,1)) and (v, (1,1), (4,1)): labels 7·2 + 7·5 + 3·10 = 79 and 7 + 28 + 12 = 47. W_e = (10, 7), W_f = (4, 5), Δ = 7·4 − 5·10 = −22. Then n = (79·4 − 47·10)/(−22) = 7 and b = (47·7 − 79·5)/(−22) = 3.

*S2(1) at (11,4).* Rows (v, (2,1), (3,1)) and (v, (1,1), (5,1)): labels 22 + 33 + 24 = 79 and 11 + 55 + 20 = 86. W_e = (6, 5), W_f = (5, 6), Δ = 25 − 36 = −11. Then n = (395 − 516)/(−11) = 11 and b = (430 − 474)/(−11) = 4.

*S3 at (7,3), with the full fibre.* x = (7,3), y = (2,1). Row a = (x, y, (1,1)): c_a = 14 + 13 = 27. Row b = (x, (2,1), (5,1)): c_b = 79. Row c = (y, (1,1), (3,1)): c_c = 2 + 6 + 3 = 11. So A = 27, ρ_a = 1, B = 79/10, ρ_b = 7/10, C = 11/3, ρ_c = 4/3, and ρ = −31/30. Then (ρx + B)(ρy + C) = (2/3)(8/5) = 16/15 = ρA + BC = (−837 + 869)/30. In integers: (237 − 31x)(110 − 31y) = 960. The divisors of 960 reduced mod 31 are {1,2,3,4,5,6,8,9,10,12,15,16,17,18,20,23,24,27,29,30}, so the only divisor ≡ 20 is 20, and no divisor is ≡ 11. Hence the unique point is x = 7, y = 2, with θ_x = 79/70 − 49/70 = 3/7 and θ_y = 11/6 − 8/6 = 1/2. The fibre over this tuple is {v = (7,3)}.

*S3 at (11,4), with the full fibre.* x = (11,4), y = (3,1). Rows: (x, y, (1,1)) with c_a = 33 + 23 = 56; (x, (2,1), (3,1)) with c_b = 79; (y, (1,1), (2,1)) with c_c = 3 + 6 + 2 = 11. So ρ = 1 − 5/6 − 3/2 = −4/3, and (79 − 8x)(33 − 8y) = −81. Divisors d ≡ 7 (mod 8) with −81/d ≡ 1 (mod 8) are d ∈ {−1, −9, −81}, giving x ∈ {10, 11, 20}. For x = 10, θ_x = 79/60 − 50/60 = 29/60 ∉ (1/10)Z; for x = 20, θ_x = −21/120 ∉ (1/20)Z. Only x = 11 remains (θ_x = 4/11, θ_y = 1/3, and 4/11 + 1/3 = 23/33 = 56/33 − 1). The fibre is {(11,4)}.

So in type S3 the fibre can be a single point, and the reduction in Theorem 5.1(b) is not vacuous. A gadget would still need the rest of G to define the root on a covering set.

---

## 6. EQN and coprime multiplication inside 𝒳

**Proposition 6.1 (forced equal scalar parts tie residues). PROVED for the three factorising cases.** The relation polynomial of a type in 𝒳 has a factor n_u − n_v only in the following cases (with nonzero x where needed):
- P1a with A₁ = A₃, A₂ = A₄, ρ = 0: (z − y)(A₁ − A₂x) = 0;
- S3 with A = 0, B = −C, ρ = 0: C(x − y) = 0;
- P1b with all A_i equal, ρ = 0: (z − y)(w − x) = 0.

In each case θ_u − θ_v is a difference of two rows, hence visible: θ_y − θ_z = ρ₃ − ρ₁ (P1a, P1b), and θ_x + θ_y = −ρ_a (S3). So b_u − b_v = ±n·(visible rational) (resp. b_u + b_v). In every case one of three things happens:
(i) the visible rational has denominator coprime to n up to a bounded factor (whenever the rows involved have nonzero labels, by near-coprimality), and then the residues agree mod n up to a subgroup of bounded order;
(ii) some register value is divisible by n with arbitrary cofactor, which is denominator divisibility, a form of the crux;
(iii) independence is restored only by an equal-product tie R_e = κR_f between register products, as in A₂ = A₄ or B = −C with different registers. This is a multiplicative relation on registers of coprime-multiplication strength.

*Proof for P1a.* Since A₂ = A₄, b_y − b_z = n(ρ₂ − ρ₄) = n(ρ₃ − ρ₁) = n(μ₃/s₃ − μ₁/s₁). If c₁, c₃ ≠ 0, then gcd(s₁, n), gcd(s₃, n) | c₁c₃. Integrality forces s₁s₃/g | μ₃s₁ − μ₁s₃ with g bounded, hence either μ₃/s₃ = μ₁/s₁ (b_y = b_z) or min(|s₁|, |s₃|) is bounded, and then b_y − b_z ∈ (n/g′)Z with g′ bounded. If c₁ = c₃ = 0, independence needs μ₃/s₃ − μ₁/s₁ ≡ δ/n (mod Z) with δ arbitrary, which forces a register divisible by n. With identical anchors (the only visible way to get A₂ = A₄ without a product tie) the residues are equal. The other two cases are the same computation. ∎

**Coprime multiplication.** A register equal to s₁s₂ (coprime) appears in 𝒳 only as the scalar part of a vertex anchored by a label-0 row: v = ±(s₁s₂, −(μ₂s₁ + μ₁s₂)). Copying it to a register is VIS restricted to such vertices. By the S2(1) paragraph of Section 5 no type of 𝒳 does this. Within 𝒳, CM is equivalent to that restricted visibility and is not supplied.

---

## 7. Triple-free hyperedges

**Lemma 7.1. PROVED.** T(x, y, z) = H(x, yz), where yz is the ring product (scalar part n_y n_z, slope θ_y + θ_z, content dividing the label on a nonzero hyperedge). So a system of triple hyperedges is a det-graph on *terms* (vertices and products of two vertices). The product gadget of the earlier product note realises each product as a vertex.

**Lemma 7.2 (block gcd). PROVED.** If H(x_i, w_k) = λ_ik for i, k ∈ {1, 2} and D = det Λ ≠ 0, then det(w₁, w₂) and det(x₁, x₂) divide D. In particular gcd(n_{w₁}, n_{w₂}) | D.

*Proof.* In (n, b) coordinates X J Wᵀ = Λ with J = [[0,1],[1,0]], so det X · det W = −D. Also g = gcd(n_{w₁}, n_{w₂}) divides det W = n_{w₁}b_{w₂} − b_{w₁}n_{w₂}. ∎

*Check.* x₁ = (1,0), x₂ = (0,1), w₁ = (2,1), w₂ = (4,1): Λ = [[1,1],[2,4]], D = 2, det W = −2, gcd(2,4) = 2.

**Theorem 7.3 (K_{2,2,2}). PROVED.** Let x₁, x₂ | y₁, y₂ | z₁, z₂ be free vertices in three slots, with all eight triple hyperedges (x_i, y_j, z_k) carrying nonzero labels c_ijk.
(a) If the 2×2 slice (c_{i j k})_{i,k} at fixed j is nonsingular with determinant D_j, then |n_{y_j}| ≤ |D_j|; likewise for slices at fixed i or k.
(b) If all six slices are singular, then c_ijk = α_iβ_jγ_k, and at least two of the three slot pairs satisfy n_{x₂}/α₂ = n_{x₁}/α₁ with θ_{x₁} = θ_{x₂} (copies up to bounded factors). The configuration collapses to two triples sharing a pair, i.e. two det-edges from the remaining pair to one product.

*Proof.* (a) View (x_i, y_j, z_k) as H(x_i, y_jz_k) and apply Lemma 7.2 to w_k = y_jz_k. Then n_{y_j} | gcd(n_{y_j}n_{z₁}, n_{y_j}n_{z₂}) | D_j. (b) A slice with nonzero entries is singular iff it has rank one. Slices at j = 1, 2 give c_{ijk} = u_i^{(j)} v_k^{(j)}. Slices at fixed k force u^{(1)} ∝ u^{(2)}, so c = u_i w_{jk}, and slices at fixed i make w rank one. Put X_i = n_{x_i}/α_i, etc. The hyperedges read u_i + v_j + w_k = 1/(X_iY_jZ_k), with u, v, w the slopes. Then u₁ − u₂ = (1/X₁ − 1/X₂)/(Y_jZ_k) for all four (j, k). If X₁ ≠ X₂, then Y_jZ_k is constant, so Y₁ = Y₂ and Z₁ = Z₂, and the slope differences vanish. If X₁ = X₂, then u₁ = u₂, and the same argument applies to the y- and z-differences. ∎

**Proposition 7.4 (two triples sharing two vertices). PROVED.** Hyperedges (x, y, z) with label c and (x, y, w) with label d, with pairwise coprime scalar parts, are solvable iff n_x n_y | c n_w − d n_z. This is H(z, xy) = c, H(w, xy) = d, so dz − cw is H-orthogonal to the product xy. With a single register in place of w, the hyperedge (x, y, r) reads λs + μn_xn_y = d with λ = H(x, y): a det-edge with *variable* label. Two such hyperedges on the same pair give, by Cramer, λ = (c₁μ₂ − c₂μ₁)/(μ₂s₁ − μ₁s₂), so λ lies in a finite set (or the registers are tied affinely), and n_xn_y = (c₁ − λs₁)/μ₁: a det-edge plus a reader.

*Check.* (2,1), (3,1), (5,1), (7,2): T = 6 + 10 + 15 = 31 and 12 + 14 + 21 = 47; 31·7 − 47·5 = −18 = 6·(−3). Residues: b_z ≡ 31·6⁻¹ ≡ 1 (mod 5) and b_w ≡ 47·6⁻¹ ≡ 2 (mod 7), as given.

**What registers read.** A register reads N_A N_B only through a hyperedge whose other two terms A, B have fixed pairing (a reader). By Lemma 7.1 this is a det-graph statement on terms. New hidden structure from triples: a frame coordinate can be a product, p = n_y n_z (frames over products). By Lemma 4.2 the factors are invisible unless y or z carries a further det-edge. A det-edge from y to a vertex u of known scalar part and residue fixes n_y mod n_u, and with |n_y| ≤ |p| this leaves boundedly many choices. So in K_{2,2,2}, in two triples sharing a pair, and in frames over products, the register relations obtained are still split forms ℓ(p,q)m(p,q) of a coprime pair. Whether larger triple systems read anything else is open.

---

## 8. Top-down design with the dual criterion

Criterion (2) of the twist note requires the following. For every scalar assignment with s ≠ ±n_v and every choice of the other hidden scalar parts, some φ ∈ Φ(n) has φ·γ(n) ∉ Z. For s = ±n_v and each unit residue, all certificates pass for some choice. Section 4 shows that the certificates split at registers (Theorem 4.3, dual form). So the design must make n_v a function of the registers of v's free component, on a covering set.

**Contradiction for a stated class (Theorem 5.1 restated).** No gadget whose free component C(v) is a single circuit with ≤ 4 rows and ≤ 3 free vertices per row is a VIS gadget, *unless* the rest of the gadget defines, on a covering set of register tuples, one of the explicit roots in Theorem 5.1(c). For S2(1) that is the Cramer quotient, and no register of C(v) equals it on a covering set. In all cases the needed definition is a divisibility or root-selection statement among register polynomials, i.e. a form of the crux on the visible side.

**Necessary shape of a VIS gadget beyond 𝒳.** The free component of v must have corank ≥ 2 (several exact relations), or a single circuit of ≥ 5 rows, or must make n_v register-determined with F a function that the visible theory can define. Frames with readers are the known example of the first kind (block circuit plus one S2(2)-type circuit per reader). There n_v = p is register-determined up to the gcd extraction of the twist note, §5.

---

## ESTABLISHED
1. Correction: the Farey triangle is an exact relation only as a 4-circuit with a label-0 conjugate copy, and its exact-relation gauge is (t, 1/t, t, 1/t). Pure det-triangles have a scalar part bounded by (3/2) max|λ| (Proposition 1.1).
2. Theorem 2.1: complete list of circuits with ≤ 4 rows of size ≤ 3 (S1, S2(1), S2(2), S3, P1a/b/c/e/f, P2, P3, P4), with φ.
3. Proposition 3.1 and the relation table: the exact relation of each type as a multilinear polynomial, gauge = rational twist kernel for nonzero labels, rigid ⟺ gauge-fixed, |n_v|^D = ∏|H_e|^{Da_e}. Numerical checks of eight relations.
4. Lemma 4.1 (pin kill, robust), Lemma 4.2 (merging), Theorem 4.3 (register cut, with its dual form), Lemma 4.4 (size lemma and descent).
5. Theorem 5.1: classification of single-circuit free components into killed vs finite-fibre with explicit roots and degenerate loci. Full fibre computations at (7,3) and (11,4) for S3, and Cramer checks at (7,3) and (11,4) for S2(1).
6. S2(1) never places n_v in a register on a covering set. Its divisibility conditions restate VIS and do not supply the cubic quotient.
7. Proposition 6.1: the three factorising EQN candidates tie residues, or need denominator divisibility, or need equal-product ties of registers.
8. Lemma 7.1, Lemma 7.2 (block gcd), Theorem 7.3 (K_{2,2,2}: bounded or rank-one collapse), Proposition 7.4 (two triples sharing a pair; two mixed hyperedges on a pair = det-edge + reader).

## KILLED
- VIS at any vertex merged with another (S2(2), product-type vertices of S3).
- VIS at v in a hyperedge with a pin and at most one register (any gadget).
- Pure det-triangles as an unbounded hidden structure.
- VIS through single circuits without registers, and on the degenerate loci D_X.
- EQN through the factorising single circuits (P1a, S3, P1b).
- K_{2,2,2} of triple hyperedges as a source of new unbounded structure.
- "Divisibility conditions of a C1 configuration supply its own cubic quotient."

## SURVIVES
- VIS through single-circuit components of finite-fibre type (S3, P1a, P1c, P2, P3, P4, and P1b/P1e with registers) whose root the visible side could define on a covering set; S3 fibres can be single points (checked). In particular: does some covering set make n_x equal to the anchor register of y in P1a or S3? The ℓ-local test gives no obstruction.
- Free components of corank ≥ 2 that are not frames, and circuits with ≥ 5 rows.
- Larger systems of triple hyperedges (frames over products whose atoms carry further det-edges).

## NEXT
1. Corank 2: classify pairs of circuits sharing v (e.g. S3 + S2(1), P1a + reader) and decide register-determinacy; the descent lemma extends row by row.
2. For S3 and P1a, decide whether the visible theory can define the root on a covering set. Equivalently, decide whether it can express "ρs + B divides K" for register polynomials; a negative answer would kill all of 𝒳.
3. Extend the merging lemma to vertices whose hyperedge sets differ only by label-0 rows (copies), which would kill the multiplicity variants of P4 outright.

## Weakest steps
1. Theorem 5.1(b) on the degenerate loci: an infinite fibre is asserted only when the linear family has one integral point satisfying the congruences. The proof does not claim this always happens; the kill there is "fibre not finite or empty".
2. The P1b/P1e entries of Theorem 5.1(c) are stated at the level of the size lemma plus a hyperbola. The ρ = 0 (frame) case is deferred to the frame analysis.
3. Proposition 6.1 covers only factorisations of the relation polynomial by n_u − n_v. Equal scalar parts forced through congruences alone are not excluded.
4. Theorem 7.3(b) identifies copies up to bounded factors (contents divide labels); the bounded factors are not tracked.
5. "What registers read" for general triple systems (Section 7, last paragraph) is a sketch beyond the classified configurations.
