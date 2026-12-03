# Tractable regions of a problem class

**Status:** written proofs, not independently audited. No Lean formalization. The complexity dichotomy used in Section 3 is the theorem of Dyer and Richerby; what is added here is its translation into the coordinates of [Proof.md](Proof.md), and the consequences of that translation. Priority of the translation has not been checked. The homotopy statement in Section 5 is partial and its converse is open.

Notation as in [Proof.md](Proof.md). A class has probes 𝒟, targets 𝒯 and coordinates h(X,A); the problem P_A is the point (h(X,A))_X. The **tractable region** is the set of targets A for which P_A is computable in polynomial time. The question is what this region looks like in the coordinates.

Answer in brief, for relational structures (graphs, constraint languages, non-negative weights): the whole class lies in a convex cone cut out by explicit linear inequalities in the coordinates, one for each doubly marked probe, and the tractable region is exactly the set of points of the class on the face where all these inequalities are equalities. Everything off that face is #P-complete.

## 1. Closure properties that hold in any class

Assume probes have a polynomial size and h(X,A) is a non-negative integer with polynomially many bits.

**Proposition 1.**
1. *Products.* If targets have products with h(X, A × B) = h(X,A) h(X,B), the tractable region is closed under products.
2. *Roots.* If A^k is tractable for some k ≥ 1 then A is tractable. (P_A is the integer k-th root of P_{A^k}.)
3. *Division.* If A × B and B are tractable and P_B has no zeros, then A is tractable.
4. *Sums.* In the setting of Theorem 3 of Proof.md, a sum of connected targets with positive multiplicities is tractable on connected probes if and only if every summand is.
5. *Change of domain.* If L : 𝒟′ → 𝒟 is polynomial-time and h′(X′,RA) = h(LX′,A), then R maps the tractable region of the first class into that of the second. In particular A tractable implies A^W tractable for every fixed probe W.

All five are immediate from multiplicativity, Theorems 3 and 4 of Proof.md, and exact integer arithmetic. Items 1 to 3 say that the tractable region is a multiplicatively closed and root-closed set. They do not say that a product of two hard problems is hard. From the axioms alone that can fail: P_A = 2^f and P_B = 2^{n−f} with f hard have an easy product. Section 4 shows that it does not fail for relational structures.

## 2. The deficiency of a marked probe

Let targets be finite relational structures H (or matrices and tensors with non-negative real weights) and h the number (or weighted sum) of homomorphisms. A **doubly marked probe** is a probe X with two tuples S and T of its vertices. For a ∈ H^S and b ∈ H^T let

  N_X(a,b) = number of homomorphisms X → H that send S to a and T to b.

For non-negative integers i, j, k, l let Γ_{ijkl}(X) be the probe with four node tuples a, c (of the shape of S) and b, d (of the shape of T), together with i copies of X glued between a and b, j copies between c and d, k copies between a and d, and l copies between c and b. If S and T share vertices, the corresponding node vertices are identified. Then

  h(Γ_{ijkl}(X), H) = Σ_{a,b,c,d} N(a,b)^i N(c,d)^j N(a,d)^k N(c,b)^l.

Define the **deficiency**

  D_X(H) = h(Γ_{3211}X, H) − 2 h(Γ_{2122}X, H) + h(Γ_{1033}X, H).

It is a fixed linear form in three coordinates of the problem P_H.

**Theorem 5.** D_X(H) ≥ 0 for every target H and every doubly marked probe X. Equality holds if and only if the matrix N_X is block-rank-one: whenever N(a,b), N(a,d), N(c,b) are nonzero, N(a,b) N(c,d) = N(a,d) N(c,b).

Proof. With x = N(a,b), y = N(c,d), z = N(a,d), w = N(c,b),

  x z w (x y − z w)² = x³y²zw − 2 x²y z²w² + x z³w³.

Summing over a, b, c, d gives D_X(H) = Σ x z w (xy − zw)². Every term is non-negative, and the sum vanishes exactly when xy = zw on every quadruple with xzw ≠ 0. When S and T overlap, the three factors x, z, w being nonzero already forces the identifications made in the gadget, so no violating quadruple is lost.

So every problem of the class satisfies the countable family of linear inequalities D_X ≥ 0. The class sits inside the convex cone they define.

## 3. The tractable region is a face

**Theorem 6.** Let H be a finite relational structure, with non-negative rational weights allowed. Then P_H is computable in polynomial time if and only if D_X(H) = 0 for every doubly marked probe X. Otherwise P_H is #P-complete.

Proof. By Theorem 5 the condition says that N_X is block-rank-one for all X with two marked tuples. The matrices N_X are exactly the matrices M(ū,v̄) = #{w̄ : R(ū,v̄,w̄)} for primitive-positive definable R, so the condition is strong balance in the sense of [Dyer and Richerby](https://arxiv.org/abs/1003.3879), whose theorem is that the counting problem is in FP for strongly balanced languages and #P-complete otherwise. For non-negative weights the corresponding statement is the weighted dichotomy of [Cai, Chen and Lu](https://arxiv.org/abs/1012.5659), whose first condition is the same block-rank-one condition; for weights the remaining conditions of that theorem must be added, so in the weighted case the face is necessary for tractability and the equivalence is stated here only for unweighted structures and for symmetric non-negative matrices ([Bulatov and Grohe](https://doi.org/10.1016/j.tcs.2005.09.011)).

In the language of the opening sentence: the variables that separate two problems of a class are the coordinates h(X,·); the tractable problems are those whose variables satisfy the linear equations

  h(Γ_{3211}X) + h(Γ_{1033}X) = 2 h(Γ_{2122}X)  for all doubly marked X,

and every problem of the class satisfies the same relations with ≥. The boundary between the tiers is therefore not an arbitrary subset of coordinate space. It is where the class meets one face of a cone.

**Example.** For graphs and X a single edge with its endpoints marked, N is the adjacency matrix and D_X(H) = 0 says that each component is complete bipartite or complete with all loops. This one inequality already gives the dichotomy of [Dyer and Greenhill](https://doi.org/10.1002/1098-2418(200010/12)17:3/4%3C260::AID-RSA5%3E3.0.CO;2-W). For the path on four vertices, D counts the configurations a–b, a–d, c–b with c–d missing, and equals 2.

**Remarks.**
- The face is defined by infinitely many equations. Dyer and Richerby show that membership is decidable, so finitely many X suffice for each H, with no uniform bound claimed here.
- The deficiency is a quantitative variable: D_X(H) measures how far the problem is from the face along the probe X. Whether its size has a complexity meaning (for approximation, or for parameterised versions) is not addressed.
- The statement is for the exact observer. Modulo a prime the equations can hold without tractability structure, in line with the remark on modular observers in Proof.md.

## 4. Hardness is prime

**Theorem 7.** Let A and B be relational structures. If N^A_X fails to be block-rank-one and X has a homomorphism to B, then N^{A×B}_X fails to be block-rank-one. Consequently, if A × B is tractable then every probe witnessing the hardness of A has no homomorphism to B, and the same with A and B exchanged. If B has an element on which every relation holds (a fully looped point), then A × B is tractable if and only if both A and B are.

Proof. N^{A×B}_X is the Kronecker product N^A_X ⊗ N^B_X. Choose (β,δ) with N^B(β,δ) ≠ 0 and a violating quadruple a, b, c, d for A. The rows (a,β), (c,β) and columns (b,δ), (d,δ) give the same quadruple scaled by powers of N^B(β,δ), which is still violating. Conversely a Kronecker product of block-rank-one matrices is block-rank-one. A fully looped point receives every probe.

So on relational structures the hard region behaves like a prime ideal for the product, up to the vanishing of coordinates: a product is easy only when the factors are easy or when one factor kills the other's hardness witnesses by having no homomorphisms from them. This is the statement that Section 1 could not give from the axioms.

## 5. Finite homotopy types

Let Y be π-finite. A doubly marked probe is a finite complex X with two subcomplexes S, T. Define Γ_{ijkl}(X) by the same gluing, as a homotopy pushout, and

  N_X(a,b) = homotopy cardinality of the fibre of Map(X,Y) → Map(S,Y) × Map(T,Y) over (a,b).

Since Map(Γ,Y) is the corresponding homotopy fibre product and homotopy cardinality integrates over a base,

  h Map(Γ_{ijkl}X, Y) = ∫ N(a,b)^i N(c,d)^j N(a,d)^k N(c,b)^l,

the integral over (a,b,c,d) ∈ Map(S,Y)² × Map(T,Y)² with respect to homotopy cardinality. The proof of Theorem 5 goes through with the sum replaced by this integral:

**Theorem 8.** D_X(Y) ≥ 0 for every π-finite Y and every doubly marked complex X, with equality if and only if N_X is block-rank-one on π₀Map(S,Y) × π₀Map(T,Y).

**Proposition 2.** Infinite loop targets lie on the face. If Y = Ω^∞E then the restriction map is a map of infinite loop spaces. Its nonempty fibres are all equivalent to the fibre over zero, and the set of components it hits is a subgroup K of [S,Y] × [T,Y]. So N_X is a constant times the indicator of K, and (a,b), (a,d), (c,b) ∈ K gives (c,d) = (c,b) − (a,b) + (a,d) ∈ K.

With one marked point per side the condition is empty for connected Y, so higher-dimensional markings are needed, in agreement with the fact that hardness of homotopy counting appears only at a positive dimension cutoff.

**Open.** In the simply connected range the existing [classification of homotopy lift counting](../LiftingCountingCutoff/LiftingCountingCutoff.lean) is by a fibrewise Mal'cev operation on a truncation of the free loop fibration. The expected statement is that this criterion, the vanishing of all D_X, and tractability coincide. Only the inclusion of infinite loop targets is proved here. For relational structures a Mal'cev operation is necessary and not sufficient for strong balance, so the coincidence is not automatic.

## 6. What is and is not established

- Established (written): Proposition 1; Theorem 5 (the universal inequalities and their equality case); Theorem 7; Theorem 8 and Proposition 2.
- Established given the cited dichotomy: Theorem 6, the tractable region of an unweighted relational class is the face D_X = 0.
- Not established: the face description for homotopy types; a bound on how many probes X are needed for a given target; any complexity meaning of the size of D_X.
- Not new: the dichotomies themselves, and the block-rank-one condition. The new content is that the condition is a family of three-term linear relations among the coordinates of the problem, satisfied as inequalities by every problem of the class, and the primality statement of Section 4.
