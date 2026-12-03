# Unified upper bound for the defect-order law

Informal mathematics only. Status tags: PROVED / PLAUSIBLE / KILLED / KNOWN / OPEN; (recall) = cited from memory, not re-checked.

## 0. Summary

One definition and one two-line theorem cover all three dials and several new ones.

- **Generalised matrix function.** For w: S_n → R (R a commutative ring), Per_w(X) = Σ_σ w(σ) m_σ, where m_σ = Π_i x_{iσ(i)}. Examples: det is w = sgn; perm is w = 1; Imm_λ is w = χ_λ; Per_q is w = q^{inv}.
- **Defect.** δ_R(w) is the least r such that sgn·w is an R-linear combination of *r-juntas* 1[σ|_S = τ] with |S| ≤ r. Here S is a set of rows and τ: S → [n] is injective. So det has defect 0, and each defect is one row whose image must be "pinned".
- **Theorem A (PROVED).** If sgn·w = Σ_{(S,τ)} c_{S,τ} 1[σ|_S=τ] is given as N explicit terms with |S| ≤ r, then Per_w(X) can be computed with N·O(n^4) ring operations, and N ≤ (r+1)·n^{2r}. So Per_w is computable in time n^{2δ+O(1)}.
- **Sharper invariant (det-rank).** ρ_R(w) is the least M such that sgn·w = Σ_{t≤M} c_t Π_i d^{(t)}_{iσ(i)}. Then Per_w(X) = Σ_t c_t det(X∘D_t). A junta is a 0/1 product weight, so ρ ≤ N ≤ n^{2δ}. This one invariant also covers the FPT examples (§6).

## 1. Theorem A and its proof (PROVED)

**Generalised Laplace expansion.** Let S = {s_1<…<s_r} and let τ be injective with C = τ(S). Then

  Σ_{σ ⊇ τ} sgn(σ) m_σ = ε(S,τ) · Π_{i∈S} x_{iτ(i)} · det X[[n]∖S, [n]∖C],

where ε(S,τ) = (−1)^{Σs_i + Σc} · sgn(π_τ), and π_τ ∈ S_r is the pattern of τ (rank of s_i ↦ rank of τ(s_i)). This is standard cofactor expansion, valid over any commutative ring.

**Proof of Theorem A.** Σ_σ w(σ) m_σ = Σ_σ sgn(σ)·(sgn·w)(σ)·m_σ, since sgn² = 1. Substitute the junta expansion and swap the sums; each term is one generalised Laplace term. Determinants over a ring use a division-free algorithm (Berkowitz, O(n^4)). ∎

**Fourier form over a field of characteristic 0** (KNOWN ingredient, Ellis–Friedgut–Pilpel 2011 (recall)). The span of the r-juntas on S_n is ⊕_{λ_1 ≥ n−r} U_λ, a sum of two-sided isotypic components. Multiplying by sgn transposes λ. Therefore

  δ_Q(w) = max { b(λ) : ŵ(λ) ≠ 0 },  where b(λ) = n − λ'_1 = boxes outside the first column.

So "defect = boxes outside the first column" is not specific to immanants. It is the general definition, read in Fourier space.

## 2. Dial 1: immanants (PROVED that it fits; the algorithm is KNOWN)

- δ_Q(χ_λ) = b(λ) exactly, since χ_λ ∈ U_λ.
- **Explicit expansion.** χ_λ·sgn = χ_{λ'}. Jacobi–Trudi (h-version) gives χ_{λ'} = Σ_{π∈S_ℓ} sgn(π)·Ind_{S_{μ(π)}}^{S_n} 1, where ℓ = λ_1 ≤ b+1 and μ(π)_i = λ'_i − i + π(i).
- **Junta form of each term.** Ind_{S_μ}1(σ) = #{ordered set partitions (B_1,…,B_ℓ) with |B_i| = μ_i and σ(B_i) = B_i}.
- The indicator for one partition depends only on σ restricted to B_1^c. Its size is n − μ_1 ≤ n − (λ'_1 − 1 + 1) = b.
- **Term count.** ℓ! ≤ (b+1)^{b+1} ≤ n^{b+1} choices of π, and n^{O(b)} partitions and images, so N = n^{O(b)}.
- This recovers Hartmann / Barvinok / Bürgisser's n^{O(b)} (KNOWN, recall).

## 3. Dial 2: Per_q mod (q+1)^K. Brief's sketch verified: PROVED, n^{4K+O(1)}

Put t = q+1. Then q^{inv} = (t−1)^{inv} = Σ_j C(inv,j) t^j (−1)^{inv−j}, so

  **T_j = (−1)^j Σ_σ sgn(σ) C(inv σ, j) m_σ**   (the original conjecture's ± is (−1)^j).

Over R = Z[t]/(t^K), sgn·q^{inv} = (1−t)^{inv} ≡ Σ_{j<K} (−t)^j C(inv σ, j).

- **Junta form.** C(inv σ, j) = Σ_{P} Π_{(a<b)∈P} [σ(a) > σ(b)], summing over j-sets P of position pairs.
- **Pinning.** Each product depends only on σ|_{V(P)}, and |V(P)| ≤ 2j. Write it as Σ_{τ on V(P) inverting P} 1[σ|_{V(P)} = τ].
- Hence δ_R(q^{inv}) ≤ 2(K−1), and Theorem A gives Per_q mod (q+1)^K in time ≤ K·C(C(n,2),K)·n^{2K}·n^4 = n^{4K+O(1)}.
- **Grouping by S = V(P)** gives the same exponent. The coefficient of 1[σ|_S = τ] is Σ_j (−t)^j #{j-edge sets of the inversion graph of τ that cover S}. This takes 2^{O(K)} by inclusion–exclusion over T ⊆ S: Σ_T (−1)^{|S∖T|} C(e_τ(T), j).

**Checks.**
- n = 2: Per_q = x11x22 + q·x12x21, so T_1 = x12x21. The formula gives −Σ sgn·inv·m = −(−x12x21). ✓
- The sign factor ε(S,τ) is independent of the completion. ✓
- No division is used, so the proof holds in any characteristic. ✓

**Hardness threshold sharpened (PROVED).** The original conjecture used K = C(n,2)+1. In fact K = ⌈log₂ n!⌉+1 = O(n log n) already gives the 0/1 permanent exactly, via §4. Padding with an identity block then shows the problem is #P-hard at K = N^ε for every ε > 0.

## 4. Dial 3 is dial 2 at q = 1 (PROVED; probably folklore)

perm = Per_q at q = 1, which is t = 2. Hence

  **perm(X) = Σ_j 2^j T_j(X),  so perm mod 2^k = Σ_{j<k} 2^j T_j mod 2^k.**

perm mod 2^k therefore needs only T_0,…,T_{k−1}, and costs n^{4k+O(1)}.

- The same statement in the defect language: δ_{Z/2^k}(1) = deg(sgn over Z/2^k) ≤ 2(k−1), because sgn = (1−2)^{inv} ≡ Σ_{j<k} (−2)^j C(inv,j).
- Mod 4 the degree is exactly 2 for n ≥ 3. Proof: a degree-1 representation of the parity would need c_{ay}+c_{bx}+c_{ax}+c_{by} ≡ 1 for all row pairs and column pairs. Adding the conditions for column pairs (x,y) and (y,z) yields the (x,z) condition ≡ 0. Contradiction.
- Our exponent 4k matches Valiant 1979's O(n^{4k−3}) (recall).
- The original conjecture's Björklund–Husfeldt–Lyckberg n^{k+O(1)} (recall, not verified) is a better exponent. The junta route loses a factor of about 4 in the exponent; see OPEN-2.

## 5. New dials covered by the same proof

**(a) q-hafnian (PROVED).** The theorem transfers to any base with a Laplace expansion. Pfaffians have one: fixing partners on a vertex set U leaves Pf(A[V∖U]).

- Put vertices 1..2n on a circle. Then sgn(M) = (−1)^{cr(M)}, where cr(M) counts crossing edge pairs. Checked for n = 2: {12,34} gives +, {13,24} gives −, {14,23} gives +.
- Haf_q(A) = Σ_M q^{cr M} Π_{e∈M} a_e equals Pf at q = −1 and Haf at q = 1.
- **Sign factor.** For fixed edges F and any completion M', the parity of cr(F, M') equals the parity of the number of free vertices inside the arcs of F. This depends only on F, so the Laplace sign is completion-independent.
- C(cr, j) pins ≤ 2j edges, i.e. ≤ 4j vertices. So Haf_q mod (q+1)^K and **hafnian mod 2^k** both take n^{O(k)}. This is plausibly KNOWN for the hafnian (Björklund et al., recall), but here it comes from the same one-line proof.

**(b) Expansion at q = 0 (PROVED, XP).** Per_q mod q^K = Σ_{inv σ < K} m_σ. A permutation with j inversions moves ≤ 2j points, so direct enumeration takes n^{O(K)}. Here the base point is the diagonal (trivial) rather than det. It is in fact **FPT** in K, in O(n·K²·K!): see [PerqCountingHardness.md](PerqCountingHardness.md), Lemma A.

**(c) Partial-permanent ("δ permanental rows") (PROVED).** Take w(σ) = sgn(σ)·g(σ|_D) with |D| = δ. This has defect ≤ δ by definition, so it runs in n^{O(δ)}.

**(d) Not covered: the rank-r permanent (Barvinok).** Here the defect sits in the matrix, not in the weight, and w = 1 has unbounded defect. This needs a separate, "dual" theorem. OPEN.

## 6. The refinement that predicts FPT versus XP: det-rank (PROVED as an upper bound; its lower-bound role is OPEN)

Theorem A′: Per_w(X) = Σ_t c_t det(X∘D_t), with M = ρ(w) terms. Pfaffian version: Σ_t c_t Pf(A∘D_t).

- **Junta defect r** gives ρ ≤ n^{2r}, the XP side.
- **δ extra (non-Pfaffian) edges** on a Pfaffian-oriented bipartite or planar base give ρ ≤ 2^δ. Sum over which extra edges are used; the minors stay Pfaffian when vertices are deleted from a planar graph. This is FPT, although the defect is "local".
- **Genus g:** 4^g signings (Galluccio–Loebl, Tesler, recall) give ρ_Pf ≤ 4^g, also FPT.

So locality alone does not separate the cases. The separating quantity is how many *distinct pinned images* the defect forces. An edge defect pins a row to one known column: 1 choice. A junta or character defect sums over all n images: n choices.

**Corrected statement (PLAUSIBLE).** A dial is FPT iff ρ(w_δ) ≤ f(δ)·poly(n), and XP-tight iff ρ(w_δ) = n^{Θ(δ)}.

The "if" directions are Theorem A′. The "only if" direction is false as a literal statement about all algorithms, since there could be non-det-based algorithms. As a model statement it ties the law to a tensor-rank-type invariant:

- sgn restricted to permutation coordinates of the det tensor, with all other coordinates free.
- ρ(1) is superpolynomial ⇔ the permanent has no poly-size "sum of Hadamard-scaled determinants".
- ρ(1) ≥ 2 for n ≥ 3 by Pólya's theorem (KNOWN).
- Every 2-way flattening has rank 1, because the defined entries form a block-diagonal of rank-one blocks. So any lower bound must be genuinely multi-way.

## 7. Kill-first audit

| Candidate kill | Result |
|---|---|
| Brief's T_k formula wrong sign/coefficient | Not killed. Sign is (−1)^k; otherwise correct. |
| Laplace sign depends on the completion | Not killed. ε(S,τ) depends only on S and τ. |
| Defect small but problem hard (counterexample to Theorem A) | Impossible given an explicit expansion. **Gap:** with only oracle access to w, extracting the expansion may be hard (OPEN-1). |
| Law "n^{Θ(δ)}" universal | KILLED as stated: extra edges and genus are FPT. The corrected invariant is det-rank (§6, also the dial survey/the order-parameter note territory). |
| Exponent tight | Not established. Junta route gives 4k; BHL (recall) gives k+O(1) for perm mod 2^k. |

## 8. Verdicts

- Brief's Per_q mod (q+1)^K algorithm: **PROVED** (sign (−1)^k), n^{4K+O(1)}, any characteristic.
- Theorem A (unified n^{O(δ)} via sign-twisted junta degree): **PROVED**.
- δ_Q(w) = max b(λ) over supp ŵ: **PROVED** given EFP (KNOWN, recall). Immanants: δ = b exactly.
- perm mod 2^k = Σ_{j<k} 2^j T_j, so dial 3 ⊂ dial 2: **PROVED** (probably folklore). Exponent 4k matches Valiant (recall).
- #P-hardness of Per_q mod (q+1)^K already at K = O(n log n), and at N^ε by padding: **PROVED**.
- q-hafnian / hafnian mod 2^k in n^{O(k)}: **PROVED** here; prior art plausible (recall).
- Det-rank ρ as the FPT/XP invariant: upper bounds **PROVED**; "XP-tight ⇔ ρ = n^{Θ(δ)}" **PLAUSIBLE/OPEN**.
- Rank-r permanent fitting Theorem A: **OPEN** (does not fit; it needs a matrix-side defect).

## 9. Open threads

- **OPEN-1.** Oracle version: if sgn·w ∈ V_r is given only by evaluation, can Per_w still be computed in n^{O(r)}? A natural interpolation set to test is the permutations moving ≤ 2r points.
- **OPEN-2.** Tight exponent. Can the n choices of τ(S) be collapsed by a dynamic program over relative order? Inversion conditions only see the order pattern of τ. The target is BHL's n^{k+O(1)}.
- **OPEN-3 (best next thread).** Lower bounds on det-rank ρ(χ_{λ'}) of the form n^{Ω(b)} in the Hadamard-scaled-det model. This is an unconditional, model-restricted counterpart of Curticapean's W[1]-hardness, and it would be the actual "order parameter".
