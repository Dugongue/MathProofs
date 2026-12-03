# Circuits and permanents: corollaries of recent lower bounds and of a resolution of Jukna's Problem 3

**Summary.** We give three corollaries that combine recent algebraic circuit lower bounds with classical reductions, plus one rediscovered example.

- **Theorem 1.** Over every field, including characteristic 2, the 3-dimensional permanent, Cayley's combinatorial hyperdeterminant and the mixed discriminant need border circuit size exp(Ω((log N)²/(log log N)²)). The same bound holds for their determinantal complexity, assuming Theorem 1.1 of [OAI-HC]. In characteristic 2 this separates dc(per_N) = N from a superpolynomial dc(per3_N).
- **Theorem 2.** On explicit digraphs with in- and out-degree at most 3, every monotone counting or approximating circuit for the Hamiltonian-cycle polynomial needs 2^{Ω(N)} addition gates. The proof combines the separated-support theorem of [AIRR-3ZFG], linear-size encodable codes of relative distance above ½, and the constant-free sparse completeness gadget of [OAI-HC].
- **Theorem 3.** A dichotomy by degree and planarity for graph permanents and Hamiltonian-cycle polynomials.
- **Remark 4.** A compression lemma: failure of the Bapat–Sunder eigenvalue inequality implies failure of the permanent-on-top conjecture. We also found an exact rank-2 permanent-on-top counterexample at n = 5. Such a counterexample is already due to Shchesnovich (2016), so this part is a rediscovery.

The note also records a factual triage of the AIRR records read, together with the no-gos and open questions found along the way.

**Status:** Written proofs, not independently audited.

---

## Notation

- per_N and det_N are the permanent and determinant of an N×N matrix of variables.
- HC_N is the directed Hamiltonian-cycle polynomial, with one variable per arc of the complete digraph.
- For a graph or digraph G with independent variables on its edges or arcs, perm_G and HC_G denote the corresponding restricted polynomials.
- For an N×N×N tensor T of variables:
  - per3_N(T) = Σ_{π,σ∈S_N} Π_r T_{r,π(r),σ(r)};
  - Det3_N(T) = Σ_{π,σ} sgn(π) sgn(σ) Π_r T_{r,π(r),σ(r)};
  - D_N(A_1,…,A_N) = [t_1⋯t_N] det(Σ_k t_k A_k) is the mixed discriminant;
  - per_d and Det_d are the order-d analogues (sums over d−1 permutations).
- "Border size" means the least s such that the polynomial lies in the Zariski closure, over the algebraic closure of F, of outputs of circuits with at most s gates.
- dc(f) is determinantal complexity: the least order of an affine-linear matrix whose determinant is f.

---

## Theorem 1. Quantitative hardness of tensor permanents over every field

**Rating:** proved, assuming Theorem 1.1 of [OAI-HC]. Confidence 90%.

**Statement.** There is an absolute constant c > 0 with the following property. For each characteristic χ there is N_0(χ) such that, for every field F of characteristic χ and every N ≥ N_0(χ):

- **(a)** per3_N, Det3_N and D_N each have border size at least exp(c (log N)²/(log log N)²).
- **(b)** The same holds for per_d and Det_d for every fixed d ≥ 3.
- **(c)** dc and border dc of these families are at least exp(c′ (log N)²/(log log N)²), for an absolute c′ > 0.

In characteristic 2 we have per_N = det_N, so dc(per_N) ≤ N, while dc(per3_N) and dc(D_N) are superpolynomial. Equivalently, extracting the multilinear t-coefficient of a determinantal pencil det(Σ t_k A_k) is hard in characteristic 2, although the pencil determinant itself is in VBP.

**Ingredient 1 (Theorem 1.1 of [OAI-HC]).** The degree-N-component border size of HC_N is at least exp(c (log N)²/(log log N)²), for an absolute c and all N ≥ N_0(χ). The same holds for per_N when χ ≠ 2.

**Ingredient 2 (Lemma A: HC_n is a {0,1}-projection of per3_{n²}).** This lemma holds over ℤ and hence over every field.

*Construction.*
1. Index the three coordinates of an N×N×N tensor, N = n², as follows:
   - rows r = (u,p), with u ∈ [n] a vertex and p ∈ ℤ/n a position;
   - coordinate 2 by (v,q) ∈ [n]×ℤ/n;
   - coordinate 3 by n slots per vertex u: t_u, z_{u,1}, …, z_{u,n−1}.
2. Set the *active* entries T[(u,p),(v,p+1),t_u] = x_{u,v}.
3. Set the *inactive* entries:
   - T[(u,p),(u,p),z_{u,p}] = 1 for 1 ≤ p ≤ n−1;
   - T[(u,p),(u,p),z_{u,p−1}] = 1 for 2 ≤ p ≤ n.
4. Pin the rotation:
   - row (1,1) keeps only its active entries;
   - rows (1,p) with p ≠ 1 keep only their inactive entries.
5. Every other entry is 0.

*Proof that per3_N(T) = HC_n(X).* Fix a nonzero term (π,σ), and call a row active if it uses an active entry.

1. **One active row per vertex.** The slots of vertex u are reachable only from the rows (u,·). Exactly one of those rows hits t_u, so u has exactly one active row.
2. **The inactive rows of u are matched uniquely.** Let a be the active position of u. Row (u,1) can only use z_{u,1}, so it does; then row (u,2) takes z_{u,2}, and so on up to row (u,a−1). Symmetrically, row (u,n) can only use z_{u,n−1}, and the rows from (u,n) down to (u,a+1) are forced from the top. So the active position determines the rest.
3. **Active rows form cycles.** Each coordinate-2 index is hit exactly once. An inactive row hits itself, and an active row (u,p) hits (v,p+1) ≠ (u,p). Hence active rows hit only active indices, and the successor map is a permutation of the active rows. It raises the position by 1 at each step, so every cycle has length divisible by n.
4. **The active set is one Hamiltonian cycle.** There are exactly n active rows, so the active rows form one cycle of length n with distinct vertices: a Hamiltonian cycle carrying weight Π x_{u_i,u_{i+1}}. Since vertex 1 is pinned to position 1, the positions are determined by the cycle.
5. **Conversely**, every Hamiltonian cycle arises exactly once.

So per3_{n²}(T) = HC_n(X). In characteristic 2 all signs are 1, so per3 = Det3 = D. An exhaustive C++ comparison of per3_{n²}(T) with HC_n(X) on random integer matrices agreed for n = 2,…,6.

**Proof of Theorem 1.**

1. **Padding.** For N ≥ 4 put n = ⌊√N⌋. For r > n², set T_{r,r,r} = 1 and put no other nonzero entry in that row or in the corresponding coordinate-2 and coordinate-3 slices. Each padded row is then forced, so per3_N(T) = per3_{n²}(T′). The same works for Det3 (sign +1), and for D_N by taking A_k = E_{kk} on the padded block.
2. **Characteristic 2.** Lemma A gives a substitution φ, into variables and {0,1}, with per3_N(φ(X)) = HC_n(X). Here Det3 and D coincide with per3.
3. **Characteristic ≠ 2.** Use per_n instead:
   - T_{r,a,b} = x_{r,a}[a = b] forces σ = π, giving per3_n = Det3_n = per_n;
   - A_k = diag(x_{1k},…,x_{nk}) gives D_n = per_n, since det(Σ t_k A_k) = Π_i(Σ_k t_k x_{ik}).
   - Pad as in step 1 and apply the permanent case of Ingredient 1.
4. **Transfer to border size.** Suppose per3_N = lim_ε C_ε with circuits of size ≤ s. Then HC_n = lim_ε C_ε∘φ, and taking the degree-n component commutes with the limit. So the degree-n-component border size of HC_n is at most s. By Ingredient 1,

   s ≥ exp(c (log n)²/(log log n)²) ≥ exp((c/4 − o(1)) (log N)²/(log log N)²).

   This proves (a).
5. **Part (b).** Put T′_{r,a,b,c_4,…,c_d} = T_{r,a,b} Π_j [c_j = r]. This forces the extra permutations to be the identity, so per3 is a projection of per_d, and Det3 of Det_d.
6. **Part (c).** The determinant of a k×k affine matrix has a division-free circuit of size O(k⁴) [Berkowitz], also under limits. So dc(f) ≥ Ω(size(f)^{1/4}), and the same holds for border dc. ∎

**Sparse form.** By the sparse-support corollary of [OAI-HC], the bound of Ingredient 1 already holds for HC on digraphs with in- and out-degree at most 3. In Lemma A each row then has at most 3 active entries. Hence per3 restricted to tensors with O(1) nonzero entries per row slice is already hard.

**Remark (symmetric collapse).** In characteristic 2 the hardness genuinely needs asymmetry. For a symmetric 3-tensor T, the involution swapping coordinates 2 and 3 pairs up the non-fixed 3-dimensional matchings, which have equal weights. So

per3_N(T) ≡ per_N(B) = det_N(B) mod 2, where B_{r,a} = T_{r,a,a}.

A randomized C++ check confirmed per3 − per(B) ∈ 2ℤ for N ≤ 6.

---

## Theorem 2. Sparse Hamiltonian cycle: exponential addition-gate bounds for monotone counting and approximating circuits

**Rating:** proved, assuming Theorem 3.2 of [AIRR-3ZFG], which we re-checked by hand (see the triage section). Confidence 85%.

**Models** (Jukna [J]). A monotone {+,×}-circuit over ℝ_{≥0}:
- *counts* f if its output agrees with f on {0,1}^n, equivalently if its multilinearization equals f;
- *approximates* f if the support of its multilinearization equals sup(f).

A family A of sets is *separated* if a, b, c ∈ A and c ⊆ a ∪ b imply c ∈ {a, b}. Theorem 3.2 of [AIRR-3ZFG] states that if sup(f) is separated, then every monotone approximating circuit for f (in particular every counting circuit) has at least |sup(f)| − 1 addition gates. This holds even when positive constants and unary monomial multiplications are free.

**Statement.** There are c > 0 and explicit digraphs G_N on N vertices, with in- and out-degree at most 3, such that

C_{0/1,+}(HC_{G_N}) ≥ C^{approx}_+(HC_{G_N}) ≥ 2^{cN}.

Here HC_{G_N} carries independent variables on the arcs, and C_{0/1,+} and C^{approx}_+ count addition gates in monotone counting and approximating circuits respectively.

**Proof.**

1. **A code.**
   - Take a binary code with constant rate, constant relative distance δ_0 and a linear-size, bounded fan-in encoding circuit [Spielman].
   - Amplify its distance as in [ABNNR]. Use an explicit d-regular bipartite expander in which every δ_0-fraction of left vertices has at least a (1−ε)-fraction of right vertices as neighbours, with ε < ½. Each right vertex's symbol is the tuple of the symbols of its left neighbours.
   - This step is pure wiring. The result is a code E: {0,1}^k → Σ^n with |Σ| = 2^{O(d)} = O(1), k = Θ(n), relative distance greater than ½, computed by a Boolean circuit of size O(n).
2. **A separated family.**
   - Let A = {a_m : m ∈ {0,1}^k}, where a_m = {(j, E(m)_j) : j ∈ [n]} is a subset of the v = n|Σ| points [n]×Σ.
   - Suppose a_m ⊆ a_{m′} ∪ a_{m″} with m ∉ {m′, m″}. Then E(m) agrees with E(m′) or with E(m″) at every position, so it agrees with one of them in at least n/2 positions. This contradicts relative distance greater than ½.
   - Hence A is separated, with |A| = 2^k.
3. **A weighted verifier.**
   - Guess m (k bits) and compute E(m) with O(n) gates.
   - For each (j, s) ∈ [n]×Σ, compute the bit b_{j,s} = [E(m)_j = s] with O(1) gates, and list it with weight y_{j,s}.
   - Accept every guess.
   - The verifier has length O(n), and its value is f_A = Σ_m Π_j y_{j,E(m)_j}, whose support is A.
4. **Projection to sparse HC.** The Hamiltonian-cycle branch of the sparse completeness lemma of [OAI-HC] does the rest:
   - It produces a digraph G with M = O(n) vertices and in/out-degree at most 3.
   - Its arc weights lie in {0, 1} ∪ {y_{j,s}}, and each variable labels one arc.
   - With these weights, HC_M = f_A as polynomials.
   - We checked by hand that this branch uses no constants other than 0 and 1.
5. **Transfer.**
   - Let ψ be the substitution that sets the weight-1 arcs to 1 and keeps the variable arcs.
   - If a monotone circuit F counts (respectively approximates) HC_G, then F∘ψ counts (respectively approximates) f_A. Multilinearization and support commute with substitutions of variables by variables or 0/1, and no cancellation occurs in monotone circuits.
   - F∘ψ has the same number of addition gates. By Theorem 3.2 of [AIRR-3ZFG], F has at least |A| − 1 = 2^k − 1 = 2^{Ω(M)} addition gates.
6. **Every N.** For arbitrary N, pad G with a forced directed path. ∎

**Corollary 2b.** The code polynomial f_A is explicit, multilinear, in monotone VNP and has v variables. Its exact addition-gate complexity is

C_{0/1,+}(f_A) = C^{approx}_+(f_A) = |A| − 1 = 2^{Ω(v)}.

The upper bound comes from summing the monomials.

**Relation to prior work.**
- Counting-circuit lower bounds of order 2^{Ω(n)} for HC on the complete digraph, counting all gates, follow from Corollary 1 of [J].
- For codes of relative distance above ⅔, Corollary 2 of [J] gives total-gate bounds |A|/2.
- What is added here: the sparse degree-3 host, exactness for addition gates, and the approximating model.

---

## Theorem 3. Degree and planarity dichotomy for graph permanents and Hamiltonian cycles

**Rating:** proved, assuming the sparse-support corollary of [OAI-HC] for part (iii). Confidence 93%. Each other part is classical.

**Statement.** Let perm_G and HC_G carry independent variables on the edges or arcs.

- **(i) Maximum degree at most 2.** perm_G and HC_G have formulas of size O(N) over every field.
- **(ii) Planar bipartite G.** perm_G is in VBP over every field.
- **(iii) Degree 3.** There are bipartite graphs of maximum degree 3 (characteristic ≠ 2) and digraphs of in- and out-degree at most 3 (every characteristic) whose perm_G, respectively HC_G, have border size at least exp(c (log N)²/(log log N)²).
- **(iv) Characteristic 2.** perm_G = det_G is in VBP for every G.

In particular, the sparse hard permanent instances in (iii) are necessarily non-planar, and degree 3 is the sharp threshold.

**Proof.**

- **(i) Permanent.** A bipartite graph of maximum degree 2 is a disjoint union of paths and even cycles. A path has at most one perfect matching, and an even cycle has exactly two. So perm_G is a product, over components, of a monomial, 0, or a sum of two monomials.
- **(i) Hamiltonian cycle.** For HC, a digraph with in- and out-degree at most 1 has at most one cycle cover, and an undirected graph of maximum degree 2 is Hamiltonian only if it is a single cycle.
- **(ii)** A planar bipartite graph has a ±1 signing ε (Kasteleyn; Little) under which every perfect matching receives the same sign. Hence det(ε∘X_G) = ±perm_G(X) as polynomials over ℤ, and therefore over every field.
- **(iii)** This is the sparse-support corollary of [OAI-HC].
- **(iv)** All signs equal 1 in characteristic 2. ∎

---

## Remark 4 (rediscovery). Bapat–Sunder failure implies permanent-on-top failure; a rank-2 example at n = 5

**Rating:** proved. Confidence 97%. **Not new:** a rank-2 5×5 counterexample to the permanent-on-top (POT) conjecture is due to Shchesnovich [Sh].

**Definitions.**
- The Schur power matrix π(A) is indexed by S_n, with π(A)_{σ,τ} = Π_i a_{σ(i),τ(i)}. POT asserts that λ_max(π(A)) = per(A) for every Hermitian positive semidefinite A.
- The Bapat–Sunder eigenvalue inequality asserts that λ_max(F_A) ≤ per(A), where (F_A)_{ij} = a_{ij} per A(i|j).

**Lemma.** For every complex n×n matrix A and every w ∈ ℂ^n, let x_σ = w_{σ(1)}. Then x*π(A)x / ‖x‖² = w*F_A w / ‖w‖². In particular λ_max(π(A)) ≥ λ_max(F_A).

*Proof.*
- First, ‖x‖² = (n−1)! ‖w‖².
- Next, group the terms of x*π(A)x by j = σ(1) and k = τ(1). For fixed (j,k), the pairs of bijections from {2,…,n} onto [n]∖{j} and onto [n]∖{k} cover each bijection [n]∖{j} → [n]∖{k} exactly (n−1)! times.
- Hence x*π(A)x = (n−1)! Σ_{j,k} w̄_j a_{jk} per A(j|k) w_k = (n−1)! w*F_A w. ∎

**Consequences.**
- The rank-2 Bapat–Sunder counterexamples of [AIRR-0XEY] at n = 8, 9 and 10 are therefore also rank-2 POT counterexamples. That is weaker than [Sh].
- A numerical search over rank-2 A = uu* + vv* maximized λ_max(π(A)) restricted to the complement of the all-ones vector, divided by per(A). The maxima were:
  - n = 3: 0.999999;
  - n = 4: 0.999986 (consistent with the 4×4 case being open, though only rank 2 was searched);
  - n = 5: 1.0617.
- Rounding the n = 5 optimum gives an exact certificate over ℤ[i]:
  - u = (−1−i, −1−2i, 2−5i, −6, 1+i) and v = (4−2i, 1+i, 4−2i, −1+2i, 2−2i);
  - per(A) = 18,685,344;
  - for an explicit integer vector x ∈ ℤ[i]^{120}, x*π(A)x − per(A)‖x‖² = +198,024,195,049,896, a Rayleigh ratio of 1.0328;
  - the check was done in exact 128-bit integer arithmetic.
- In the same search the Bapat–Sunder ratio stayed at or below 0.78. So at n = 5 and rank 2, POT fails while Bapat–Sunder holds: the implication in the Lemma goes one way only.

---

## Dependencies

- **[OAI-HC]** OpenAI, *Circuit lower bounds for Hamiltonian cycle and the permanent*, OpenAI Math Release preprint, 24 November 2026, https://github.com/openai/math/blob/main/preprints/Circuit-lower-bounds-for-Hamiltonian-cycle-and-the-permanent-November-24-2026/paper.pdf. Used: Theorem 1.1, the sparse completeness projection lemma, and the sparse-support corollary. AI-written, not human-refereed.
- **[OAI-GRID]** OpenAI, *Paths, trees and grids separate Valiant's hierarchy*, 24 November 2026, same repository. This is background only.
- **[J]** S. Jukna, *Lower bounds for monotone counting circuits*, arXiv:1502.01865; Discrete Applied Mathematics 213 (2016) 139–152. It contains Problem 3 and Corollaries 1–2.
- **[AIRR-3ZFG]** L. Eriksson, *Affirmative Resolution of Jukna's Problem 3…*, https://airr.science/papers/ARR-2026-3ZFG265MHZ8E1RM5/ (Theorem 3.2).
- **[AIRR-0XEY]** L. Eriksson, *Rank-Two Complex Refutation of the Bapat–Sunder Conjecture…*, https://airr.science/papers/ARR-2026-0XEYC4V6488M596J/.
- **[Sh]** V. S. Shchesnovich, *The permanent-on-top conjecture is false*, Linear Algebra and its Applications (2016).
- **Classical results:**
  - S. J. Berkowitz (1984), division-free determinant;
  - D. A. Spielman (1996), linear-time encodable codes;
  - N. Alon, J. Bruck, J. Naor, M. Naor, R. Roth (1992), distance amplification by expanders;
  - P. W. Kasteleyn (1967) and C. H. C. Little (1974), Pfaffian orientations;
  - L. G. Valiant (1979), completeness.

---

## Triage of the AIRR records read

All of these records are unrefereed. Several describe their Lean files as "machine-checked". In the records listed as verification companions, the formal statements are finite arithmetic or combinatorial identities; the headline theorems they accompany are not formalized.

| Record | Topic | Finding |
|---|---|---|
| [ARR-2026-1E5QXZDKD291RAWQ](https://airr.science/papers/ARR-2026-1E5QXZDKD291RAWQ/) | Verification companion to an OpenAI VP ≠ VNP preprint | Formal content consists of small integer/list lemmas and finite witnesses. No new mathematics beyond the source. |
| [ARR-2026-0RD4KBMT418VAS9J](https://airr.science/papers/ARR-2026-0RD4KBMT418VAS9J/) | Companion to [OAI-GRID] | Checks small cases, e.g. balanced-cut isoperimetry on the 3×3 grid and tree boundary profiles on T_3 and T_5. Consistent with the source. |
| [ARR-2026-1P70DTZXJ180HVKY](https://airr.science/papers/ARR-2026-1P70DTZXJ180HVKY/) | Companion to [OAI-HC] | Small-case checks of the coupling gadget, Poincaré ratios and Cartier residues. One abstract phrase about Per_N in characteristic 2 does not match the source, which excludes characteristic 2. |
| [ARR-2026-16BTPH7EP28MCT91](https://airr.science/papers/ARR-2026-16BTPH7EP28MCT91/) | Coupling gadget, characteristic-2 per/HC facts, boson-sampling amplitudes | Correct small facts. We re-derived the 3×3 gadget [[½,½,−½],[−1,−1,1],[1,1,1]] by hand: its permanent is 1, the four relevant 2×2 minors vanish, and the remaining entry is 1. It requires 2 to be invertible. |
| [ARR-2026-5YWN4YZAA09TS9RM](https://airr.science/papers/ARR-2026-5YWN4YZAA09TS9RM/) | Exact evaluators for graph state sums | Tooling; no new theorem. |
| [ARR-2026-01XK18W7DJ8AJAWH](https://airr.science/papers/ARR-2026-01XK18W7DJ8AJAWH/) | Companion to an NP-completeness proof for CNOT synthesis | Finite checks; outside the scope of this note. |
| [ARR-2026-1NH5K9B7DW9YV96Q](https://airr.science/papers/ARR-2026-1NH5K9B7DW9YV96Q/) | Cartier-operator and residue checks | Elementary arithmetic identities. |
| [ARR-2026-3ZFG265MHZ8E1RM5](https://airr.science/papers/ARR-2026-3ZFG265MHZ8E1RM5/) | Jukna's Problem 3 | Correct; details below. |
| [ARR-2026-0XEYC4V6488M596J](https://airr.science/papers/ARR-2026-0XEYC4V6488M596J/) | Rank-2 Bapat–Sunder counterexamples | Correct where checked: the n = 8 and n = 9 witnesses were recomputed exactly over ℤ[i] with an independent Ryser-formula program, and the stated gaps match. The rank-2 Cauchy–Binet formula for F_A and the identity F_A·1 = per(A)·1 were re-derived by hand. |
| [ARR-2026-1Q49F7GMRW8ZNT0V](https://airr.science/papers/ARR-2026-1Q49F7GMRW8ZNT0V/) | Hurwitz stability of immanant polynomials | The hook bound Re(imm_{(2,1^{n−2})}(X+M)/det(X+M)) > ¾n − 1 held on 2×10⁵ random instances for each n ≤ 6; the closest case was n = 2, with a minimum of 0.5099 against the bound 0.5. The other claims were not checked. |
| [ARR-2026-12ZBEW78NS96GVNY](https://airr.science/papers/ARR-2026-12ZBEW78NS96GVNY/) | Boson/classical coincidence ratio | The n = 3 identity \|per U\|² = 1 + 6 per(B) − 2‖B‖_F², with B = \|U\|^{∘2}, held to 10⁻¹⁴ on 20,000 random unitaries, and exactly at I and at F_3/√3. The quantitative Marcus–Newman bound was not checked. |
| [ARR-2026-40S2JAQBBB8GJTN5](https://airr.science/papers/ARR-2026-40S2JAQBBB8GJTN5/), [ARR-2026-1DGGW5KX2M9R4VJT](https://airr.science/papers/ARR-2026-1DGGW5KX2M9R4VJT/), [ARR-2026-6FWR12DH3F8QBA5C](https://airr.science/papers/ARR-2026-6FWR12DH3F8QBA5C/) | Amplified determinants, operator capacity, noncommutative rank | Abstracts read only; not checked. |

**Check of [AIRR-3ZFG].**
- **Theorem 2.1(1), higher-power collapse.** It follows from the antichain property applied to s⊔d ⊆ s⊔t⊔d.
- **Theorem 2.1(2), rectangle collapse.** If B⊔C lies inside a separated family, then the matrix (b⊔c) has identical rows or identical columns. The 2×2 case is a four-way case split. In the extension step, the anchor c_r ∈ {c_1, c_0} must be chosen with b_1⊔c ≠ b_1⊔c_r; that inequality sign is lost in the published text extraction.
- **Theorem 3.2.** Stage 1 replaces each binary multiplication by a unary one without changing the output support. Stage 2 removes the bottom-most addition gate, losing at most one monomial. Both stages are correct.
- **Theorems 4.2 and 5.1.** The factor-2 sharpening of Jukna's Theorem 9 and the Sperner degree barrier are also correct.
- **Scope.** The method uses x² = x and x + x = x but no absorption x + xy = x, and it fails for monotone Boolean circuits.
- **Prior work.** Total-gate bounds within a factor of 2 for the listed examples already follow from Jukna's Theorem 8 and Corollaries 1–2. The resolution of Problem 3 as posed appears to be new.

---

## No-gos

1. **Boolean circuits.** The addition-gate bound of [AIRR-3ZFG] does not extend to monotone Boolean circuits: absorption lets products leave the separated family, and rectangle collapse fails.
2. **The permanent analogue of Theorem 2** is blocked by the constants ½ and −1 in the permanent gadget.
   - A monotone projection of perm_G has as its support the label image of the perfect matchings of G.
   - Two matchings whose union contains at least two alternating cycles produce mixtures, so separation forces a 2-neighbourly perfect-matching polytope.
   - The examples tried are all polynomially small: K_{3,3} has 6 matchings, and a cyclic-prefix family has n matchings.
3. **Weaker separation.** Rectangle collapse fails as soon as a ∪ b may contain a third member of the family. For instance, the support of (x_1+y_1)(x_2+y_2) has a non-collapsing 2×2 rectangle. The proof of Theorem 3.2 therefore does not extend directly.
4. **Bapat–Sunder versus POT.** Bapat–Sunder failure implies POT failure, but not conversely: at n = 5 and rank 2, POT fails while Bapat–Sunder holds.

---

## Open questions

1. **Planar Hamiltonian cycle.** Is HC_G VNP-hard under p-projections on planar digraphs of degree at most 3, with the bound of Theorem 1.1 of [OAI-HC]? This needs a weight-preserving, {0,1}-constant planar crossover gadget for directed Hamiltonian cycle. Conjecture: yes.
2. **Sparse monotone permanent.** Is there a monotone projection of perm_G, for sparse bipartite G, whose support is separated and of exponential size?
3. **Weaker separation in Schnorr's theorem.** Extend the addition-gate bound of [AIRR-3ZFG] to families in which a ∪ b may contain at most t further members.
4. **Effective thresholds.** Is the threshold N_0(χ) in Theorem 1.1 of [OAI-HC] effective?
5. **Small permanent-on-top cases.** Does POT fail for some 4×4 matrix of rank greater than 2?
