# Counting hardness of the q-permanent jets: what is settled and what is not

**Question.** Per_q(X) = Σ_σ q^{inv σ} m_σ, where m_σ = Π_i x_{iσ(i)}. Write t = q + 1 and Per_q = Σ_j T_j t^j. The jets T_0, …, T_{K−1} are integers for an integer matrix, they are computable in n^{O(K)} ([UpperBound.md](UpperBound.md)), and Per_q mod t^K is ⊕W[1]-hard in K ([LowerBound.md](LowerBound.md)). Is the integer-valued problem #W[1]-hard in K?

**Status.** Still **OPEN**. This note proves three structural facts that rule out the obvious routes and locate where a proof has to come from. It also gives a full classification of the four distinguished base points of the q-line. Informal proofs, not refereed.

## Verdicts

| Claim | Verdict |
|---|---|
| Lemma A: if every permutation in the support has ≤ D inversions, perm and Per_q cost poly(n)·D²·(D+1)! | PROVED |
| Jet at q = 0 (Per_q mod q^K) is FPT in K; so is the jet at q = ∞ | PROVED |
| Support-based degree collapse cannot give #W[1]-hardness | PROVED (corollary of Lemma A) |
| Cancellation-based degree collapse | OPEN; the live route |
| Lemma B: averaging jets over simultaneous reorderings into a class function needs n^{Ω(j)} calls | PLAUSIBLE (counting step proved, uniformity step plausible) |
| T_j is an order-pattern pinned-minor functional, and cannot express the positional condition behind Λ^m immanants | PROVED |
| Amplification through q₀ = 2^s − 1 gives #W[1]-hardness | KILLED in its strong form; its weak form gives only 2-adic information |
| #W[1]-hardness of the jets at q = −1 | OPEN |

## 1. Bounded inversions are fixed-parameter tractable

**Lemma A.** Let D ≥ 0. Restricted to permutations with inv σ ≤ D, the sum Σ_σ w(inv σ) m_σ costs O(n·D²·(D+1)!) ring operations, for any weight w, over any commutative ring.

*Proof.*
- Every permutation splits uniquely into irreducible interval blocks: minimal intervals I with σ(I) = I.
- No inversion joins two different blocks.
- Inside an irreducible block of size s the inversion graph is connected. This is the standard fact that a permutation graph is connected iff the permutation is indecomposable. A connected graph on s vertices has at least s − 1 edges, so the block has ≥ s − 1 inversions.
- Hence every block has size ≤ D + 1, and the inversion counts of the blocks add up.
- Dynamic programming over positions: let f(i, d) be the weighted sum over permutations of [1, i] that fix [1, i] setwise, with d inversions. Then f(i, d) = Σ_s Σ_τ f(i − s, d − inv τ)·Π_{r} x_{r, τ(r)}, where τ runs over the indecomposable permutations of the window (i − s, i] with s ≤ D + 1. There are at most s! choices of τ and D + 1 values of d.

Multiplying out the counts gives the bound. ∎

**Corollary 1 (the jet at q = 0).** Per_q mod q^K = Σ_{inv σ < K} q^{inv σ} m_σ is computable in O(n·K²·K!), so it is FPT in K.

The earlier dial survey listed this expansion as n^{O(K)} with hardness open. Lemma A settles it: the defects at q = 0 are local blocks of size ≤ K. That is a pinned defect of bounded arity, so the corrected law predicts FPT, and FPT is what happens.

**Corollary 2 (the jet at q = ∞).** Let W₀ be the column-reversal matrix. Then m_σ(XW₀) = m_{w₀σ}(X) and inv(w₀σ) = C(n,2) − inv σ, so Per_q(XW₀) = q^{C(n,2)}·Per_{1/q}(X). The jet at ∞ in 1/q is the jet at 0 of a column-reversed matrix, and is therefore FPT.

### The four base points of the q-line

| Base point q₀ | Per_{q₀} | Defects of the jet to order K | Complexity in K |
|---|---|---|---|
| 0 | Π x_ii (diagonal) | local blocks of size ≤ K | **FPT**, O(n·K²·K!) (proved) |
| ∞ | anti-diagonal product | the same, after column reversal | **FPT** (proved) |
| −1 | det | inverted pairs, summed over all positions, on top of a determinant | n^{O(K)}; ⊕W[1]-hard (proved); #W[1]: open |
| +1 | perm | — | #P-hard already at K = 1 |

The two FPT points are the two points where the base polynomial is a single monomial. At −1 the jets form an interacting, summed insertion over a determinant, and there the law predicts XP-tightness.

**Corollary 3 (a route closed).** The obvious reduction plan is to build a matrix Y from a hard instance so that Per_q(Y) has low degree in q, and then read the permanent off the first K jets. If the low degree comes from the support, so that every σ with m_σ(Y) ≠ 0 has ≤ D inversions, then by Lemma A the permanent of Y is FPT in D. Such a reduction can never prove hardness.

What Lemma A leaves open is degree collapse by **cancellation**: Σ_{σ : inv σ = d} m_σ(Y) = 0 for every d > K, with the support itself having unbounded inversions. Then perm(Y) = Σ_{j ≤ K} 2^j T_j(Y) exactly. Any #W[1]-hardness proof along these lines has to produce such cancellations.

## 2. Averaging into a class function is too expensive

A natural approach to #W[1]-hardness is to use Curticapean's hardness for immanants (STOC'21, [arXiv:2102.04340](https://arxiv.org/abs/2102.04340)), which concerns class functions of σ. The jets are not class functions, because C(inv σ, j) depends on positions.

Conjugating by a simultaneous row-and-column reordering P_π gives T_j(P_π X P_πᵀ) = Σ_σ sgn σ · C(inv(πσπ^{-1}), j) · m_σ(X). A reduction of this averaging kind takes a signed family α on S_n and needs

G(σ) = Σ_π α_π C(inv(πσπ^{-1}), j)

to be a class function. The reduction has to make one oracle call per π, so it is FPT only if the support of α has size f(j)·poly(n).

**Lemma B.** Such an α needs support n^{Ω(j)}.

*Argument.*
- C(inv σ, j) counts j-sets of inverted pairs. It is a combination of indicator functions of order patterns on at most 2j points.
- For G to be a class function for every j' ≤ j, α must give the same average as the uniform distribution on every function of ≤ r-point order patterns, where r = 4j. **(Plausible.** This is the step that is not fully written out.)
- *Counting step (proved).* Let F_m be the span of functions of ≤ m-point patterns. Its dimension is n^{Ω(m)}. If the support of α were smaller than dim F_{r/2}, some nonzero g ∈ F_{r/2} would vanish on it. Since g² ∈ F_r, we get 0 = Σ_π α_π g(π)² = (Σ α)·E_π[g²] > 0, a contradiction whenever Σ α ≠ 0.

Known k-wise uniform permutation families (Kuperberg–Lovett–Peled, recall) are of this size too. The generic averaging route is therefore XP, not FPT. Lemma B does not exclude reductions that use matrices other than reorderings of X.

## 3. The shape of a single jet

Group the j-sets of inverted pairs by the set R of rows they touch, with |R| ≤ 2j, and by the images ρ = σ|_R. This gives

(−1)^j T_j = Σ_{R, ρ} c(ρ) · Π_{r ∈ R} x_{r, ρ(r)} · ε(R, ρ) · det X[R^c, ρ(R)^c],

where ε is the Laplace sign and c(ρ) counts the j-sets of pairs inside R that are inverted under ρ and cover R.

A pair (r, r′) is inverted iff (r < r′) differs from (ρ(r) < ρ(r′)). So c(ρ) depends only on the **pattern** of ρ, the standardised permutation of |R| points. It never compares a row index with a column value.

**Consequence (proved).** The Λ^m immanants Σ_{|S| = m} perm(X_S)·det(X_{S^c}) need the positional condition ρ(R) = R. No combination of jets with pattern-only coefficients can express that condition directly. So the easiest #W[1]-hard immanant family cannot be reached by grouping jet terms.

## 4. Routes still open

**R1. Curticapean–Xia apex reduction in the (q+1)-adic ring.** Curticapean and Xia (FOCS'15, [arXiv:1511.02321](https://arxiv.org/abs/1511.02321)) prove #W[1]-hardness of counting perfect matchings in k-apex graphs. Their parity result is what gave the ⊕W[1]-hardness. To lift the counting result we need the following:
- a matrix for the planar part on which Per_q is "inversion-rigid", meaning that Per_q equals a fixed power of q times a determinant-like quantity, so the planar part contributes nothing to the jets past order 0;
- apex rows that contribute only O(k) inversions beyond a one-body charge.

**A tool.** For an involution σ_M given by a matching M of arcs, inv(σ_M) = Σ_arcs (2·len − 1) − 2·cr(M), where cr is the number of crossing pairs. On non-crossing matchings the inversion count is therefore the one-body charge Σ (2·len − 1). Summed one-body charges are in P (the hardness-cancellation result in [README.md](README.md) §3). Crossings cost exactly 2 each. Planar non-crossing structure is the natural candidate for the rigid part, but general permutations are not involutions, and longer cycles break the formula.

**R2. Amplification through q₀ = 2^s − 1.** If perm(Y) = Per_{q₀}(Y′) for a polynomial-size Y′, the K jets of Y′ give perm(Y) mod 2^{sK}.
- *Strong form, KILLED.* Taking s above the bit length of perm(Y) would compute the permanent exactly from O(1) jets in polynomial time. Already at K = 1 it would give perm(Y) ≡ det(Y′) mod 2^s.
- *Weak form.* It only trades k for k/s inside the 2-adic class. It produces ⊕-type information, never integer counts.

**R3. Cancellation (Corollary 3).** Build gadgets in which inversion-level sums vanish above degree K. This is R1 in its general form. It is the only kind of degree collapse that Lemma A leaves open.

## What a proof needs

Any #W[1]-hardness proof for the integer jets at q = −1 must avoid four things:
- bounded-inversion supports (Lemma A);
- reorder-averaging (Lemma B);
- pattern-only groupings of jet terms (§3);
- purely 2-adic amplification (R2).

It must use permutations with unboundedly many inversions whose high-inversion contributions cancel.

If it succeeds, the q-line becomes the first dial on which both the counting and the parity versions are XP-tight, with FPT exactly at the two monomial points 0 and ∞.
