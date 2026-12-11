# Isomorphism of table-given structures: proofs

Written proof, not independently audited.

## 1. Nonassociative rings and algebras (Theorem B1)

**Setting.** R is a finite commutative ring with 1. An R-algebra is a finite R-module A with an R-bilinear product A × A → A; no associativity or identity is assumed. Isomorphisms are R-linear bijections preserving the product. Rings with biadditive products are the case R = Z/m, where m is the exponent of (A,+); then Z-linearity is just additivity. Input: the tables of R, of (A,+), of the action R × A → A and of the product.

**Black boxes used.**
- ZWZ Theorem 4.2. For finite R-modules U, V, W, U′, V′, W′ given by tables, and R-bilinear maps b : U × V → W and b′, the coset Isot(b, b′) = {(α, β, γ) R-linear bijections with γ(b(u,v)) = b′(αu, βv)} is computable in time M^{O(1)}·poly(input), with M = |R|³|U||V||W|. It is output as one isotopism and generators of the autotopism group, as permutations of the M-element triangular ring S_b (ZWZ Lemma 4.1).
- ZWZ Lemma 2.6. Point constraints can be imposed on such a coset in polynomial time.

ZWZ Theorem 4.2 rests on QZ Theorem 9.1 through ZWZ Theorem 3.2. We rechecked ZWZ Lemma 3.1 (unitriangular recovery: commutator (0,0,ab′−a′b), centre, the centralisers of the two marks, C = A = B) and Lemma 4.1 (corners e_iS_be_j fixed by the idempotent marks, R-linearity from the scalar marks). Both are correct as written.

**Construction.** Let R̃ = R[t]/(t²), with reduction R̃ → R, a ↦ ā (t ↦ 0). Let A be an R-algebra; it is an R̃-module through the reduction. Put Ã = R̃ ⊕ A with

  (a, x)(b, y) = (ab, ā·y + b̄·x + xy).

**Lemma 1.1.** Ã is a unital R̃-algebra with identity 1 = (1, 0), and its product is R̃-bilinear. With τ = (t, 0):
- J := {z ∈ Ã : τz = zτ = 0} = tR̃ ⊕ A, and I := R̃τ = tR̃ ⊕ 0;
- J/I ≅ A as R-algebras, via (ta, x) ↦ x.

*Proof.*
- **Identity and bilinearity.** Direct: (1,0)(b,y) = (b, y) = (b,y)(1,0). Bilinearity holds because a ↦ ā is a ring map and the product on A is R-bilinear.
- **J and I.** τ(b,y) = (tb, t̄y) = (tb, 0), which vanishes iff b ∈ tR̃. The same holds on the right, so J = tR̃ ⊕ A. Also I = R̃τ = tR̃ ⊕ 0.
- **Product on J.** (ta, x)(tb, y) = (t²ab, 0 + 0 + xy) = (0, xy), because the reduction of ta is 0.
- **Action on J.** t acts on J as 0, so R̃ acts on J/I through R. Hence J/I ≅ A. ∎

**Lemma 1.2.** Let μ, μ′ be the multiplications of Ã, Ã′, viewed as R̃-bilinear maps Ã × Ã → Ã. If (α, β, γ) ∈ Isot(μ, μ′) satisfies α(1) = 1′ and β(1) = 1′, then α = β = γ =: g, and g is a unital R̃-algebra isomorphism Ã → Ã′. Conversely, every unital isomorphism g gives the isotopism (g, g, g) with these marks.

*Proof.*
- Put v = 1: γ(u) = γ(u·1) = α(u)·β(1) = α(u)·1′ = α(u).
- Put u = 1: γ(v) = α(1)·β(v) = β(v).
- So α = β = γ = g, and g(uv) = g(u)g(v). The converse is clear. ∎

**Lemma 1.3.** Every unital R̃-algebra isomorphism g : Ã → Ã′ satisfies g(τ) = τ′, g(J) = J′ and g(I) = I′. So it induces an R-algebra isomorphism ḡ : A → A′. The map Iso(Ã, Ã′) → Iso(A, A′), g ↦ ḡ, is surjective and compatible with composition.

*Proof.*
- g(τ) = g(t·1) = t·g(1) = τ′.
- J and I are defined from τ by the ring operations, so g maps them to J′ and I′.
- Surjectivity: if φ : A → A′ is an R-algebra isomorphism, then id_{R̃} ⊕ φ is a unital R̃-algebra isomorphism, because the product formula only uses the reductions ā and b̄, which id preserves. It induces φ. ∎

**Theorem B1.** Given R and two R-algebras A, A′ by tables, the coset Iso(A, A′) (one isomorphism and generators of Aut(A), or ∅) is computable in time poly(|R|, |A|), modulo QZ Theorem 9.1.

*Proof.*
1. Reject if |A| ≠ |A′|.
2. Build Ã, Ã′ and the tables of μ, μ′ over R̃. Here |R̃| = |R|² and |Ã| = |R|²|A|, so M = |R̃|³|Ã|³ = |R|¹²|A|³.
3. Compute Isot(μ, μ′) by ZWZ Theorem 4.2.
4. Impose the two marks α(1) = 1′ and β(1) = 1′ by ZWZ Lemma 2.6. These are point marks on the elements of the U- and V-corners of S_μ.
5. By Lemma 1.2, the result is the coset Iso(Ã, Ã′), as triples (g, g, g).
6. Restrict the representative and the generators to J and pass to J/I ≅ A, as in Lemma 1.1.
7. By Lemma 1.3 the images form the coset Iso(A, A′). The images of generators of Aut(Ã) generate Aut(A), because the restriction homomorphism is onto.

Every step is polynomial in M and the input. ∎

**Remarks.**
- For rings with identity one could skip the R̃ trick (mark 1 directly). For algebras without identity the plain unitalisation R ⊕ A loses A: it can have several complementary ideals. The square-zero parameter t is what makes A recoverable. This is the same idea as ZWZ's truncated Dorroh extension (Cor 3.3), but over R[t]/(t²) and for an arbitrary bilinear product.
- For F_p-algebras (R = F_p) the bound p^{O(n)} also follows from QZ Theorem 8.1 with Γ the diagonal copy of GL_n(F_p) acting on V* ⊗ V* ⊗ V.

## 2. GI-complete table classes (B2)

Membership in GI: every finite structure with finitely many operation tables is encoded as a coloured graph, by the standard encoding (Miller 1978; Köbler–Schöning–Torán). For hardness, let X = (V, E) be a graph with n vertices.

**(a) Commutative 3-nilpotent semigroups.** Let S_X = V ⊔ E ⊔ {0}, with u·v = v·u = e_{uv} if uv ∈ E, and every other product 0.
- Associativity: every product lies in E ∪ {0}, and E ∪ {0} multiplies everything to 0, so all triple products are 0.
- Recovering the graph: S_X² = E′ ∪ {0}, where E′ ⊆ E is the set of edges (each edge is a product of its ends, and u·u = 0). So S_X ∖ S_X² = V.
- An isomorphism maps V to V and preserves "uv ≠ 0", that is, adjacency. Conversely, a graph isomorphism induces one.
- Order n + |E| + 1.

**(b) Monoids.** Adjoin an identity to S_X. The identity is unique, so monoid isomorphisms are exactly semigroup isomorphisms of S_X.

**(c) Semilattices.** Let L_X = {0} ⊔ V ⊔ E, ordered by 0 < v < e for every edge e containing v. This is a meet-semilattice:
- v ∧ v′ = 0 for v ≠ v′;
- e ∧ e′ = the common vertex if there is one, else 0. It is well defined because two distinct edges share at most one vertex;
- v ∧ e = v if v ∈ e, else 0.

Semilattice isomorphisms are the order isomorphisms. These preserve height: V is the set of atoms and E the set of height-2 elements, with each edge above exactly its two endpoints. So they are exactly the graph isomorphisms. Commutative idempotent semigroups are the same structures, written multiplicatively.

**(d) Lattices.** Adjoin a top element 1. Joins: v ∨ v′ = e_{vv′} if the vertices are adjacent, else 1; every other join of incomparable elements is 1. Lattice isomorphisms are order isomorphisms of L_X ∪ {1}, so the same argument applies.

**(e) Magmas** contain semigroups.

Modulo QZ, groups and rings are in P. So each of these classes is in P iff GI ∈ P.

## 3. Quasigroups and loops (B3)

**Lemma 3.1.** Let n = 2m. There are at least 2^{m²} distinct quasigroup structures on a fixed n-element set, and at least 2^{(m−1)²} loop structures with a fixed identity.

*Proof.*
- Take any group H of order m, for example Z/m, and the Cayley table of Z/2 × H. For h, h′ ∈ H, the 2 × 2 block with rows (0,h), (1,h) and columns (0,h′), (1,h′) has entries (0,hh′), (1,hh′) in row (0,h) and (1,hh′), (0,hh′) in row (1,h). It is an intercalate.
- These m² blocks partition the table. Switching a block (exchanging its two symbols) keeps every row and column of the block containing the same two symbols, and changes nothing outside it. So any subset of blocks can be switched, giving 2^{m²} distinct Latin squares on the same row, column and symbol sets, that is, 2^{m²} quasigroups.
- For loops with identity (0, e), switch only blocks with h ≠ e and h′ ≠ e. These leave the identity row and column untouched. ∎

So the number t of isomorphism types of quasigroups (or loops) of order n satisfies log t ≥ n²/4 − log n! ≥ n²/4 − n log n (respectively (n/2 − 1)² − n log n).

**Theorem B3.** Every isomorphism-reflecting map from quasigroups (or loops) of order n to groups of order ≤ N has log N ≥ (n²/2 − 2n log n)^{1/3} − 1 for solvable targets. The same holds for arbitrary targets with the constants of Pyber's theorem.

*Proof.* This is IsomorphismReflectingMapsToCayleyGroups Theorem 3.1. Its proof is pure counting: the t images are pairwise non-isomorphic groups of order ≤ N, and there are at most 2^{L³/2 + L² + L} solvable ones (its Lemma 1.1, rechecked; L = log N). ∎

**With point marks.** If the targets are groups with s ordered point marks, the number of targets is at most 2^{L³/2 + L² + L}·N^s. For N = poly(n) this is below 2^{n²/4 − n log n} unless s = Ω(n²/log n). So kernel maps with o(n²/log n) marks are excluded, while many-mark maps are not excluded by counting.

## 4. Counting threshold (B4)

A polynomial-size kernel reduction to GpI-Table with s point marks injects the t(N) isomorphism types into at most 2^{O(L³)}·N^s targets, where L = O(log N). Hence log t(N) = O(log³ N + s log N), which is O(log³ N) when s = O(log² N).

Upper counts for the classes that meet the threshold:
- Groups: Lemma 1.1 of the companion package for solvable groups, and Pyber for all groups.
- Associative and nonassociative rings of order N: the additive group is determined up to isomorphism by at most log N invariants, so there are at most N choices. It has a generating set of d ≤ log N elements. A biadditive product is determined by the d² products of generators, so there are at most N^{d²} = 2^{log³ N} products. In total 2^{O(log³ N)}.

Lower counts for the classes that violate it:
- Quasigroups and loops: §3.
- Graphs: 2^{n²/2}/n!.
- Semigroups: the semigroups S_X of §2(a) for graphs X on k vertices have order ≤ k² and at least 2^{k²/2}/k! types.
- Steiner triple systems: their count, (n/e²)^{n²/6} up to lower-order terms, is classical (Wilson; not re-opened). It exceeds the threshold. ∎
