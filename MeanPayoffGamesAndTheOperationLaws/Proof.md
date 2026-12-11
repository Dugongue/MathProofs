# Mean-payoff games as a falsifier for the operation laws: proofs

Status: informal, not independently audited.

## 0. Conventions

A commutative monoid is written additively. M is *Clifford* if every element lies in a subgroup. Then M is a semilattice Y of abelian groups G_α with identities e_α, and the structure maps φ_{α,β}(x) = x + e_β (α ≤ β) (Clifford's theorem). π : M → Y is the projection, a homomorphism onto the semilattice of idempotents.

An automorphism σ of M sends idempotents to idempotents and subgroups to subgroups. So it induces an automorphism σ̄ of Y with π∘σ = σ̄∘π. It maps G_α isomorphically onto G_{σ̄α}, and σ(e_α) = e_{σ̄α}.

**LIN^op(M).** An instance is a finite set of equations T = T′ between *terms* T = Σ_l n_l σ_l(x_{j_l}) + c. Here n_l ∈ ℕ (binary), c ∈ M (a word in the generators, multiplicities in binary), and each σ_l is an automorphism of M given by the images of the generators. With all σ_l = id this is LIN(M) of CliffordLawForLinearMonoidEquations.

## 1. Theorem 1: finite shadow gives P, with any operators

**Theorem 1.** If M is a finitely generated commutative Clifford monoid (fixed presentation), LIN^op(M) is decidable in polynomial time.

*Proof.* We follow the proof of Theorem 1 of the Clifford law and check that operators cost nothing. Y is finite, because it is generated under join by the images of the generators. Fix presentations G_α ≅ ℤ^{r_α}/K_α and integer matrices for the φ_{α,β}.

*Step 1 (shadow).* Applying π to T gives π(T) = ⋁_{l : n_l ≥ 1} σ̄_l(π(x_{j_l})) ∨ π(c), since n·y = y in a semilattice. σ̄_l is computed from the images of the generators. Introduce auxiliary variables so that every constraint has the form u = σ̄(y), u = u₁ ∨ u₂ or u = a (a constant). Each of these relations on Y is closed under coordinatewise join: σ̄ is a join-automorphism, and the graph of ∨ is ∨-closed. By the semilattice-polymorphism theorem (Jeavons–Cohen–Gyssens; Theorem A of IdempotenceCapsOnlyThroughClosure), arc consistency on the fixed finite domain Y decides the shadow in polynomial time. If the shadow is solvable, it returns the greatest solution α*. If the shadow is unsolvable, so is the instance.

*Step 2 (lift to the greatest pattern).* Let x be any solution. Its pattern π(x) solves the shadow, so π(x) ≤ α*. Put x′_j = x_j + e_{α*_j}. For a term T,

  T(x′) = T(x) + Σ_l n_l σ_l(e_{α*_{j_l}}) = T(x) + e_β,  β = ⋁_{l : n_l ≥ 1} σ̄_l(α*_{j_l}),

because σ_l(e_α) = e_{σ̄_lα}, n·e = e for n ≥ 1, and a sum of idempotents is the idempotent of the join. For an equation T = T′, let γ be the common value of the two shadows at α*. Then T(x′) ∈ G_γ, so T(x′) = T(x′) + e_γ = T(x) + e_γ (as β ≤ γ). Likewise T′(x′) = T′(x) + e_γ. Since T(x) = T′(x), x′ is a solution with pattern exactly α*.

*Step 3 (integer linear algebra).* With the pattern fixed at α*, write x_j as an integer vector ξ_j modulo K_{α*_j}. In G_γ,

  T(x) = Σ_l n_l φ_{σ̄_lα*_{j_l}, γ}(σ_l(x_{j_l})) + (c + e_γ).

σ_l restricts to an isomorphism G_{α*_j} → G_{σ̄_lα*_j}. Its integer matrix is computed from the images under σ_l of the generators g + e_α of G_α (one word per generator, reduced in the fixed presentation), in time polynomial in their bit sizes. So each equation is an integer linear equation in the ξ's and in auxiliary vectors ranging over the relation lattices, and the system is solved in polynomial time (Kannan–Bachem). ∎

Only finiteness of Y was used, never finiteness of the operator group. For example, M = ℤ^r with operators GL_r(ℤ) given as matrices is covered.

## 2. Theorem 2: the first infinite shadow

M_trop = (ℤ ∪ {−∞}, max) with identity −∞ is a semilattice, hence Clifford with trivial groups and Y = M_trop infinite. It is not finitely generated. The translations τ_c(x) = x + c (c ∈ ℤ, τ_c(−∞) = −∞) are automorphisms.

**Theorem 2.** LIN^op(M_trop) with operators the translations is polynomial-time equivalent to MPG.

*Proof.* Since n·x = x, a term is max_j (x_j + a_j) ∨ c with a_j ∈ ℤ ∪ {−∞} (absent terms carry −∞) and c ∈ ℤ ∪ {−∞}. So an instance is a finite system of equations max(Ax, c) = max(Bx, d) over (ℤ ∪ {−∞})^n. An equation is equivalent to the two inequalities max(Ax, c) ≤ max(Bx, d) and max(Bx, d) ≤ max(Ax, c). Conversely, the inequality max(Ax, c) ≤ max(Bx, d) is equivalent to the equation max(Ax, Bx, c, d) = max(Bx, d), which is again of the LIN^op form. So LIN^op(M_trop) is linear-time equivalent to deciding whether an affine tropical polyhedron P = {x : max(Ax, c) ≤ max(Bx, d)} with integer data has a point in (ℤ ∪ {−∞})^n. By Akian–Gaubert–Guterman (arXiv 0912.2462), Corollary 3.10, P has such a point iff it has a point in (ℝ ∪ {−∞})^n. By their Corollary 3.7, emptiness of affine tropical polyhedra and "is a prescribed initial state winning" for mean-payoff games are transformable into each other in linear time. ∎

**Variant (finite unknowns).** Terms with max and translations over ℤ (no −∞), that is the Diophantine problem of (ℤ; max, x ↦ x + c, constants), are also MPG-equivalent. Homogenise each constant with an anchor variable z: max(Ax, c) = max(Bx, d) becomes max(Ax, z + c) = max(Bx, z + d). Finite solutions of homogeneous systems are translation invariant, so we may take z = 0. Finite solvability of homogeneous systems Ax ≤ Bx is MPG-equivalent (Möhring–Skutella–Stork; Dhingra–Gaubert; as recorded in AGG §1.3 and Corollary 3.4).

## 3. Theorem 3: + together with max gives NP-completeness

**Theorem 3.** Let D(ℤ; +, max) be the solvability of finite systems of equations between terms built from variables and integer constants (binary) by + and max. It is NP-complete.

*Proof.* Hardness, from subset sum Σ a_i x_i = b with x_i ∈ {0, 1}: the equations max(x_i, 0) = x_i and max(x_i, 1) = 1 force x_i ∈ {0, 1}. The products a_i x_i are formed by doubling chains y_{i,0} = x_i, y_{i,k+1} = y_{i,k} + y_{i,k}, summed along the binary expansion of a_i. This has polynomial size.

Membership: replace each occurrence max(s, t) by a fresh variable z and guess one of the branches z = s ∧ s = t + w or z = t ∧ t = s + w, with w ≥ 0. The result is an integer linear program of polynomial size, and feasible integer programs have solutions of polynomial bit length (Borosh–Treybig; Papadimitriou). ∎

**Placement in the interface degree law.** The sort is the linear sort ℤ, and the interface map is max. It is not of the form "homomorphism plus a function of a finite quotient": max(x, y) − (any affine map) is not periodic. So Theorem 2 of the interface law (affine ⇒ P) does not apply. Every pp-definable relation is semilinear (max is Presburger-definable). A nonzero biadditive map ℤ × ℤ → ℤ is (u, v) ↦ kuv, whose graph is not semilinear: its restriction to u = v is a parabola. So Theorem 3 of the interface law (degree 2 ⇒ Σ⁰₁) does not apply either. That is consistent, since the problem is decidable. The resulting picture on the common carrier ℤ:

| structure | interface | complexity |
|---|---|---|
| (ℤ; +) | none (linear sort) | P (Kannan–Bachem) |
| (ℤ; max) with constants | semilattice | P (greatest solution / arc consistency on the constants) |
| (ℤ; max, x ↦ x + c) | max with translations, no + of unknowns | MPG-complete (Theorem 2, variant) |
| (ℤ; +, max) | piecewise affine | NP-complete (Theorem 3) |
| (ℤ; +, x²) | polynomial of degree 2 | Σ⁰₁-complete (interface law, Theorem 4) |

So "degree ≤ 1 ⇒ P" is a statement about polynomial interfaces only. For semilinear interfaces three complexity values occur below the decidability wall. The MPG row is not even inside the law's setting, because it has no linear sort.

## 4. Theorem 4: no finitely generated monoid hides MPG

**Theorem 4.** Let M be a finitely generated commutative monoid.
(a) If M is Clifford and MPG ≤_p LIN^op(M) (in particular, if MPG ≤_p LIN(M)), then MPG ∈ P.
(b) If M has a weight-one element and LIN(M) ≤_p MPG, then NP = coNP.
Hence, if M is Clifford or has a weight-one element (every finitely generated cancellative commutative monoid is one or the other: Proposition 5 of the Clifford law), LIN(M) ≡_p MPG implies MPG ∈ P or NP = coNP. If the dichotomy conjecture of the Clifford law holds, this covers every finitely generated commutative monoid.

*Proof.* (a) Theorem 1. (b) LIN(M) is NP-complete (Clifford law, Theorem 2), and MPG ∈ NP ∩ coNP, so NP ⊆ coNP, hence NP = coNP. ∎

So MPG is a test case for the Clifford dichotomy conjecture: a finitely generated commutative monoid M with LIN(M) ≡_p MPG would either solve MPG or refute the conjecture (assuming NP ≠ coNP).

## 5. Theorem 5: the feasible shadow

The max-atom problem: constraints x ≤ max(y, z) + c over ℤ, c ∈ ℤ in binary. Its solution sets are invariant under adding a constant to all coordinates.

**Theorem 5.** The binary-box version (find a solution with l_j ≤ x_j ≤ u_j) reduces to max-atom in polynomial time, so it lies in NP ∩ coNP.

*Proof.* Add a variable z and the atoms x_j ≤ max(z, z) + u_j and z ≤ max(x_j, x_j) − l_j. A solution (x, z) gives the solution x − z·𝟙 of the original instance (translation invariance), and it lies in the box. Conversely, a box solution with z = 0 satisfies the new atoms. ∎

*Consequences for FeasibleShadowOfUndecidabilityThresholds.* For a fixed number n of variables, the solution set of a max-atom instance is cut out by an arrangement of m hyperplanes of the form x_i − x_j = const, with O(m^n) cells. So the downward criterion (its Theorem 6), or its arity law, gives P at fixed n. With n growing, the rank is unbounded. MPG is not NP-hard unless NP = coNP, and by Theorem 5 neither is its box version. So unbounded hidden rank does not force box NP-hardness unless NP = coNP. The package's hidden-rank conjecture ("box hardness on the decidable side requires unbounded hidden rank") runs only in the other direction and is consistent with this. The upward half (compilers from H10) is vacuous here, because the problem is decidable.

## 6. Summary of what each law needs

- Clifford law: a finite semilattice of idempotents. Operators are harmless when the shadow is finite (Theorem 1), and the first infinite shadow carries MPG (Theorem 2).
- Interface degree law: a linear sort and polynomial interfaces. Piecewise-affine interfaces escape it at the complexity level (Theorem 3), just as 2^x (Semenov) escapes it at the decidability level.
- Feasible shadow: bounded rank and polynomially many pieces for the P direction. MPG calibrates the converse (Theorem 5).
