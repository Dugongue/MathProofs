# The dual-number cube: the twist kernel, bounded rigid slopes, and decoupling of the additive sort

Notation as in the slope note: vectors v = (n_v, b_v) = n_v + b_v ε, T(x, y, z) = n_x n_y b_z + n_x n_z b_y + n_y n_z b_x, slope θ_v = b_v/n_v when n_v ≠ 0, and for a hyperedge e with all scalar parts nonzero, N_e = product of the three scalar parts, so that the hyperedge reads Σ_{v∈e} θ_v = c_e/N_e.

Vertices are *free*, *pins* (constant vectors), *scalar registers* (on a line {(s, μ)}, μ ≠ 0 fixed), or *slope registers* (on a line {(ν, t)}, ν ≠ 0 fixed; these are free vertices whose scalar part happens to be fixed, and are counted as free below). Vertices restricted to other affine lines behave like scalar registers: on such a line the ε-part is an affine function of the scalar part, so the slope is a constant plus a constant over the scalar part, which is bounded; the statements below hold with "scalar register" read in this wider sense (details in `DecouplingAudit.md`).

## 1. The slope system

Fix a solution. Let V′ be the set of free vertices with nonzero scalar part and E′ the set of hyperedges all of whose vertices have nonzero scalar part. Let M′ be the 0/1 incidence matrix E′ × V′. Then

M′ θ = γ,  γ_e = c_e/N_e − Σ_{pins and scalar registers w ∈ e} θ_w.   (1)

A hyperedge outside E′ has a vertex x with n_x = 0 and reads b_x n_y n_z = c_e; it does not involve the ε-parts of its other vertices.

**Bound.** |γ_e| ≤ C₁ := max_e |c_e| + 3·max(|pin slopes|, |μ_r|), because |N_e| ≥ 1 and |μ_r/s_r| ≤ |μ_r|. C₁ depends only on the instance.

M′ depends only on the instance and on which vertices have scalar part 0 (the *zero pattern*; this includes pins such as (0, 1) and registers at value 0, whose hyperedges leave E′ and become scalar conditions); there are finitely many zero patterns.

## 2. Integer twists and rigid vertices

**Lemma 1 (integer twists).** For every κ ∈ ker M′ ∩ Z^{V′}, replacing b_w by b_w + κ_w n_w for all w ∈ V′ gives a solution with the same scalar parts. *Proof.* Slopes shift by κ_w and Σ_{w∈e} κ_w = 0 on E′; hyperedges outside E′ do not see these ε-parts; pins and scalar registers are untouched; slope registers keep their scalar part. ∎

Call w ∈ V′ *rigid* (for the given zero pattern) if every κ ∈ ker_Q M′ has κ_w = 0, i.e. the coordinate functional of w lies in the row space of M′. Then θ_w = φ_w · γ for a fixed rational vector φ_w depending only on M′.

**Theorem 2 (rigid slopes are bounded).** There is a constant C, computable from the instance, such that in every solution each vertex w with n_w ≠ 0 satisfies one of:

(a) |b_w| ≤ C |n_w|;
(b) there is an integer vector κ with κ_w ≠ 0 such that adding jκ_u n_u to every b_u (u ∈ V′, j ∈ Z) gives solutions with the same scalar parts.

*Proof.* If w is rigid, |θ_w| = |φ_w · γ| ≤ ‖φ_w‖₁ C₁; take C the maximum over the finitely many zero patterns and vertices (and over pins and registers, whose slopes are bounded by definition). If w is not rigid, a rational kernel vector with κ_w ≠ 0 can be scaled to an integral one; apply Lemma 1. ∎

So the ε-part of a vertex is either a bounded multiple of its own scalar part or can be shifted freely with all scalar parts fixed. No constraint system can force an ε-part to grow faster than linearly in its own scalar part.

## 3. Decoupling of the slope registers

**Theorem 3.** Let t = (t_1, …, t_k) be the values of the slope registers of an instance.

(i) The set of t occurring in solutions is a finite union of cosets of lattices in Z^k.
(ii) For every fixed assignment of all scalar parts, the set of t occurring is a union of cosets of a lattice Λ that depends only on the zero pattern.
(iii) Consequently, for any relation ρ(t; s) defined by a gadget between slope registers t and scalar registers (or hidden scalar parts) s, there are finitely many lattice cosets K_1, …, K_m ⊂ Z^k and sets S_1, …, S_m of scalar tuples with ρ = ⋃_i K_i × S_i.

*Proof.* Fix a zero pattern. Let π be the projection of Q^{V′} to the slope-register coordinates, U = π(ker_Q M′) and Λ = π(ker M′ ∩ Z^{V′}) (rescaled by the ν_i), a full lattice in U. By (1), t lies in U + B for a bounded set B depending only on the instance (Theorem 2 applied to the complement of U). The integer points of U + B form finitely many cosets of Λ. By Lemma 1 the set of t for fixed scalar parts is invariant under Λ. Hence it is a union of some of these finitely many cosets; this is (ii), and (i), (iii) follow by taking the union over zero patterns. ∎

**Corollary 4 (the additive sort carries finitely many classes).** Slope registers have full addition among themselves, but they interact with scalar parts only through finitely many lattice cosets. In particular none of the following relations is definable by any gadget, on any infinite set:

- t = s between a slope register and a scalar register (the earlier "EQ" criterion: its hypothesis can never be met);
- t = n_v between a slope register and a hidden scalar part (visibility into an integer slope);
- the swap θ ↦ 1/θ between integer slopes and unit fractions;
- t = k·s, or any relation in which a slope register is an unbounded function of scalar parts.

*Proof.* Each would be a relation ρ(t; s) with infinitely many distinct singleton fibres, which is not of the form in Theorem 3(iii). ∎

So visibility into an integer slope is impossible in every version, and so is the EQ criterion. The swap J and the lower unipotent map on free vectors are not excluded, but by Theorem 2 they can only hold on a cone of bounded slopes, and their known sufficiency proofs went through EQ; whether the cone versions suffice is open. Every route to undecidability must stay inside the scalar parts. The problem is equivalent to its restriction to instances without slope registers, by a computable finite disjunction (proved in `DecouplingAudit.md`).

## 4. The problem in scalar parts only

**Proposition 5 (dual criterion).** Fix nonzero scalar parts and write γ = γ(n) as in (1), with M the incidence matrix of free vertices. The instance has a solution with these scalar parts iff

for every φ ∈ Q^E with Σ_{e∋w} φ_e ∈ n_w Z for all free w:  Σ_e φ_e γ_e(n) ∈ Z.   (2)

*Proof.* Solvability is γ ∈ L := M·diag(1/n_w)·Z^V. The set of φ in (2) is exactly {φ : φ·L ⊂ Z}. If γ ∈ L then (2) holds. If γ is not in the Q-span W of L, some φ ∈ W^⊥ has φ·γ ∉ Z. If γ ∈ W ∖ L, the dual lattice of L in W* contains a functional that is integral on L and not on γ; extend it to Q^E. ∎

Two kinds of conditions are contained in (2).

- **Exact relations.** For φ in the left kernel of M (all multiples allowed): Σ_e φ_e (c_e/N_e − Σ_{r∈e} μ_r/s_r − pins) = 0. So the exact relations among scalar parts are precisely linear equations with constant coefficients among the reciprocals 1/N_e of the hyperedge products and the reciprocals of the registers: one equation per linear dependency among hyperedges. Example: a 2 × 2 block of determinant edges on free y_1, y_2, z_1, z_2 with labels λ_ij has the single dependency e_11 − e_12 − e_21 + e_22, and the exact relation λ_11/(n_{y_1} n_{z_1}) − λ_12/(n_{y_1} n_{z_2}) − λ_21/(n_{y_2} n_{z_1}) + λ_22/(n_{y_2} n_{z_2}) = 0. (A triangle of three determinant edges has independent rows and no exact relation; the relation n_w = n + q of a Farey triangle comes from a block of this kind together with the conjugate copies.)
- **Congruences.** The remaining φ give divisibility conditions. Example: one hyperedge with registers s, w and a free vertex of scalar part n gives (c − n(s + w))/(sw) ∈ Z.

**Remark 6 (gauge).** The exact relations involve hidden scalar parts only through the products N_e. They are invariant under n_w ↦ t_w n_w with ∏_{w∈e} t_w = 1 on every nonzero hyperedge. Along a single determinant edge this moves a factor from one endpoint to the other. The determinant graph of a frame is bipartite (the vertices of a Farey triangle on one side, their dual partners on the other), so a frame has a one-parameter gauge: t on one side, 1/t on the other. Over the integers the gauge is cut down to ±1 by coprimality, that is, by the congruence conditions and not by the exact relations. Genuine odd cycles of determinant edges with nonzero labels have all slopes rigid and force bounded scalar parts, so they cannot carry a Farey triangle with large denominators. Consequence: exact relations alone never determine a hidden scalar part of a frame; visibility through frames can only come from the congruence conditions.

## 5. What this says about visibility through a frame

Let v be a vertex of a frame with coprime parameters (p, q), n_v = p, and suppose the frame meets the rest of a gadget only through readers R_j = ± ℓ_j(p, q) m_j(p, q).

- **Frames deform additively.** In any solution the third vertex of a triangle has scalar part ±p ± q. Replacing p by mp with q fixed is again a frame, but the third vertex becomes mp ± q, which is not a multiple of p ± q. So a multiplier on one vertex, or a common multiplier, never moves a frame vertex. Multipliers on several vertices can (for example scalar parts (2, 3, 5) ↦ (4, 21, 25)), but they must satisfy the linear relation m_w n_w = ±m_u n_u ± m_v n_v, so they are simply changes of (p, q), and they change every reader. The reader ratio R_uv R_vw / R_uw always equals ±n_v².
- **Reduction.** For such a gadget, visibility of v is equivalent to the statement that the register part of the gadget defines, from the readers alone, the register s = ±p. With the three readers A = pq, B = p(p + q), C = q(p + q) of one triangle this is the relation s² = B − A, equivalently s² C = A B, on the set of reader triples. So visibility through frames is exactly the question whether the visible theory can extract the common factor of two readers.
- The residue of v is q̄ mod p, so the relation must hold with s = p for q in every unit class modulo p.

## 6. Status

Sections 1–4 are proved as written. Section 5 is a reformulation. Whether the visible theory defines s² C = A B on reader triples is open.
