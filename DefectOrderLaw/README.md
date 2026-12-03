# The defect-order law: determinant, permanent, and what lies between

**Question.** Start at a determinantal ("free-fermion") point and insert δ *defects*. How does the cost grow? The conjecture we started from had three parts:
- n^{O(δ)} algorithms;
- not fixed-parameter tractable in δ;
- #P-hard once δ is polynomial in n.

The starting examples were:
- immanants, where b counts boxes right of the first column;
- the q-permanent Per_q = Σ_σ q^{inv σ} Π x_{iσ(i)}, Taylor-expanded at q = −1;
- the permanent mod 2^k.

**Answer in one paragraph.**
- **The upper bound is a theorem.** One definition of defect and a two-line proof give n^{O(δ)} for every dial in this setting.
- **The middle clause, "not FPT", is false as a universal law.** Six natural dials are fixed-parameter tractable: genus, extra planar edges, crossing number, single-crossing minors, mixed discriminants, and plausibly planar Ising with δ field sites.
- **What decides XP-tight versus FPT** is not local versus global, which is refuted in both directions. It is
  - whether a defect is pinned at a fixed place or summed over all positions;
  - whether the inserted operator is one-body or interacting.

  These two distinctions are captured by a free rank ρ_Γ.
- **New results along the way:**
  - the q-adic dial and the 2-adic dial are one dial;
  - Per_q mod (q+1)^K is ⊕W[1]-hard in K, and its integer jets are **#W[1]-hard** (K = k² + 1 from k-matchings, even on 0/1 matrices; K = 2k + 1, linear, from homomorphisms of 4-regular graphs), by dividing out Spearman’s footrule;
  - the jets are FPT exactly at q = 0 and q = ∞;
  - hardness of immanants can cancel in sums.

**Status.** Informal proofs for review; nothing here is refereed or formalized. Some citations are from memory and are marked **(recall)** in the files.

## Files

| File | Contents |
|---|---|
| [UpperBound.md](UpperBound.md) | The definition of defect, the unified n^{O(δ)} theorem, its Fourier form (defect = b(λ)), and the det-rank invariant |
| [LowerBound.md](LowerBound.md) | Literature check, ⊕W[1]-hardness of Per_q mod (q+1)^K, padding to #P/VNP-hardness, FPT permanental row blocks, and why the 2-adic and character filtrations differ |
| [DialSurvey.md](DialSurvey.md) | 15 dials classified (XP-tight, FPT, partial, or not a dial); the p-adic q-line; compression of mixed discriminants |
| [OrderParameter.md](OrderParameter.md) | Refutation of local-vs-global; the free rank ρ_Γ; the interaction degree ι; the corrected law |
| [PerqCountingHardness.md](PerqCountingHardness.md) | #W[1]-hardness of the integer jets via the footrule lemma (weighted and 0/1 versions); FPT at q = 0 and ∞ (Lemma A); the crossing-cube bound on K; apex neutrality; inversion-rigid (q-Kasteleyn) honeycomb regions |

## Main results

### 1. One upper bound for every dial (proved)

For a weight w: S_n → R, put Per_w(X) = Σ_σ w(σ) Π x_{iσ(i)}.

- **Defect.** δ(w) is the least r such that sgn·w is a linear combination of r-juntas 1[σ|_S = τ] with |S| ≤ r.
- **Theorem A.** Each junta contributes one generalised Laplace term: a pinned product times a complementary minor. So Per_w costs about n^{2r} determinants, over any commutative ring and with no division.
- **Fourier form.** Over Q, δ(w) is the largest b(λ) in the Fourier support of w. This uses the Ellis–Friedgut–Pilpel junta theorem (recall). For immanants δ = b(λ), which recovers the known n^{O(b)} algorithms (Hartmann; Barvinok; Bürgisser).
- **The q-permanent.** The coefficient at q = −1 is T_k = (−1)^k Σ_σ sgn(σ) C(inv σ, k) m_σ, computable in n^{O(k)}.

### 2. The q-adic and 2-adic dials are one dial (proved)

Write t = q + 1. Then Per_q = Σ_j T_j t^j with integer T_j, and setting q = 1 gives

perm = Σ_j 2^j T_j.

So the first K coefficients determine the permanent mod 2^K.

More generally, for an algebraic integer q and a prime 𝔭 with v_𝔭(q+1) > 0, Per_q mod 𝔭^K costs n^{O(K / v_𝔭(q+1))}.
- For a root of unity q, the dial exists exactly when −q has prime-power order.
- This explains why the 2-adic dial exists for the permanent while odd p^k gives none: 1 + 1 = 2.
- It predicts new dials: Per_i mod 2^k, and Per_{ζ₆} at the prime above 3.
- It agrees with Hung–Kuo ([arXiv:2302.08083](https://arxiv.org/abs/2302.08083)).

The same Taylor argument gives the hafnian mod 2^K in n^{O(K)}, using the crossing-number q-hafnian.

### 3. Hardness along the dials

| Dial | Status |
|---|---|
| Per_q mod (q+1)^K | **⊕W[1]-hard in K (new, proved):** combine §2 with Curticapean–Xia, FOCS'15 ([arXiv:1511.02321](https://arxiv.org/abs/1511.02321)), Thm 1.3. |
| Per_q jets at q = −1, integer outputs | **#W[1]-hard in K (new, proved, audited):** bipartite #k-matching reduces with K = k² + 1, even on 0/1 matrices. inv − Σ\|σ(i)−i\| depends only on the pattern, so the footrule is divided out with a weight y^{\|i−j\|} and y = 1/q, which is a unit at q = −1. **Linear parameter:** #Hom(F → G) for 4-regular F on k vertices reduces with K = 2k + 1. Two moved points per block keep the pattern statistic within width 2k. See [PerqCountingHardness.md](PerqCountingHardness.md). |
| Per_q mod q^K (jet at q = 0 or ∞) | **FPT in K (new, proved):** a permutation with ≤ K inversions splits into blocks of size ≤ K + 1, giving O(n·K²·K!). |
| Per_q mod (q+1)^K, K = n^ε | **#P- and VNP-hard (proved).** Padding with an identity block adds no inversions. |
| Permanent mod 2^k | ⊕W[1]-hard in k, even on O(k)-apex bipartite graphs (Curticapean–Xia, known). Parity class, not #W[1]. |
| Immanants, fixed family | **Not W[1]-hard in general.** The original conjecture was wrong here: Curticapean notes that Imm(log) is FPT. |
| Immanants, shape as input | #W[1]-hard in b via hooks (proved, a routine corollary of Curticapean, STOC'21, [arXiv:2102.04340](https://arxiv.org/abs/2102.04340)). #P/VNP-hard for polynomial b (known). |

- **No single linear reduction covers all dials (proved).** For n ≥ 2j+3, the permanent mod 4 is not a 2-integral combination of immanants with b ≤ j. The 2-adic and character filtrations do not line up.
- **Hardness cancels among immanants (proved).** Σ_σ sgn σ · f(fix σ) · m_σ is in P for every f: scale the diagonal, take one determinant, and interpolate. Taking f = C(·, b) gives a combination of immanants that includes individually hard shapes, yet the sum is in P. The fixed-point count is a free one-body charge; hardness comes from cycles of length ≥ 2.
- **Permanental row blocks are FPT (proved).** A block of r consecutive permanental rows inside a determinant costs (r!)²·poly(n).

### 4. Where the "not FPT" clause fails

| Dial | Parameter | Complexity | Source |
|---|---|---|---|
| Perfect matchings on genus-g surfaces | g | 4^g Pfaffians | known |
| Planar plus δ extra edges | δ | 2^δ planar instances | proved |
| Crossing number | c | 2^c–4^c | proved |
| Excluded single-crossing minor | — | FPT | Curticapean 2014 (known) |
| Mixed discriminant with δ matrices of rank > 1 | δ | 2^δ·poly. Rotate away the rank-1 part, leaving a δ×δ mixed discriminant | proved |
| Planar Ising with field on δ sites | δ | 4^δ | plausible |
| k-apex graphs | k | n^k, #W[1]-hard | Curticapean–Xia (law holds) |
| Hadwiger number | h | #W[1]-hard; even XP is open | Curticapean–Xia |

**The matched pair.** δ extra *entries* on a planar instance are FPT, but δ extra *dense rows* (apices) are #W[1]-hard. What matters is how much each defect touches, not how many defects there are.

### 5. The corrected law

The order parameter is the free rank ρ_Γ: the number of scaled determinants (modulo the base point's symmetry group Γ) needed to write the polynomial. Its exponent log_n ρ_Γ sorts the dials:

| Kind of defect | Cost | Hardness | Status |
|---|---|---|---|
| Pinned, bounded arity a (extra entries, crossings, genus, gadgets) | 2^{aδ}·poly | FPT | proved |
| Pinned, arity about n (apices) | n^δ | #W[1]-hard | known |
| Summed over positions, one-body insertion (fixed-point counts, linear charges) | poly for every δ | in P | proved |
| Summed over positions, s-body interacting insertion (inversions, characters, 2-adic digits) | n^{O(sδ)} | #W[1]/⊕W[1]-hard; #P/VNP-hard at polynomial δ | conjecture; six confirmations (the integer Per_q jets now included), no counterexample |
| Defects that respect the continuous GL symmetry (mixed discriminants) | compress to a δ-dimensional problem | FPT | proved |

**"Interacting" is measured on the instance's own matching space.** On a genus-g surface the crossing sign form has F₂-rank 2g, which gives exactly the 4^g Pfaffians. On planar graphs it becomes one-body, which is Kasteleyn's theorem.

**Rejected order parameters:**
- local vs global (fails both ways);
- stabilizer dimension (collapses at δ = 1);
- character degree b alone (cancellation, §3).

## Open questions
1. **The q-permanent jets: tight constants and many-one reductions.** #W[1]-hardness is proved with K = 2k + 1 (linear). Open: whether the constant 2 can be lowered, a many-one reduction, hardness of the single top jet, and an end-to-end machine check of the 0/1 version.
2. **W[1]-hardness of Per_i mod 2^k and Per_{ζ₆} mod (1−ω)^K.** This would give a second fully XP-tight algebraic family.
3. **Colour constraints.** Is counting perfect matchings of a planar or bipartite graph with prescribed counts of r edge colours #W[1]-hard in r? It is n^{O(r)}. A yes would show that joint one-body charges are a second source of XP-tightness.
4. **An unconditional det-rank lower bound.** Show ρ(χ_{λ'}) ≥ n^{Ω(b)} in the "sum of Hadamard-scaled determinants" model. Every 2-way flattening has rank 1, so any proof must use genuinely multi-way structure.
5. **The rank-r permanent** (Barvinok, n^{O(r)}): is it W[1]-hard in r? It is not a defect from det, so the law says nothing.
6. **Tighter exponents.** Improve the general n^{4k} to Björklund–Husfeldt–Lyckberg's n^{k+O(1)}, using that inversion conditions depend only on the relative order of pinned images.

## Related
- [ComplexityPhaseDiagrams](../ComplexityPhaseDiagrams/README.md), where the law was first proposed as a "distance from the determinant".
