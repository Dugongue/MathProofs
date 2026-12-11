# Proofs

Notation as in the README. A pp-formula is ∃ followed by a conjunction of atomic formulas. A pp-interpretation with parameters of (ℤ; +, ×) consists of a pp-definable set D, a pp-definable equivalence E on D with D/E ≅ ℤ, and pp-definable preimages of the graphs {(a, b, a + b)} and {(a, b, ab)}. Once such an interpretation exists, every Diophantine equation over ℤ translates computably into a pp-sentence. By DPRM the pp-theory is then Σ⁰₁-hard. It is also Σ⁰₁, because the interface is computable. Programmability follows by translating a fixed universal Diophantine equation.

## 0. Smith frame

By Smith normal form there are bases e_1, …, e_m of X and f_1, …, f_n of Y with

B(e_i, f_j) = d_i δ_ij,  d_1 | d_2 | ⋯ | d_r,  d_i ≠ 0 for i ≤ r,  d_i = 0 for i > r.

When X = Y is one sort, these are two bases of the same group. An element used in the first argument is read in e-coordinates, and one used in the second argument is read in f-coordinates. No element below is used in both arguments, so nothing changes. Write x = Σ x_i e_i and y = Σ y_j f_j. Then B(x, y) = Σ_{i ≤ r} d_i x_i y_i.

**Probes.** With the parameters e_i and f_j, the atomic formula R_{d_i a}(x, f_i) says x_i = a (for i ≤ r), and R_{d_i a}(e_i, y) says y_i = a. More generally, R_c(x, Σ_j λ_j f_j) says Σ_j d_j λ_j x_j = c. Choosing λ_j = α_j L / d_j with L = d_r gives L Σ α_j x_j = c. So **every integer linear equation among the coordinates x_1, …, x_r of a single vector is pp**, and likewise for Y.

## 1. Theorem 1 (r ≥ 3)

Put D = d_3 and c_i = D / d_i ∈ ℤ for i = 1, 2, 3. These are integers because d_1 | d_2 | d_3, and c_3 = 1. Every X-vector below also satisfies x_i = 0 for 4 ≤ i ≤ r, imposed by probes. So B(x, y) = d_1x_1y_1 + d_2x_2y_2 + d_3x_3y_3 for all vectors used. Coordinates beyond r are free and play no role.

A vector *type* fixes some coordinates to constants and leaves the others variable. Each type is a pp-definable set, cut out by probes. The types used are as follows. We write X[p, q, s] for the X-vectors with coordinates (x_1, x_2, x_3) = (p, q, s); a letter means a variable and a number a constant.

| name | type | value |
|---|---|---|
| Ξ (carrier) | X[a, 0, 1] | a |
| Η | Y[c_1, 0, t] | t |
| Η₂ | Y[0, c_2, t] | t |
| Z (swap) | X[z, z, 1], with z_1 = z_2 imposed by the probe R_0(·, c_1f_1 − c_2f_2) | z |
| M (bridge) | X[c_1, q, 1] | q |
| Y₁₃ | Y[s, 0, 1] | s |
| Y₁₂ | Y[s, c_2, 0] | s |
| K | X[c_1, q, q], with x_2 = x_3 imposed by the probe R_0(·, c_2f_2 − f_3) | q |
| X₂₃ | X[0, q, 1] | q |
| X₁₂ | X[c_1, q, 0] | q |

**Coupling table.** Direct computation gives, with D = d_3 throughout:

- B(Ξ_a, Η_t) = D(a + t);
- B(Z_z, Η_t) = D(z + t) and B(Z_z, Η₂_t) = D(z + t);
- B(M_q, Η₂_t) = D(q + t) and B(M_q, Y₁₂_s) = D(s + q);
- B(K_q, Y₁₂_s) = D(s + q) and B(K_q, Y₁₃_s) = D(s + q);
- B(X₂₃_q, Η₂_t) = D(q + t);
- B(X₁₂_q, Y₁₂_s) = D(s + q).

For example, B(K_q, Y₁₃_s) = d_1c_1s + d_2q·0 + d_3q·1 = D(s + q), and B(M_q, Y₁₂_s) = d_1c_1s + d_2qc_2 + d_3·1·0 = D(s + q). In each case R_0 forces the two values to be negatives of each other, and every pair of values occurs.

**Linking lemma.** For any two of the types in the table, the relation "value of the first = ± value of the second" is pp. The sign is + when both types are X-types or both are Y-types, and − otherwise. *Proof.* The coupling graph has the following edges: Ξ–Η, Η–Z, Z–Η₂, Η₂–M, Η₂–X₂₃, M–Y₁₂, Y₁₂–K, Y₁₂–X₁₂, K–Y₁₃. This graph is connected, and it is bipartite, with X-types on one side and Y-types on the other. Along an edge, R_0 says "value₁ = −value₂". Every intermediate vector is existentially quantified. ∎

Negation on carriers is pp. Once addition is pp (below), a′ = −a is the formula Add(a, a′, 0), where 0 is the carrier X[0, 0, 1], a parameter. So signs never matter.

**Domain and equality.** Take D_int = Ξ, with value a. Let E(x, x′) := ∃y ∈ Η (R_0(x, y) ∧ R_0(x′, y)). Then E holds iff the two values are equal, so Ξ/E ≅ ℤ.

**Addition.** Let U = X[u_1, u_2, 1] and W = Y[c_1, c_2, w]. Then B(U, W) = D(u_1 + u_2 + w). Next, B(U, Η_t) = D(u_1 + t) and B(U, Η₂_t) = D(u_2 + t), so u_1 and u_2 are linked to carriers. Also B(Ξ_a, W) = D(a + w). So the formula

∃U ∃W ∃(links) [ u_1 ≡ a ∧ u_2 ≡ a′ ∧ R_0(U, W) ∧ R_0(Ξ_{a″}, W) ]

says a″ = −w = a + a′. It is pp.

**Multiplication.** Let P = X[c_1, 0, a] and Q = Y[g, c_2, b]. Then B(P, Q) = d_1c_1g + 0 + d_3ab = D(g + ab). The factor a is linked through Y₁₃: B(P, Y₁₃_s) = D(s + a). The factor b is linked through X₂₃: B(X₂₃_q, Q) = D(q + b). The read-out g is linked through X₁₂: B(X₁₂_q, Q) = D(g + q). By the linking lemma, the carrier linked to P has value a. The carrier linked to Q through X₂₃ has value −b, and a negation turns it into b. The carrier linked to Q through X₁₂ has value −g. So R_0(P, Q), together with these links, gives a pp-definition of {(a, b, a″) : ab = a″}, with a″ the carrier of −g.

This completes the pp-interpretation of (ℤ; +, ×). ∎

**Remark.** The constants c_i = d_3/d_i make every coupling a multiple of the single integer D. That is why non-unimodular forms behave exactly like unimodular ones. Here the Smith divisibility chain is essential.

## 2. Theorem 2 (r = 2, an input addition)

Assume X carries its addition; the case of Y is symmetric. Put D = d_2 and c_1 = d_2/d_1. The radical Rad = {x : B(x, f_1) = 0 ∧ B(x, f_2) = 0} is a pp-definable subgroup, so X̄ = X/Rad is pp-interpretable with its addition. Let L_1 = {x̄ : x_2 = 0} and L_2 = {x̄ : x_1 = 0}. Both are pp-definable subgroups and both are ≅ ℤ.

For a ∈ ℤ, z ∈ ℤ and p ∈ ℤ consider

∃y [ y_2 = 1 ∧ R_0(c_1a e_1 + p e_2, y) ∧ R_0(c_1e_1 + z e_2, y) ].

The vectors are formed with the addition of X: c_1a e_1 = u ∈ c_1L_1, and z e_2, p e_2 ∈ L_2. The second conjunct says d_1c_1a y_1 + D p = D(a y_1 + p) = 0. The third says D(y_1 + z) = 0. Together they say p = az. So the graph of

f : c_1L_1 × L_2 → L_2,  (c_1a e_1, z e_2) ↦ az e_2

is pp. Here c_1L_1 is pp-definable as the set of c_1-fold sums. The map f is biadditive with values of infinite order, so (c_1L_1, L_2, L_2; +, +, +, f) is a full integral gate. Moreover, a ↦ f(c_1a e_1, e_2) = a e_2 is a pp-definable isomorphism c_1L_1 → L_2. Transporting f along it makes (L_2; +, ×) a pp-interpreted copy of the ring ℤ. ∎

*Example (the symplectic plane).* Take B = det on ℤ² as one sort with its addition. The relation says that x is parallel to (1, z) and has first coordinate a, so x = (a, az). Parallelism plus coordinates is multiplication.

## 3. Theorem 3 (r = 1)

Here B(x, y) = d λ(x) μ(y) for primitive linear forms λ, μ and an integer d ≠ 0. For c ≠ 0,

R_c(x, y) ⇔ ⋁_{(k, l) : dkl = c} (λ(x) = k ∧ μ(y) = l),

which is a finite disjunction. Also R_0(x, y) ⇔ λ(x) = 0 ∨ μ(y) = 0. Take a pp-sentence with parameters. Replace every atom R_c by its disjunction, and write the addition atoms in coordinates. Distributing gives a finite disjunction of finite systems of linear equations over ℤ, in the coordinates of the unknowns. Each system is decided by Smith normal form, and the expansion is computable. Definable sets are projections of finite unions of solution sets of linear systems over ℤ. Each solution set is a coset of a subgroup, and so is each projection, so every definable set is a finite union of cosets. A full gate would make the theory undecidable (FullGateLaw Theorem U), so there is none. ∎

## 4. The corollary table

- r ≥ 3: Theorem 1, for every α.
- r = 2, α = 1: Theorem 2.
- r = 1: Theorem 3.
- r = 2, α = 0: decidable by RankLawForIntegralBilinearForms Theorem 1.1, for cross systems without constant vectors. Then there is no gate (Theorem U), and the problem is not programmable without parameters.

Equivalence "universal ⇔ ring ⇔ gate ⇔ r + α ≥ 3": the ring gives a gate, and a gate gives universality (Theorem U/P). On the complementary cells the theory is decidable, so none of the three holds.

## 5. Corollaries 4–6

*Corollary 4.* H₂(M)/torsion with the intersection form Q is a one-sort form interface. Allowing linear relations among unknown classes means α = 1, and rank Q = b₂(M). Apply Theorems 2 and 3. For a surface, H¹(Σ_g) with the cup-product pairing into H²(Σ_g) ≅ ℤ is an alternating form of rank 2g. Universality needs 2g + 1 ≥ 3 with relations, and 2g ≥ 3 without them. Néron–Severi lattices are covered in the same way.

*Corollary 5.* In the proofs of Theorems 1 and 2 the output sort never appears.

*Corollary 6.* On the universal cells the pp-theory reduces to H10(ℤ), because the interface is a computable Diophantine structure. It also receives H10(ℤ) by Theorems 1 and 2. On the other cells it is decidable.

## 6. Vector-valued maps: line-slice criterion

Let B : ℤ^m × ℤ^n → ℤ^p. Suppose there are pp-definable subgroups X′ ≤ X and Y′ ≤ Y and a primitive vector ℓ ∈ ℤ^p such that B(X′, Y′) ⊆ ℤℓ. Then B|_{X′×Y′} = β ℓ for an integral form β, and R_{kℓ} restricted to X′ × Y′ is the one-term relation β = k. Probes for β are available if the probe vectors can be taken in X′ and Y′. Hence: *if β has rank ≥ 3, or rank ≥ 2 and X′ or Y′ carries its addition, the interface pp-interprets the ring ℤ.*

The decoupled map (x₁y₁, x₂y₂) has only rank-one line slices. It is decidable, by the argument of Theorem 3 applied coordinatewise. **Decidable side for monomial-type maps.** Suppose that, in some basis ℓ_1, …, ℓ_p of ℤ^p, every coordinate form B_k of B has rank ≤ 1. Then R_c is the conjunction ⋀_k (B_k(x, y) = c_k), and each conjunct is the finite disjunction of Theorem 3. So the interface is decidable with any additions. Example: (x₁y₁, x₂y₂, x₁y₂) is decidable. A change of basis in the output is allowed because c ranges over all of ℤ^p.

**More decidable examples.** The same disjunction argument covers more maps.
- B = (x₁y₁ + x₂y₂, x₁y₂). If c₂ ≠ 0, then (x₁, y₂) ranges over the finitely many divisor pairs of c₂, and the first coordinate becomes linear in (y₁, x₂). If c₂ = 0, then x₁ = 0 or y₂ = 0, and each branch is a rank-one equation.
- The Gaussian product B(x, y) = x·ȳ in ℤ[i] ≅ ℤ². It has rank 1 over ℤ[i], so a nonzero value has finitely many factorisations.

**Open part of Conjecture G for vector-valued maps.** With both additions, is every B either (a) ring-interpreting through a line slice of rank ≥ 2, or (b) a finite disjunction, for each fixed value c, of rank-≤1 and linear pieces? (b) is decidable. A map satisfying neither would be the first candidate counterexample to Conjecture G.
