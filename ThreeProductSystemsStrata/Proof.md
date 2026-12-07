# Three product constraints: closed systems, closing gadgets, and the strata of H_3

Informal written proofs, self-checked, not independently audited. No computation is used in any proof.

Status labels: PROVED-informal / CONDITIONAL on X / OPEN / KILLED / QUOTED (source; whether re-read).

## 0. Setting

- **H_n.** Input: a linear system over Z and n constraints l_i·l'_i = l''_i with integer affine forms in the unknowns z. Question: is there an integer solution? (Folders BilinearUsesAndIsotopes, MultiplicativeComplexityThresholds, TwoProductSystemsDecidable.)
- **Normal form** (BilinearUsesAndIsotopes, Lemma 1.6; QUOTED from the repository, re-read). Every H_n instance is computably equivalent to a finite disjunction of instances

  (N) ∃ y ∈ Z^s : Φ(p(y)) = ψ(y),  p(y) := (a_1(y)b_1(y), …, a_n(y)b_n(y)),

  where the arguments a_i, b_i are affine in y, the map y ↦ v(y) := (a_1, b_1, …, a_n, b_n) is injective (so s ≤ 2n), Φ : Q^n → Q^e is a rational linear surjection and ψ is rational affine. All divisibility side conditions have already been absorbed into the residue class of y. The integer e is the **exact rank**; d := n − e is the **deficiency**.
- Because v is affine and injective, y is a rational affine function of v on the image, and there are constants with |y| ≤ C(1 + max_j |v_j|). Every coordinate of v lies in (1/D)Z for a fixed D, so every nonzero value of a coordinate has absolute value at least ε := 1/D.

An instance is **closed** if e = n, i.e. every product value is an affine function of the arguments: in (N) this reads a_i(y)b_i(y) = μ_i(v(y)) with μ_i rational affine. More generally, in the original format, an instance is closed if each l''_i agrees, on the solution lattice of the linear system, with an affine function of the 2n arguments.

## 1. Closed systems drop one product

**Theorem 1.** A closed H_n instance is computably equivalent to a finite disjunction of H_{n−1} instances. **PROVED-informal**, elementary, no quoted results beyond the normal form.

*Proof.* Write the instance as a_ib_i = μ_i(v), i = 1, …, n, with v = v(y). Let c_0 bound the constants and c_1 the coefficients of all μ_i. Let y be a solution and M := max_j |v_j|. If M = 0 then v = 0, a single point, checked directly. Otherwise M ≥ ε. Pick an argument with |v_j| = M; it is a factor of some constraint i, and its partner factor w satisfies

 |w| = |μ_i(v)| / M ≤ (c_0 + 2n c_1 M)/M ≤ c_0/ε + 2n c_1 =: β.

So in every solution some argument (one of the 2n) is the partner of a maximal argument and takes one of the finitely many values θ ∈ (1/D)Z ∩ [−β, β]. For each pair (argument, θ) form the instance with the extra linear equation "argument = θ"; constraint i becomes the linear equation θ·(other factor) = μ_i(v). What remains is a linear system with n − 1 product constraints, i.e. an H_{n−1} instance (clear denominators). Every solution of the original lies in one of these finitely many instances, and every solution of any of them solves the original. □

There is no need for the shift step of TwoProductSystemsDecidable Lemma 1, nor for the fullness hypothesis s = 2n there: once all products are pinned by affine functions of the arguments, the partner of the largest argument is bounded. The same argument, for a single bilinear map instead of n products, is BilinearUsesAndIsotopes Theorem 1.8(b); in classical terms it is a Runge-type argument (every product forces a split boundary).

**Corollary 2.**
(a) Every H_3 instance of exact rank 3 is decidable, with no condition on s. This extends TwoProductSystemsDecidable Corollary 3 (which needed s = 6). **PROVED-informal**, given that H_2 is decidable (TwoProductSystemsDecidable Theorem 2).
(b) The case "e = 2, s ≤ 3" of H_2 (two quadrics in at most three unknowns) is decided by Theorem 1 and H_1, without the genus 0 and Baker–Coates algorithms quoted in TwoProductSystemsDecidable Theorem 2(b). So H_2 is decidable using only Grunewald–Segal (for e ≤ 1) as an outside input. **PROVED-informal.**
(c) In general: if H_{n−1} is decidable then closed H_n is decidable.

## 2. Closing costs one product per unpinned direction; closed systems are universal

**Theorem 3 (closing gadget).** Every H_n instance is equivalent (same solvability, explicit translation) to a closed H_{2n} instance. More precisely, an instance of deficiency d is equivalent to a closed H_{n+d} instance. **PROVED-informal.**

*Proof.* For a value form l''(z) add a new unknown g and the product constraint

 l''(z) · g = l''(z) + g − 1, equivalently (l''(z) − 1)(g − 1) = 0.

Every solution of the old system extends by g = 1, and the new system implies the old one. After adding the gadget for l''_i, the form l''_i is itself an argument, so the old product value l''_i is an affine function of the arguments, and so is the gadget's value l''_i + g − 1. Adding the gadget for every i makes every product value an affine function of the arguments: the new instance has 2n products and is closed. For the sharper count, the product values are pinned modulo a space of dimension d (the deficiency, read off from (N) with the original unknowns); adding gadgets for d value forms spanning a complement suffices. □

**Corollary 4.**
(a) Closed H_m is undecidable for m ≥ 214 = 2·107. **CONDITIONAL** on the preprint universal system used in MultiplicativeComplexityThresholds (Sun, arXiv:2609.01594v3), exactly as for the bound 107 there.
(b) So "closed" is not a decidable class: Theorem 1 lowers the level by one, nothing more. With (a) and Theorem 1, the least undecidable level of closed systems lies between m*(H) + 1 and 2m*(H).

**Example 5 (KILLED: "closed solution sets are finite unions of lattice cosets").** It is tempting to iterate Theorem 1 and conclude that closed solution sets are semilinear. That is false already for three products. Take unknowns (x, y, u, g) and

 x·x = u, y·y = (u − 1)/2 (with u odd), u·g = u + g − 1.

All three values are affine in the arguments x, y, u, g, so the instance is closed. Its solutions are g = 1, u = x², x² − 2y² = 1 (and g arbitrary when u = 1, i.e. x = ±1, y = 0): the Pell orbit, not a finite union of lattice cosets. The recursion breaks because fixing the bounded factor g = 1 frees u. **PROVED-informal.**

## 3. The strata of H_3

Apply (N) with n = 3. Cases by e.

- e = 0: no constraint; solvable iff the residue class is nonempty. Decidable.
- e = 1: one quadratic equation in at most 6 unknowns. Decidable (Siegel; Grunewald–Segal, QUOTED, not re-read).
- e = 3: Corollary 2(a). Decidable.
- e = 2: Φ has a one-dimensional kernel spanned by κ = (κ_1, κ_2, κ_3). Write S := supp κ.

**Theorem 6 (map of the e = 2 stratum).** **PROVED-informal**, given the inputs named in each item.

(i) |S| = 1, say κ = (0, 0, 1). Then Φ does not involve p_3, and the instance is a_1b_1 = ψ_1(y), a_2b_2 = ψ_2(y): an H_2 instance. Decidable (TwoProductSystemsDecidable Theorem 2).

(ii) |S| = 2, say κ = (0, κ_2, κ_3). The instance is

 a_1b_1 = ψ_1(y), q(y) := κ_3a_2b_2 − κ_2a_3b_3 = ψ_2(y).

Let ρ be the rank of the linear parts of a_2, b_2, a_3, b_3, let w ∈ Q^ρ be coordinates for them, and let Q̄ be the quadratic part of q as a form in w. The instance is decidable when:
 (Z) Q̄ = 0;
 (D) Q̄ is definite (positive or negative) on Q^ρ (this forces ρ ≤ 2);
 (Sp) ρ = 2 and Q̄ = ℓℓ' with ℓ, ℓ' independent rational linear forms.

(iii) |S| = 3. After scaling, the instance is a_1b_1 − c_1a_3b_3 = ψ_1, a_2b_2 − c_2a_3b_3 = ψ_2 with c_1c_2 ≠ 0. It is decidable when some nonzero member λq_1 + μq_2 of the pencil (q_j the left sides), viewed as a quadratic form on the span of the linear parts of the arguments it involves, is definite.

*Proof.* M denotes the maximum of |v_j| over all six arguments, and |y|, |ψ_j(y)| ≤ C(1 + M).

(Z): q is affine, the second equation is linear, and one product remains: H_1.

(D): Q̄ definite gives |q| ≥ c|w|² − C|w| − C. If M is attained at a_1 or b_1, its partner is at most (c_0 + C M)/M, bounded; fixing it makes the first equation linear and leaves the single quadratic equation q = ψ_2 (Grunewald–Segal). Otherwise M is attained among a_2, b_2, a_3, b_3, so M ≤ C(1 + |w|), and c|w|² − C|w| − C ≤ |ψ_2| ≤ C(1 + |w|) bounds |w|, hence M, hence y: finitely many candidates.

(Sp): ℓ, ℓ' are coordinates on Q², so the linear terms of q can be absorbed: q = LL' + c with L, L' affine and independent, and max(|L|, |L'|) ≥ c'|w| − C. If M is at a_1 or b_1, proceed as in (D). Otherwise M ≤ C(1 + |w|) ≤ C(1 + max(|L|, |L'|)), and LL' = ψ_2 − c = O(1 + M), so min(|L|, |L'|) is bounded. Fix it: the second equation becomes linear and an H_1 instance remains.

(iii): Suppose first the member q_{12} := c_2q_1 − c_1q_2 = c_2a_1b_1 − c_1a_2b_2 is definite on the span of a_1, b_1, a_2, b_2. Then those four arguments are O(1 + √M), since q_{12} = c_2ψ_1 − c_1ψ_2 = O(1 + M). If M is attained among them, M = O(1 + √M), so M is bounded. Otherwise M is attained at a_3 or b_3; then |a_3b_3| = |a_1b_1 − ψ_1|/|c_1| = O(1 + M), so the partner of the maximal one is bounded; fixing it makes p_3 affine and leaves a closed H_2 instance, decidable. The members q_1 (involving p_1, p_3) and q_2 are handled in the same way, with the roles of the indices permuted. A definite member involving all three products bounds all six arguments by O(1 + √M), hence M. □

**What remains OPEN in H_3** (every remaining instance is e = 2):
- (ii) with Q̄ indefinite and anisotropic over Q, ρ = 2: the "product × Pell" shape pq = λ_1, r² − d t² = λ_2 (d > 0 not a square) posed in TwoProductSystemsDecidable §5;
- (ii) with ρ = 2 and Q̄ of rank 1, or with ρ ≥ 3 (for instance pq = ψ_1, rt − uv = ψ_2 with six independent arguments);
- (iii) when no member of the pencil is definite.

## 4. The product × Pell residual: the size method fails

**Proposition 7 (KILLED: a shift-and-bound proof for the Pell stratum).** The H_3 instance

 pq = r, r² − 2t² = p

(stratum (ii), κ = (0, 2, 1), Q̄ = r² − 2t² anisotropic) has infinitely many integral points on every fibre q = κ ≠ 0. So its integral points are Zariski dense in the surface, and no statement of the form "solutions lie on finitely many explicit curves plus a finite set" (TwoProductSystemsDecidable Theorem 5) can hold on this stratum. **PROVED-informal.**

*Proof.* On the fibre q = κ ≠ 0 we need r ≡ 0 (mod κ), p = r/κ and κr² − r − 2κt² = 0. Multiplying by 4κ gives

 X² − 2Y² = 1, X := 2κr − 1, Y := 2κt.

Conversely, integers X, Y with X² − 2Y² = 1, X ≡ −1 (mod 2κ²) and Y ≡ 0 (mod 2κ) give integers r = (X + 1)/(2κ) ≡ 0 (mod κ), t = Y/(2κ) and p = r/κ on the fibre. Let ε = 3 + 2√2 and x_k + y_k√2 = ε^k. The ring Z[√2]/(2κ²) is finite, so ε^k ≡ 1 in it for all k in some subgroup kZ_0, with k_0 ≥ 1; for such k, x_k ≡ 1 and y_k ≡ 0 (mod 2κ²). Then X = −x_k, Y = y_k works, for infinitely many k. □

**Normal form of the stratum.** After rational shifts, the shape is pq = L(r, t), r² − d t² = up + vq + w. On the fibre q = κ ≠ 0 it is the conic κ(r² − dt² − vκ − w) = uL(r, t) together with κ | L(r, t), a single quadratic problem decided by Grunewald–Segal. The difficulty is the unbounded quantifier over κ, and Proposition 7 shows that fibres can be infinite, so no bound on |κ| comes from finiteness of fibres. In (★) of the H_2 problem the fibres were finite (split hyperbolas with nonzero right side), which is what the size argument exploited.

**Geometry (orientation only, not used in proofs).** The closure in P⁴ is a quartic del Pezzo surface. Its boundary at infinity is {pq = 0, r² = dt²}: four lines forming a 4-cycle, exchanged in pairs by √d ↦ −√d. In the H_2 family (★) the boundary 4-cycle consists of rational lines (split). So the split/non-split nature of the boundary cycle separates the decided H_2 residual from the open Pell stratum of H_3. In stratum (iii) with no definite member, the boundary can be a smooth curve of genus 1, the same boundary type as the affine cubic surfaces x³ + y³ + z³ = k. This is a statement about geometry, not evidence about decidability.

## 5. Where congruent numbers and three cubes sit

**Proposition 8 (congruent numbers: three products up to one nonvanishing condition).** n is congruent iff the system

 (Z − X)(Z + X) = nC, (X − W)(X + W) = nC, Y·Y = C

has an integer solution with Y ≠ 0. Without "Y ≠ 0" this is an H_3 instance of exact rank 2 (stratum (iii)), always solvable by Y = 0. **PROVED-informal** (the equivalence is the classical criterion "x and x ± n rational squares", QUOTED, standard).

**Lemma 9 (the cheapest congruence exclusion fails).** For odd n, every integer solution of X² + nY² = Z², X² − nY² = W² has 4 | Y. So no condition "Y odd" or "Y ≡ 2 (mod 4)" can replace Y ≠ 0. **PROVED-informal.**

*Proof.* It suffices to treat primitive solutions (all others are multiples). Z² + W² = 2X². If X is even then Z² + W² ≡ 0 (mod 8), so Z and W are even (odd squares sum to 2 mod 8); then nY² = Z² − X² ≡ 0 (mod 4) forces Y even, contradicting primitivity. So X is odd, Z² + W² ≡ 2 (mod 8) forces Z, W odd, and nY² = Z² − X² ≡ 0 (mod 8) gives 8 | Y², i.e. 4 | Y. □

The general obstruction: the four solution lines through Y = 0 lie over the 2-torsion of the congruent number curve, and excluding them with a fixed congruence would need a prime p, independent of the unknown generator, at which the reduction of the Mordell–Weil group is larger than its 2-torsion. We know no way to choose p uniformly in n. So the congruent number problem is in H_4 (TwoProductSystemsDecidable Proposition 9(b)) and **whether it is in H_3 is OPEN**. Sums of three cubes: also H_4, membership in H_3 **OPEN**; we did not find an encoding.

## 6. Thresholds

The bounds 3 ≤ m*(H) ≤ 107 and 2 ≤ m*(Q) ≤ 54 (upper bounds CONDITIONAL on the preprint system) are **not lowered** here. Theorem 3 shows that universal systems can be taken closed at the price of doubling, so lowering the upper bound must come from new universal constructions, not from the pinned/unpinned bookkeeping. The lower bound stays m*(H) ≥ 3; Theorem 6 pins the possible hardness of H_3 to the e = 2 strata listed as OPEN in §3.

## 7. Sources

- Repository folders BilinearUsesAndIsotopes (Lemma 1.6, Theorems 1.7, 1.8 re-read), MultiplicativeComplexityThresholds (§0–§2 re-read), TwoProductSystemsDecidable (all sections re-read).
- C. L. Siegel (1972); F. Grunewald, D. Segal, Math. Proc. Camb. Phil. Soc. 89 (1981): single quadratic equations. QUOTED, not re-read.
- Z.-W. Sun, arXiv:2609.01594v3 (universal system; only through MultiplicativeComplexityThresholds, for Corollary 4(a)).
- Runge's method (as described in F. Beukers, Sz. Tengely, arXiv:math/0512418, abstract read) for the classical background of Theorem 1.
- Classical congruent number criterion: QUOTED, standard.
