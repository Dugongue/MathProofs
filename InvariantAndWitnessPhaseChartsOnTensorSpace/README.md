# Phase charts on tensor space: invariant problems factor through the quotient, witness problems break on the escape locus

Status: Informal, for review.

## Summary

Suppose a family of problems is indexed by a tensor, and a group acts on the tensors without changing the problem. It is tempting to say that the phases (the regions where the problem is easy, hard, or undecidable) are then orbit strata of tensor space, cut out by invariants. On that picture complexity is monotone under restriction and degeneration, and a phase fails to be closed exactly where rank and border rank differ. We test this and find that it splits into two different theorems for two different kinds of family. Neither kind matches the original picture.

**Invariant (contraction) families.** Holant problems and tensor-network evaluations are examples. Every answer is a polynomial invariant of the reduction-compatible group G, which for Holant is the orthogonal group O_q(ℂ). The whole chart is then the pull-back of a chart on the GIT quotient V//G (Theorem 1). Every non-closed orbit has exactly the answers of the closed orbit in its closure. The vanishing phase of Holant is the Hilbert–Mumford nullcone, for asymmetric signatures and every domain size (Corollary 1.2). Rank, border rank and the asymptotic spectrum are GL-invariants, and they are not order parameters: a single GL₂-orbit contains a polynomial-time signature and a #P-hard one. So both "monotone under restriction" and "monotone under degeneration" fail, and the rank/border-rank gap plays no role (Proposition 1.4). For #CSP and graph homomorphism the reduction-compatible group is just S_q, so the orbit-strata clause has no geometric content there (Proposition 1.5).

**Witness families.** Examples are rank at most r over a field K, solvability of bilinear systems, and membership in an image. The phase is an image μ(X(K)). We define the **escape locus** Esc(μ): the points that are limits of images of witnesses going to infinity. Exact and approximate (border) witnessing coincide off Esc(μ), and both are decidable over number fields there. The K̄-phase fails to be closed only inside Esc(μ) (Theorem 2). So the correct form of "non-closedness ⇔ rank/border-rank gap" is "non-closedness and undecidability ⊆ escape locus". For tensor rank the escape locus contains σ_{r−1}, the complex gap, and every point with infinitely many decompositions.

**The route, used as a method.** Feed the domain-change encoding of D. Ganz (Hexagon 2612.03193, "four entries per slice") a coefficient-carrying pin gate. This puts Hilbert's tenth problem over ℚ onto a **single affine line** T_c = T₀ + c·E in one fixed tensor space. T₀ has 0/1 entries and E is one matrix unit. The rational rank is r or r+1 according as c ∈ 𝒦, for a fixed Σ⁰₁-complete set 𝒦. The rank is r over ℝ, every ℚ_p, every ℤ_p, the adèles, ℚ(√2) and ℚ((ε)), and the border rank is r over every field (Theorem 3). So the Hasse defect of rank is exactly 0 or 1 on an undecidable set, and one unbounded entry is the least possible. The route provably cannot decide fixed-format border rank over ℚ: every domain-change tensor lies in the escape locus and has border rank r over every field (Theorem 3.4). On the line, every invariant definable over ℂ or ℝ, and asymptotic rank, sees only finite or cofinite sets of c (Theorem 4). The chart on the line is pure arithmetic of ℚ.

## Results

| # | Statement | Status |
|---|---|---|
| 1 | **Quotient factorisation.** For a contraction family with reductive symmetry group G, all answers depend only on π(F) ∈ V//G. Phases are π-saturated. A phase is closed (constructible) iff its image in V//G is | PROVED |
| 1.2 | **Vanishing = nullcone.** A Holant signature set over domain [q] is vanishing iff it lies in the O_q(ℂ)-nullcone. For q = 2: iff every signature, written in the isotropic basis u = (1, i), v = (1, −i), is supported only on positions with more u's than v's, or (for all signatures at once) only on positions with more v's than u's. Asymmetric signatures included | PROVED. The symmetric Boolean case is Cai–Guo–Williams, Thm 26 |
| 1.3 | **Weight-zero reduction (q = 2).** If every signature of F is supported on positions with #u ≥ #v, then Holant_Ω(F) = Holant_Ω(F₀) for every grid Ω, where F₀ is the weight-zero part | PROVED (elementary) |
| 1.4 | **GL-orbits are not phases.** Sym(u⊗u⊗v) (vanishing, so polynomial time) and Exact-One [0,1,0,0] (#P-hard on 3-regular graphs) lie in one GL₂-orbit. =₃ (polynomial time) degenerates to Exact-One. Complexity is monotone under neither restriction nor degeneration, and no GL-invariant (rank, border rank, any asymptotic spectral point, any quantum functional) is an order parameter for Holant | PROVED, using Cai–Guo–Williams Thm 64 for the #P-hardness |
| 1.5 | The matrices preserving all equality functions =_k on domain [q] are exactly the permutation matrices. So the orbit clause is geometrically empty for #CSP and graph homomorphism | PROVED |
| 2 | **Escape localisation.** For a morphism μ: X → 𝔸^N over a number field and Y = closure of μ(X): off Esc(μ), μ is proper with finite fibres, exact witnessing equals ε-adic approximate witnessing, both are decidable, and the image is closed | PROVED |
| 2.3 | For rank: Esc_r ⊇ σ_{r−1} ∪ (σ_r ∖ {complex rank ≤ r}) ∪ {points with infinitely many length-r decompositions}. In every fixed format, "R_K ≤ r" and "B_K ≤ r" over a number field K are decidable off Esc_r(K) | PROVED |
| 2.4 | **No escape, no undecidability.** Any computable reduction from an undecidable set into a fixed-format witness family over a number field must send infinitely many instances into the escape locus | PROVED |
| 3 | **One-entry line.** There are a fixed format, an integer r, a 0/1 tensor T₀ and a matrix unit E with: R_ℚ(T₀ + cE) = r if c ∈ 𝒦 and r+1 if not (c ∈ ℕ, 𝒦 Σ⁰₁-complete); rank r over ℝ, ℚ_p, ℤ_p, 𝔸_ℚ, ℚ(√2), ℚ((ε)); border rank r over every field. Integral version unconditional | PROVED modulo Ganz's encoding theorem (2612.03193, Thm "four entries per slice" and the polynomial-retraction theorem), Bhargava–Burungale (ℤ Diophantine in ℚ) and two lemmas of an earlier repository note (cited below) |
| 3.2 | The Hasse defect of rational rank is exactly 1 on the complement of 𝒦 and 0 on 𝒦, on a straight line in a fixed format | PROVED (as 3) |
| 3.3 | One unbounded entry is optimal: a fixed-format family with entries in a finite set is finite | PROVED |
| 3.4 | **Route obstruction.** Every domain-change tensor lies in Esc_r and has border rank r over every field. Any proof that fixed-format border rank over ℚ is undecidable must use points of Esc_r with an algebraic border gap B_ℚ > r ≥ geometric border rank | PROVED modulo Ganz |
| 4 | **Invisibility on the line.** For every invariant φ whose sublevel sets are Zariski closed, constructible, or definable over ℝ, each set {c : φ(T_c) ≤ v} is finite, cofinite or a fixed finite union of intervals, hence decidable and ≠ 𝒦. This covers complex rank, complex border rank, real rank and real border rank, and asymptotic rank | PROVED; for asymptotic rank modulo Christandl–Hoeberechts–Nieuwboer–Vrana–Zuiddam (2411.15789) |
| 5 | Verdict on the thesis "phases are orbit strata; non-closed phases ⇔ rank/border-rank gap" | Split into two true theorems (1 and 2). The original clauses are false or vacuous as stated: see §5 |

---

## Conventions

- Tensors live in V = K^{n₁}⊗K^{n₂}⊗K^{n₃}.
- R_K is rank over K. Ĉ ⊂ V is the affine cone of rank-≤1 tensors and σ_r is the closure of Ĉ+⋯+Ĉ (r summands), the r-th secant variety (affine cone).
- Border rank over a field K is the algebraic one: B_K(T) ≤ r iff Σ_{j≤r} a_j⊗b_j⊗c_j = ε^h T + ε^{h+1}T′(ε) with factors in K[ε]. The geometric border rank R̲(T) is B over the algebraic closure.
- A Holant signature grid Ω on a multigraph (loops and parallel edges allowed) assigns signatures to vertices. Holant_Ω(F) is the complete contraction of the vertex tensors along the edges with the binary equality δ = (=₂). This is the convention of Cai–Guo–Williams (arXiv 1204.6445), whose reductions use self-loops.

---

## 1. Invariant families: the chart lives on the GIT quotient

**Setting.** Let G be a reductive group over ℂ acting linearly on V. A *contraction family* is a problem whose instances Ω are finite objects and whose answer at parameter F ∈ V is a number P_Ω(F), with every P_Ω ∈ ℂ[V]^G. Two parameters with equal answers on every instance define the same counting problem, so they have the same complexity.

### Theorem 1 (quotient factorisation). PROVED.
Let π: V → V//G be the categorical quotient.
1. If the orbit closures of F and F′ meet, then P_Ω(F) = P_Ω(F′) for every Ω. In particular P_Ω(F) = P_Ω(F^{ps}), where F^{ps} is the point of the unique closed orbit in the closure of G·F.
2. The map F ↦ (P_Ω(F))_Ω factors through π. So every phase E (every set of parameters with a given complexity) satisfies E = π^{-1}(π(E)).
3. A saturated set E is closed in V iff π(E) is closed in V//G, and it is constructible iff π(E) is constructible.
4. If the P_Ω of positive degree span ℂ[V]^G_+, then F has all such answers equal to 0 iff F lies in the nullcone N = {F : 0 ∈ closure(G·F)}.

**Proof.**
1. An invariant is constant on G·F and continuous, so it is constant on the closure of G·F. If two closures meet at S, both values equal P_Ω(S).
2. For reductive G, π(F) = π(F′) iff the orbit closures meet. This is the basic separation property of the categorical quotient (Mumford's GIT, Cor. 1.2; recall). Hence the answers depend only on π(F).
3. π is a good quotient, hence submersive: a subset U of V//G is closed iff π^{-1}(U) is. For saturated E we have E = π^{-1}(π(E)). Chevalley's theorem gives constructibility of π(E) from that of E, and preimages of constructible sets are constructible.
4. By Hilbert, N is the common zero set of the homogeneous invariants of positive degree. ∎

**Holant is a contraction family for O_q(ℂ).**
- Let F = (f₁, …, f_k) with f_j ∈ (ℂ^q)^{⊗n_j}, and let M ∈ O_q(ℂ) act on every leg.
- Since (M⊗M)δ = δ, every Holant_Ω is an O_q-invariant polynomial in F. For q = 2 this is the orthogonal holographic transformation (Cai–Guo–Williams, Thm 5, after Valiant).
- Conversely, by the first fundamental theorem for the orthogonal group (Weyl, Brauer; recall), every multihomogeneous O_q-invariant is a linear combination of complete contractions of tensor powers of the f_j by copies of δ.
- After polarisation (characteristic 0), each such contraction is a Holant value on a multigraph grid. So hypothesis 4 holds.

### Corollary 1.2 (vanishing = nullcone). PROVED.
A signature set F over domain [q] is vanishing (Holant_Ω(F) = 0 for every grid with at least one vertex) iff F lies in the O_q(ℂ)-nullcone. By Hilbert–Mumford this holds iff, for some g ∈ O_q(ℂ) and some cocharacter λ of a maximal torus of SO_q, every basis tensor in the support of g·F has positive λ-weight.

For q = 2 this becomes explicit.
- SO₂(ℂ) is itself a one-dimensional torus. With M = [[a, b], [−b, a]] and a² + b² = 1, one has Mu = (a+bi)u and Mv = (a−bi)v, and (a+bi)(a−bi) = 1. So the torus acts with weight +1 on u and −1 on v.
- The nullcone of O₂ equals that of its identity component SO₂, because the closure of O₂·F is a finite union of translates of the closure of SO₂·F.
- For a one-dimensional torus, 0 lies in the orbit closure iff all weights in the support are > 0 or all are < 0.
- The weight of u^{⊗a}⊗v^{⊗b} (in any order) is a − b.

Hence: **F is vanishing iff every f ∈ F, written in the basis {u, v}^{⊗n}, has nonzero coefficients only at positions with #u > #v, or all f ∈ F have them only at positions with #u < #v.** For symmetric f this says that u (or v) divides the binary form f with multiplicity greater than n/2. That is Cai–Guo–Williams' V^± (Definition 18, Theorem 26; verified in arXiv 1204.6445). The asymmetric statement and the domain-[q] statement follow from the same argument.

### Proposition 1.3 (weight-zero reduction, q = 2). PROVED.
If every f ∈ F is supported on positions with #u ≥ #v, then Holant_Ω(F) = Holant_Ω(F₀) for every Ω. Here F₀ keeps only the positions with #u = #v.

**Proof.**
- δ(u, u) = 1 + i² = 0, δ(v, v) = 0 and δ(u, v) = 2.
- Expand every vertex tensor in the basis {u, v}. In a nonzero term of the contraction each edge pairs one u-leg with one v-leg, so the weights of the vertex terms sum to 0.
- All weights are ≥ 0, so every vertex term of a nonzero product has weight 0. ∎

This is Theorem 1.1 made explicit: F₀ = lim_{t→0} t·F under the torus, and F₀ = F^{ps}. For example, f = u⁴ + u²v² and u²v² (symmetrised) define the same Holant problem.

### Proposition 1.4 (GL-orbits are not phases; monotonicity fails). PROVED, using Cai–Guo–Williams Thm 64.
- **Two phases in one GL₂-orbit.** Let w = Sym(e₀⊗e₀⊗e₁) = [0,1,0,0], the Exact-One function. Holant(w) on 3-regular graphs counts perfect matchings and is #P-hard (Cai–Guo–Williams, Thm 64, weight λ = 0, k = 3; also stated in their §3). Let g ∈ GL₂ send e₀ ↦ u and e₁ ↦ v. Then g·w = Sym(u⊗u⊗v) has every support position of weight +1, so it is vanishing by Corollary 1.2, and its Holant is identically 0. Thus w and g·w are GL-isomorphic, of equal rank (3), border rank (2) and asymptotic spectrum, and lie in different phases (#P-hard and P).
- **Degeneration is not monotone.** =₃ = e₀^{⊗3} + e₁^{⊗3} gives Holant(=₃) = 2^{#components}, which is in P: at each vertex all three edges must agree, so each connected component contributes a factor 2. Its GL₂-orbit closure contains w. Take g_ε ∈ GL₂ sending e₀ ↦ ε^{−1/3}(e₀ + εe₁) and e₁ ↦ −ε^{−1/3}e₀. Then g_ε·(=₃) = ε^{−1}((e₀+εe₁)^{⊗3} − e₀^{⊗3}) = w + O(ε). So a polynomial-time signature degenerates to a #P-hard one.
- **Restriction is not monotone.** g·w ≤ w and w ≤ g·w under restriction (they are GL-isomorphic), yet the two lie in different phases.
- **No GL-invariant is an order parameter.** Rank, border rank, slice rank, any point of the asymptotic spectrum, and any quantum functional are constant on GL-orbits. By the first bullet, none of them determines the Holant phase. The reduction-compatible group is O₂, not GL₂. Under O₂ the correct statement is Theorem 1, constancy on orbit closures, which is stronger than monotonicity. ∎

### Proposition 1.5 (#CSP and graph homomorphism). PROVED.
Let M ∈ GL_q satisfy M^{⊗k}(=_k) = (=_k) for k = 2 and k = 3. Then M is a permutation matrix.

**Proof.**
- For k = 3: Σ_i (Me_i)^{⊗3} = Σ_i e_i^{⊗3}, and both sides are sums of q cubes of linearly independent vectors. By uniqueness of such decompositions (Kruskal, or Jennrich's simultaneous diagonalisation), Me_i = ω_i e_{σ(i)} with ω_i³ = 1 and σ a permutation.
- For k = 2: Σ (Me_i)^{⊗2} = Σ e_i^{⊗2} gives ω_i² = 1.
- Hence ω_i = 1. ∎

So for #CSP (all equalities available) and graph homomorphism, "phases are G-stable" just says they are invariant under relabelling the domain. All orbits are finite and closed, there is no nontrivial quotient geometry, and there are no gaps. On these families the orbit-strata form of the thesis is **vacuous**: every S_q-stable layout is consistent with it.

---

## 2. Witness families: undecidability lives on the escape locus

**Setting.**
- k is a number field. X ⊆ 𝔸^M is an irreducible affine variety over k, and μ: X → 𝔸^N is a morphism over k. Y is the Zariski closure of μ(X).
- For a field L ⊇ k and T ∈ 𝔸^N(L), the exact witness predicate is W_L(T): μ^{-1}(T)(L) ≠ ∅.
- The approximate witness predicate is W̄_L(T): there is x ∈ X(L((t))) with μ(x) ∈ T + tL[[t]]^N.
- Let Γ ⊂ 𝔸^M × Y be the graph and X̄ its closure in ℙ^M × Y. Define the **escape locus** Esc(μ) = pr₂(X̄ ∖ Γ) ⊆ Y.
- Esc(μ) is closed, because pr₂ is proper and X̄ ∖ Γ is closed, Γ being open in X̄. It is defined over k and computable by elimination. Concretely, it is the set of limits of μ(x_s) along sequences x_s → ∞.

### Theorem 2 (escape localisation). PROVED.
Put Y° = Y ∖ Esc(μ).
1. μ: μ^{-1}(Y°) → Y° is proper with finite fibres, and Y° ⊆ μ(X).
2. For every field L ⊇ k and T ∈ Y°(L): W_L(T) ⟺ W̄_L(T).
3. For L a number field, W_L and W̄_L are decidable on Y°(L) and on 𝔸^N(L) ∖ Y(L), where both are false. So every undecidable instance lies in Esc(μ)(L).
4. The non-closedness of the geometric phase, Y(L̄) ∖ μ(X(L̄)), is contained in Esc(μ).
5. If μ is generically finite, Esc(μ) is a proper closed subset of Y.

**Proof.**
1. Over Y°, X̄ ∩ pr₂^{-1}(Y°) = Γ ∩ pr₂^{-1}(Y°), which is closed in ℙ^M × Y°, so μ is proper there. A fibre is then proper and affine, hence finite. The image of the proper map is closed in Y°. It is also dense in Y°, because μ(X) is dense in the irreducible Y and Y° is open. So the image is all of Y°.
2. (⇒) Take x constant. (⇐) A point x ∈ X(L((t))) with μ(x) ∈ T + tL[[t]]^N gives Spec L[[t]] → Y with closed point T ∈ Y°. Since Y° is open, the whole of Spec L[[t]] maps into Y°, so x ∈ μ^{-1}(Y°)(L((t))). By the valuative criterion for the proper map in 1, x extends to an L[[t]]-point. Its reduction modulo t is a point of X(L) over T.
3. Membership in Y and in Esc(μ) is decidable, since both are given by computable equations. Off Y, W̄_L is false: an approximate witness reduces to a point of the closed set Y. On Y°, compute the finite fibre μ^{-1}(T) (a zero-dimensional scheme over L) and test whether one of its finitely many algebraic points is L-rational. By 2, this decides W̄_L as well.
4. This is immediate from 1.
5. A generically finite dominant morphism is finite over a dense open U ⊆ Y (Hartshorne II, Ex. 3.7). Over U, Γ is already closed in ℙ^M × U, so U ∩ Esc(μ) = ∅. ∎

### Corollary 2.3 (rank and border rank in a fixed format). PROVED.
Take X = Ĉ^r and μ(y₁, …, y_r) = Σ y_j, so that Y = σ_r. Then W_L(T) is "R_L(T) ≤ r" (a rank-≤1 tensor over a field factors over that field). W̄_L(T) is "B_L(T) ≤ r": given a polynomial approximation, put y_j = ε^{−h}a_j⊗b_j⊗c_j; conversely, clear denominators by t^{N₀} in each factor and truncate. Write Esc_r for the escape locus. Then:
- (a) σ_{r−1} ⊆ Esc_r for r ≥ 2. If T = y₁ + … + y_{r−1} with y₁ = a⊗b⊗c, the r-tuple ((a + s a′)⊗b⊗c, −s a′⊗b⊗c, y₂, …, y_{r−1}) sums to T and tends to infinity with s. For T = 0 use (s y, −s y, 0, …). This covers every T with complex rank ≤ r−1. Such points are dense in σ_{r−1}, and Esc_r is closed, so all of σ_{r−1} lies in Esc_r.
- (b) The complex gap σ_r ∖ {R_ℂ ≤ r} lies in Esc_r, by Theorem 2.4.
- (c) Every T with infinitely many length-r decompositions lies in Esc_r, by Theorem 2.1.
- (d) Over a number field K, "R_K(T) ≤ r" and "B_K(T) ≤ r" are decidable for T ∉ Esc_r(K). On σ_r ∖ Esc_r they coincide.

**Sanity check (2×2×2, r = 2; the tangential-variety fact is recalled, not reproved).**
- σ₂ is the whole space. Limits of escaping two-term decompositions lie on the tangential variety, which is the hyperdeterminant hypersurface Det = 0. So for Det(T) ≠ 0 we have T ∉ Esc₂, and (d) says B_K(T) ≤ 2 ⟺ R_K(T) ≤ 2 ⟺ Det(T) ∈ K^{×2}.
- This agrees with the known 2×2×2 ladder: border rank over K is 2 iff Det is a square in K. A nonsplit tensor with Det a non-square has rank and border rank 3 over K.

### Corollary 2.4 (no escape, no undecidability). PROVED.
Let c ↦ T_c be a computable map from ℕ into a fixed-format witness family over a number field, with {c : W(T_c)} undecidable. Then infinitely many T_c lie in Esc(μ). Otherwise the predicate would be decidable on all but finitely many c by Theorem 2.3.

**Reading.** On this side of the dichotomy the identification "working tensor = phase tensor" is literal. The geometry that produces border-rank phenomena is the escape of decompositions to infinity. It is also the only place where computability can fail. "Non-closed phase ⇔ rank/border-rank gap" is false as an equivalence. Its true form is an inclusion of both phenomena in one closed set: the gap ⊆ Esc and undecidability ⊆ Esc. Esc also contains points with no gap (σ_{r−1}, and points with positive-dimensional fibres), and §3 shows that undecidability does occur at such points.

---

## 3. The route as a method: Hilbert's tenth problem on a straight line in tensor space

**Inputs (cited).**
- **(G) D. Ganz, "Changing the Domain of a Mathematical Problem", Hexagon 2612.03193**, theorem "four entries per slice" and the polynomial-retraction theorem.
  - A system of integer polynomial equations, written as a circuit over the language {multiplication, equality, negation, 0, 1, x+y = −1}, becomes T = Σ_{i=1}^m (g_i⊗f_i + h_i⊗z)⊗c_i ∈ K^n⊗K^{m+1}⊗K^m.
  - Over every field K, R_K(T) = m + n − a_K, where a_K is the largest dimension of an affine feasible quotient: π(h_i) ∈ Kπ(g_i) for all i. This is the "diagonal top" formula, valid for arbitrary g_i ≠ 0 and h_i.
  - The basis vectors of the first space come in b groups, each with an anchor A and a spare D. At affine dimension b the anchor images form a basis and the spares vanish. Wire values appear as U_t = t·A_t after normalisation.
  - With r = m + n − b: the geometric border rank is r, with an explicit degeneration over the prime field, and R_K(T) = r iff the system has a K-solution, and r+1 otherwise. Over every nonzero commutative ring the minimum length is r or r+1 according to solvability (retraction theorem).
  - The unit test u = 1 is the pair (A₀ + A_u, A₀ + U_u).
- **(BB)** Bhargava–Burungale (arXiv 2611.16130): ℤ is Diophantine in ℚ.
- **(FF, HD)** Two earlier repository notes, *FixedFormatRationalTensorRankIsUndecidable* (Theorem 1, Step 1) and *TensorHasseDefectAndAsymptoticInvariants / HasseDefectOfRationalTensorRankIsUndecidable* (Lemmas 1 and 2). Together they give:
  - a fixed integer family G⁰ ⊂ ℤ[y, z, u, w] such that G⁰ ∪ {y − c} has a rational zero iff c ∈ 𝒦, for a fixed Σ⁰₁-complete 𝒦 ⊆ ℕ. This uses Matiyasevich, Lagrange's four squares and (BB).
  - Zeros of G⁰ ∪ {y − c} exist over ℝ, every ℤ_p, ℚ(√2) and ℚ((ε)), for every c. This uses the or-gadget with the Lind–Reichardt curve and the congruent-number curve.
  - There is an analogous family over ℤ without (BB).

**The pin gate (new).** For a constant c, use the pair (A₀ + A_u, c·A₀ + U_u).
- In a normalised affine quotient its two vectors map to e₀ + e_u and c·e₀ + u·e_u. They are proportional iff u = c. For c = 1 this is Ganz's own unit test, and the verification is the same computation.
- In Ganz's fallback quotient (keep the anchors other than A₀) the second vector dies, so the pair is feasible.
- In the projective optimum (keep only the spares) the first vector dies, so the pair is feasible.
- Its second vector contains no spare, so the degeneration puts it in the common correction.
- Over a ring its multiplier is the constant c, and the equation u = c is affine linear, so the retraction theorem's patching step applies unchanged.
- The pair has nonzero first vector, so Ganz's conciseness argument is unchanged.
- The slice has four nonzero entries, valued 1, 1, c, 1.

### Theorem 3 (one-entry line). PROVED modulo (G), (BB), (FF, HD).
Compile G⁰ by (G), with y as an input wire, and pin y = c. This gives a fixed format n × (m+1) × m, a fixed r, a tensor T₀ with entries in {0, 1} and E = A₀⊗z⊗c_pin. Put T_c = T₀ + c·E. For every c ∈ ℕ:
1. R_S(T_c) = r for S = ℝ, every ℚ_p, every ℤ_p, ℚ(√2), ℚ((ε)) and 𝔸_ℚ.
2. R_ℚ(T_c) = r if c ∈ 𝒦, and R_ℚ(T_c) = r + 1 if c ∉ 𝒦.
3. B_K(T_c) = r for every field K.
4. With the integral family: R_ℤ(T_c) = r or r+1 according as c ∈ 𝒦, while R_ℝ = R_{ℤ_p} = r. This version is unconditional.

**Proof.**
- By the pin-gate verification, (G) applies to G⁰ ∪ {y − c} with r and the format independent of c. The pin replaces the doubling circuit that would otherwise build c, so no shape stabilisation is needed.
- **Item 1.** (HD, Lemma 2) gives zeros over ℝ, ℤ_p, ℚ(√2) and ℚ((ε)), and over 𝔸_ℚ the tuple of local zeros, which is integral at every p. The ring form of (G) gives length r. Ranks over ℚ_p follow from ℤ_p.
- **Item 2.** Over the domain ℚ, (HD, Lemma 1) reduces solvability to that of the FF family, which holds iff c ∈ 𝒦. Then (G) gives r or r+1 exactly.
- **Item 3.** (G) supplies a degeneration of length r over the prime field, so B_K ≤ r for every K. The geometric border rank is r, and B_K ≥ R̲, so B_K = r.
- **Item 4.** Use the integral family and the ring form of (G). ∎

### Corollary 3.2 (Hasse defect exactly one). PROVED (as 3).
On the line, δ(T_c) = R_ℚ(T_c) − max_v R_{ℚ_v}(T_c) equals 0 for c ∈ 𝒦 and 1 for c ∉ 𝒦. The Hasse locus is Σ⁰₁-complete, the failure locus is Π⁰₁-complete, and the defect never exceeds 1.

### Corollary 3.3 (one unbounded entry is optimal). PROVED.
In a fixed format, tensors with entries in a finite set form a finite set, and any predicate on a finite set is decidable. So a fixed-format family with undecidable rational rank needs unbounded entries. The line T₀ + c·E has exactly one, and it is affine in c.

### Theorem 3.4 (route obstruction for fixed-format border rank). PROVED modulo (G).
1. Every tensor T produced by (G) has B_K(T) = r over every field. So no instance of the domain-change encoding separates border-rank values.
2. Every such T lies in Esc_r:
   - If the system has no solution over K̄, then T is in the complex gap, which lies in Esc_r by Corollary 2.3(b).
   - If it has a solution, R_{K̄}(T) = r. Ganz's decomposition from an affine quotient has the form Σ_{i≤m} g_i⊗(f_i + λ_i z)⊗c_i + Σ_{j≤k} w_j⊗z⊗γ_j, with k = n − b and Σ_j w_j⊗γ_j = M a matrix placed in the z-slice.
   - M has rank exactly k: a smaller rank would give a decomposition shorter than r.
   - Every rank-one factorisation M = Σ_j w′_j⊗γ′_j gives another length-r decomposition. Each group contains an anchor and a spare, and there are at least two groups, so n ≥ 2b and k ≥ b ≥ 2. For k ≥ 2 these factorisations form a family of dimension ≥ k² − k > 0.
   - So the fibre is infinite, and T ∈ Esc_r by Corollary 2.3(c).
3. Hence (Theorem 2.3) any family proving fixed-format "B_ℚ ≤ r" undecidable must have infinitely many members in Esc_r(ℚ) ∩ σ_r with B_ℚ > r ≥ R̲. These are *algebraic border gaps over ℚ*. They exist: the nonsplit 2×2×2 tensor has R̲ = 2 and B_ℚ = 3.

The domain-change route therefore cannot settle fixed-format border rank over ℚ. The question reduces to the decidability of B_ℚ ≤ r on Esc_r(ℚ). ∎

### Theorem 4 (invisibility of the line to tensor geometry). PROVED (asymptotic-rank clause modulo 2411.15789).
Let φ be a function on the fixed tensor space such that each sublevel set {φ ≤ v} is either:
- (a) Zariski closed in V(ℂ), or constructible; or
- (b) semialgebraic in V(ℝ).

Then for every v the set {c ∈ ℕ : φ(T_c) ≤ v} is finite or cofinite (case a), or a fixed finite union of intervals meeting ℕ (case b). In either case it is decidable. So it is not 𝒦, and neither is any Boolean combination of finitely many such sets.

**Proof.**
- The map c ↦ T_c is an affine line. Its intersection with a constructible set is a constructible subset of 𝔸¹, hence finite or cofinite.
- Its intersection with a semialgebraic set is a semialgebraic subset of ℝ, hence a finite union of points and intervals with real algebraic endpoints.
- 𝒦 is Σ⁰₁-complete, hence infinite and coinfinite and undecidable. ∎

**Instances.**
- Complex rank and complex border rank: constructible and closed sublevel sets.
- Real rank and Euclidean real border rank: semialgebraic.
- Asymptotic rank: its sublevel sets are Zariski closed (Christandl–Hoeberechts–Nieuwboer–Vrana–Zuiddam, arXiv 2411.15789; abstract verified), and over ℚ it equals asymptotic rank over ℂ (Bürgisser–Clausen–Shokrollahi, Prop. 15.17).
- Every point of the asymptotic spectrum over ℚ is invariant under passage to finite extensions (Strassen 1988, Thm 3.10). So spectral data also cannot distinguish c ∈ 𝒦 from c whose system is solvable only over a number field.

**Reading.** On the line the phase chart is exactly the indicator of 𝒦. No invariant definable over ℂ or ℝ sees it, and neither does the asymptotic spectrum. Only ℚ-rational rank, the restriction distance to ⟨r⟩ over ℚ, sees it. The restriction preorder over ℚ sees the whole chart by definition. The degeneration preorder over ℚ̄ and the asymptotic preorder see none of it.

---

## 4. What the restriction preorder can and cannot see

| Family type | Reduction-compatible group | Chart factors through | Restriction / degeneration | Gap ↔ non-closedness |
|---|---|---|---|---|
| Contraction (Holant, tensor networks) | O_q(ℂ) (Holant), finite (#CSP, #Hom) | V//G (Thm 1) | not monotone (Prop 1.4); constant on G-orbit closures | false: gaps invisible, non-closedness only in V//G |
| Witness (rank ≤ r, bilinear solvability, image membership) | GL on all modes | the image μ(X(K)) | down-set of restriction (rank) and degeneration (border rank) | gap ⊆ Esc, undecidability ⊆ Esc (Thm 2); Esc strictly larger |
| Witness, asymptotic | GL | asymptotic spectrum | blind to K-forms (Strassen 1988) and to the rational chart on lines (Thm 4) | n/a |

---

## 5. Verdict on the thesis (orbit-strata form)

| Clause | Verdict |
|---|---|
| "Phases are G-stable" | True and **vacuous**: it is the definition of reduction-compatible. For #CSP and #Hom, G = S_q (Prop 1.5) |
| "Phases are cut out by invariants" | **True** for contraction families over ℂ, in the strong form of pull-back from V//G (Thm 1). **False** for witness families over non-closed fields: on the one-entry line, no invariant definable over ℂ or ℝ cuts out the phase (Thm 4) |
| "Complexity is monotone under restriction and degeneration, so the chart factors through the restriction preorder" | **False** for Holant (Prop 1.4: one GL-orbit, two phases). True by definition for witness families. The asymptotic shadow of the preorder sees nothing of the ℚ-rational chart (Thm 4) |
| "A phase fails to be closed exactly at a rank/border-rank gap" | **False** as an equivalence in both worlds. Contraction: gaps are invisible (Thm 1). Witness: gap ⊆ Esc and undecidability ⊆ Esc, and Esc also contains gap-free points where undecidability occurs (Thm 3.4) |
| "Push the family through the domain-change encoding, read the boundary off tensor geometry, pull back" | **Works for rank**: it settles the defect-one question on a one-entry line (Thm 3, Cor 3.2). **Provably cannot** settle fixed-format border rank (Thm 3.4) |

**Positive form of the identification.** In a witness family, the tensor that carries the problem and the tensor that records its phase boundary are the same object in the following precise sense. The phase boundary of computability is contained in, and in the examples above populated within, the escape locus of the very decomposition map that defines the problem.

In a contraction family the identification holds on the quotient: the phase chart is a function on V//G.

---

## 6. Connections

- **Transfer across a change of domain.** A change of domain needs a way back. Theorem 2 says when the way back is automatic: off the escape locus, approximate witnesses can be rounded to exact ones (properness) and decided (finite fibres). Corollary 2.4 says that a change of domain that transports undecidability must land on the escape locus.
- **Bilinear systems.** "B(x, y) = c has a K-solution" is a witness family with μ(x, y) = B(x, y). Theorem 2 applies verbatim. Over a number field, undecidable instances in a fixed format lie on the escape locus of μ_B.
- **VP and its closure (remark).** For circuits of a fixed size s, the coefficient map of the circuit is a witness map. Its escape locus contains the border VP-type points (limits with escaping parameters). Theorem 2 then says that exact and border membership coincide off the escape locus. This is a fixed-size statement only and says nothing about VP versus its closure.
- **Earlier phase-diagram laws.** Theorem 1 refines the Galois law and the holographic-symmetry law for exact counting. Exact-counting charts are Galois-stable algebraic sets. They are moreover pulled back from the quotient by the symmetry group that preserves the free functions, and they cannot distinguish an orbit from its polystable limit.

---

## 7. Open questions

1. **Fixed-format border rank over ℚ on the escape locus.** Is "B_ℚ(T) ≤ r" decidable for T ∈ Esc_r(ℚ)? By Theorem 3.4 this is the entire open part of the problem.
2. **Holant tractability on the quotient.** Write the Cai–Guo–Williams tractable classes as subsets of V//O₂. Are they closed there? Theorem 1 says their preimages are closed iff they are.
3. **Literature.** Is the asymmetric Boolean vanishing characterisation (Corollary 1.2) already in the later Holant work on asymmetric signatures? We checked only the symmetric paper.
4. **Approximate counting.** Approximate counting is not given by invariant polynomials, and known examples break Galois symmetry. Is approximate-counting complexity constant on O_q-orbit closures?
5. **Recursive structure of Esc_r.** Stratify Esc_r into σ_{r−1}, the complex gap, and the positive-dimensional-fibre locus. Is rational rank decidable on any of these strata in a fixed format? The one-entry line shows that it is not decidable on the positive-dimensional-fibre stratum.
6. Does the earlier fixed-format family (repository note on the Hasse defect) also have defect at most 1?

---

## Credits

- Holant framework, orthogonal holographic transformations, vanishing signatures V^± (Thm 26) and #P-hardness of weighted matchings on k-regular graphs (Thm 64): J.-Y. Cai, H. Guo, T. Williams, arXiv 1204.6445. Holant theorem: L. Valiant.
- Domain-change encoding, the diagonal-top formula and the polynomial retraction: D. Ganz, Hexagon 2612.03193.
- ℤ Diophantine in ℚ: Bhargava–Burungale, arXiv 2611.16130. Matiyasevich's theorem. Lind–Reichardt. Fermat's right-triangle theorem.
- Sublevel sets of asymptotic rank: Christandl, Hoeberechts, Nieuwboer, Vrana, Zuiddam, arXiv 2411.15789. Countably many values: Blatter, Draisma, Rupniewski, arXiv 2212.12219. Extension of spectral points: Strassen 1988. Field independence of asymptotic rank: Bürgisser–Clausen–Shokrollahi, Prop. 15.17.
- GIT: Hilbert, Mumford. First fundamental theorem for O_q: Weyl, Brauer. Uniqueness of cube decompositions: Kruskal, Jennrich.
- New here: Theorem 1 as a statement about complexity charts; Corollary 1.2 in the asymmetric and domain-q forms; Propositions 1.3–1.5; Theorem 2 and its corollaries; the pin gate, Theorem 3, Corollaries 3.2–3.3, Theorem 3.4; and Theorem 4.
