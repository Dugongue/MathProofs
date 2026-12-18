# Rank, cactus rank and border rank on Boolean sections

## Headline

On Boolean symmetric slice spaces with the minimal threshold, complex tensor rank and cactus rank coincide, and deciding them is NP-complete. This class contains every instance of the complex border-rank reduction in the repository note GeometryForecasts. On the same class, border rank is NP-hard but differs from both: an explicit 5×5×8 integer tensor with symmetric slices has border rank 8, rank and cactus rank 9, and exactly 8 rank-one points in its slice span, all reduced (Theorems 3 and 4). The new Kronecker paper's own question (a) was already settled by Ikenmeyer, Mulmuley and Walter. What our reduction gives there is a degree barrier (Theorems 1 and 2): every polynomial or representation-theoretic obstruction that certifies a no-instance has degree greater than r, which is about 29m² to 32m² for a graph with m vertices, while the ideal-theoretic test in the repository note GeometryForecasts already works in degree 2m+3.


## Results

| # | Statement | Status |
|---|---|---|
| 0 | NP-hardness of Kronecker positivity (unary, hence binary) is already known; our border-rank reduction does not reprove it | PROVED (literature status) |
| 1 | For d ≤ r, the triple (λ,μ,ν) of size d occurs in C[σ_r] if and only if g(λ,μ,ν)>0. The same holds whenever some product of two of the lengths is at most r. So occurrence in the coordinate ring of the unit-tensor orbit closure is NP-hard. In degree r the non-occurring triples have Slonim's density exp(−(c_D+o(1))√r) | PROVED |
| 2 | Degree barrier for the NP-hard border-rank family: every separating polynomial and every occurrence or multiplicity obstruction has degree ≥ r+1 = 32m²+4m+3−6e(G). Every obstruction type also has all pairwise length products > r | PROVED |
| 3 | Explicit wild Boolean section: border rank 8 < rank 9 = cactus rank, with exactly 8 reduced rank-one points in the slice span | PROVED |
| 4 | On Boolean sections with threshold equal to the flattening rank, rank = cactus rank, and the decision problem is NP-complete. "At least r Boolean points" is also NP-complete. Border rank lies strictly between the two and is NP-hard | PROVED |
| 5 | Whether border rank on Boolean sections is in NP, and whether it equals the point-count predicate | OPEN |

Throughout, A,B,C are complex vector spaces with dim A=a, dim B=b, dim C=c, G=GL(A)×GL(B)×GL(C), V=A⊗B⊗C, and σ_r⊆V is the Zariski closure of the set of tensors of rank at most r. For partitions λ,μ,ν of d, g(λ,μ,ν) is the Kronecker coefficient and ℓ(λ) the number of parts. A triple (λ,μ,ν) *occurs* in C[X]_d, for a closed G-stable cone X⊆V, if the (S_λA*⊗S_μB*⊗S_νC*)-isotypic component of Sym^d V* does not vanish identically on X. Its *multiplicity* in C[X]_d is the multiplicity of that irreducible in C[X]_d = Sym^d V*/I(X)_d.

Standard input (Schur–Weyl and Cauchy): as a G-module, Sym^d(A*⊗B*⊗C*) ≅ ⊕ (S_λA*⊗S_μB*⊗S_νC*)^{⊕ g(λ,μ,ν)}, where the sum runs over triples with ℓ(λ)≤a, ℓ(μ)≤b, ℓ(ν)≤c. See Landsberg, *Tensors: Geometry and Applications*, §6.5, or Bürgisser–Ikenmeyer, "Geometric complexity theory and tensor rank" (STOC 2011). So occurrence in C[V]_d is exactly g>0 under these length bounds.

---

### 0. Status of target (a)

**Statement.** Deciding g(λ,μ,ν)>0 is NP-hard under polynomial-time many-one reductions when the partitions are given in unary, and hence also when they are given in binary.

**Proof/citation.** The unary statement is Ikenmeyer, Mulmuley and Walter, "On vanishing of Kronecker coefficients" (Comput. Complexity 2017, arXiv 1507.02955). It is their Theorem 3.8 in the numbering Slonim cites; in the arXiv source it is the theorem labelled tkronnp2. They reduce from 3-dimensional matching through simplex-like triples, for which g equals a count of 3-dimensional binary contingency tables. A unary instance is converted to binary in polynomial time, which gives the binary claim. Slonim, "The exponential rate of vanishing for Kronecker coefficients" (Hexagon 2612.03886, §1.3), restates this and observes that hardness persists outside the six Dvir-type tests.

**What our reduction does and does not give.** The border-rank reduction in the repository note GeometryForecasts (Border.md) separates yes from no instances through the *number of rank-one points* in a slice space. Theorem 2 shows that this difference is invisible to every polynomial of degree ≤ r, and therefore to every Kronecker-type multiplicity in those degrees. Adapting the reduction cannot therefore yield a hardness statement for Kronecker positivity in degrees ≤ r. Theorem 1 gives the reverse transfer, from Kronecker positivity to the GCT occurrence problem. Membership of Kronecker positivity in NP remains open. Ikenmeyer, Mulmuley and Walter note that membership in the Kronecker polytope, the asymptotic version, is in NP∩coNP for unary input (Bürgisser–Christandl–Mulmuley–Walter).

---

### Theorem 1 (low-degree occurrence in σ_r is Kronecker positivity). PROVED

**Lemma 1.1 (no equations of degree ≤ r).** I(σ_r)_d = 0 for 1 ≤ d ≤ r.

*Proof.* Let f∈Sym^dV* vanish on σ_r with d ≤ r, and let F be its full polarization, the symmetric d-linear form with F(x,…,x)=f(x). For rank-one tensors x_1,…,x_d and t∈C^d, the tensor Σt_ix_i has rank ≤ d ≤ r, so f(Σt_ix_i)=0 identically in t. The coefficient of t_1⋯t_d is d!·F(x_1,…,x_d), which therefore vanishes. Rank-one tensors span V and F is multilinear, so F=0 and f=0. ∎

**Lemma 1.2 (inheritance).** Let X⊆V be a closed G-stable cone, and let (λ,μ,ν) be a triple of size d with p=ℓ(λ)≤a, q=ℓ(μ)≤b, s=ℓ(ν)≤c. Let A'⊆A, B'⊆B, C'⊆C be the spans of the first p, q, s basis vectors. Then the restriction of the space of highest weight vectors of type (λ,μ,ν) in Sym^dV* to X is injective into functions on X∩(A'⊗B'⊗C'). In particular:
- the type occurs in C[X] iff it occurs in C[X∩(A'⊗B'⊗C')];
- its multiplicity in C[X] equals its multiplicity in C[X∩(A'⊗B'⊗C')] as a GL(A')×GL(B')×GL(C')-variety.

*Proof.* Use the Borel subgroups that stabilise the flags of initial segments of the dual bases. A highest weight vector f of type (λ,μ,ν) is a polynomial in the coordinates x_{ijk} in which the first index i occurs, counted over each monomial, exactly λ_i times, and similarly for the other two indices. Hence f involves only coordinates with i≤p, j≤q, k≤s. So f(x)=f(πx), where π=π_A⊗π_B⊗π_C is the coordinate projection onto A'⊗B'⊗C'. Since X is closed and G-stable it is stable under End(A)×End(B)×End(C), the closure of G, so πX⊆X∩(A'⊗B'⊗C'). If f≢0 on X, pick x∈X with f(x)≠0; then πx∈X∩(A'⊗B'⊗C') and f(πx)≠0. An isotypic component vanishes on X iff all its highest weight vectors vanish, because it is spanned by G-translates of them and X is G-stable. This gives both bullets; the identification of the hwv spaces for the smaller group is the same computation. ∎

**Theorem 1.** Let (λ,μ,ν) have size d with ℓ(λ)≤a, ℓ(μ)≤b, ℓ(ν)≤c. Suppose that d≤r, or that min(ℓ(λ)ℓ(μ), ℓ(λ)ℓ(ν), ℓ(μ)ℓ(ν)) ≤ r. Then the multiplicity of (λ,μ,ν) in C[σ_r]_d equals g(λ,μ,ν). In particular it occurs iff g(λ,μ,ν)>0. Consequently:

1. (Hardness.) Given (λ,μ,ν) in unary and r, a, b, c, deciding whether (λ,μ,ν) occurs in C[σ_r(a,b,c)] is NP-hard. It remains NP-hard for a=b=c=r=d, where σ_r is the orbit closure of the unit tensor ⟨r⟩=Σ_{i≤r}e_i⊗e_i⊗e_i. Its complement, recognising a candidate occurrence obstruction against border rank ≤ r, is coNP-hard.
2. (Density.) Fix a,b,c≥r and take three independent uniform partitions of d=r. The probability that the triple fails to occur in C[σ_r]_r is exp(−(c_D+o(1))√r), where c_D=1.17877… is Slonim's constant (2612.03886, Theorem 1.1). Dvir's inequality λ_1>|μ∩ν| certifies non-occurrence in polynomial time on a subset with the same exponential rate (Theorem 1.2 and eq. (1.4) there).

*Proof.* If d≤r, Lemma 1.1 gives C[σ_r]_d=Sym^dV*, whose multiplicities are g. Otherwise, with p,q,s the lengths, every tensor in C^p⊗C^q⊗C^s has rank ≤ min(pq,ps,qs), since a tensor is a sum of its slices in any one mode and a p×q matrix has rank ≤ min(p,q). So the hypothesis gives A'⊗B'⊗C'⊆σ_r, and Lemma 1.2 transfers the multiplicity to C[A'⊗B'⊗C'], which is g.

For item 1, map a unary Kronecker instance (λ,μ,ν)⊢d to (λ,μ,ν; r=a=b=c=d); this is legitimate since every length is ≤ d. Then apply Section 0. The identification σ_r(r,r,r)=closure of G·⟨r⟩ is standard. Tensors of rank ≤ r in C^r⊗C^r⊗C^r are exactly (α,β,γ)·⟨r⟩ for (α,β,γ)∈End(C^r)^3, which lies in the closure of G·⟨r⟩. Conversely G·⟨r⟩ consists of rank-r tensors.

For item 2, the length bounds are vacuous because every partition of r has at most r parts. Theorem 1 then says that non-occurrence is exactly g=0, and Slonim's Theorems 1.1 and 1.2 apply verbatim. ∎

---

### Theorem 2 (degree barrier for the NP-hard border-rank family). PROVED

**Setting.** We use the reduction in the repository note GeometryForecasts (Border.md, Theorem and §§1–3). It takes a graph G with m vertices and e edges and builds a compatibility graph with a=8m+2 symbols in k=2m+1 parts. Its output is an integer tensor T∈C^{n}⊗C^{n}⊗C^{r}, with n=a+1=8m+3, symmetric slices, and threshold r equal to the third flattening rank. If G is 3-colourable then T has rank r; otherwise T∉σ_r.

**Lemma 2.1.** The compatibility graph has |E| = 32m²−2m−6e edges, so r = |E|+a−k+1 = 32m²+4m+2−6e ≥ 29m²+7m+2.

*Proof.* Within one copy, two distinct vertex parts give 16 symbol pairs, minus the 3 equal-colour pairs when the vertices are adjacent in G. That is 16·C(m,2)−3e per copy. The copies are completely joined, contributing (4m)²=16m² edges. Each selector is adjacent to the 8m symbols except the m dummies of its own copy, contributing 2·7m. The selectors are not adjacent to each other. Summing gives 16m(m−1)−6e+16m²+14m = 32m²−2m−6e. The bound uses e ≤ m(m−1)/2. ∎

**Theorem 2.** Let G be a no-instance and T the resulting tensor.
1. Every polynomial f with f|_{σ_r}=0 and f(T)≠0 has degree ≥ r+1 ≥ 29m²+7m+3.
2. Let (λ,μ,ν) be an occurrence obstruction (it occurs in C[closure(G·T)] but not in C[σ_r]) or a multiplicity obstruction (its multiplicity in C[closure(G·T)] exceeds that in C[σ_r]). Then |λ| ≥ r+1, g(λ,μ,ν)>0, ℓ(λ),ℓ(μ) ≤ 8m+3, and each of the products ℓ(λ)ℓ(μ), ℓ(λ)ℓ(ν), ℓ(μ)ℓ(ν) exceeds r. In particular ℓ(λ), ℓ(μ), ℓ(ν) > r/(8m+3) > 3.6m. In addition λ_1 ≤ |μ∩ν|, together with the five permuted and conjugated forms of Dvir's bound.

*Proof.* Part 1 is Lemma 1.1. For part 2, the multiplicity in C[closure(G·T)]_d is at most the multiplicity in Sym^dV*, which is g. Under the conditions of Theorem 1 that is also the multiplicity in C[σ_r], so no obstruction of either kind can satisfy those conditions. The lengths satisfy ℓ(λ),ℓ(μ) ≤ n because the first two factors have dimension n. Dvir's bound is Clausen–Meier/Dvir (Slonim, eq. (1.1)) applied to g>0. ∎

**Comparison.** The repository note GeometryForecasts (Cactus.md, last section) shows that the same no-instances fail a Hilbert-function test of the slice space in degree k+2=2m+3. That test is a rank condition on a matrix of degree-(2m+3) multiples. It is not a polynomial in the entries of T of degree 2m+3, so there is no contradiction with part 1. Representation-theoretic certificates of the no-instances must therefore live in degree Θ(m²), which is quadratically above the degree of the ideal-theoretic certificate.

---

### Boolean sections

Fix N≥1 and index symmetric matrices by {0,1,…,N}. Let

L_N = { M symmetric : M_{0j} = M_{jj} for 1≤j≤N }.

A *Boolean section* is an integer tensor T∈C^{N+1}⊗C^{N+1}⊗C^{r} whose third slices are linearly independent and span a subspace W⊆L_N, so r=dim W. Whether an input is a Boolean section can be checked in polynomial time by rational linear algebra. Every instance of the reduction in Border.md is a Boolean section: there M_{0i}=M_{i0}=M_{ii}=u_i, and the threshold is r=dim W.

**Lemma B (rank-one points).** Every nonzero matrix of rank one in L_N is a nonzero scalar multiple of z z^T with z=(1,x), x∈{0,1}^N. At each such point the scheme P(L_N)∩Σ has zero tangent space, where Σ is the variety of rank-one (not necessarily symmetric) (N+1)×(N+1) matrices. So every intersection P(W)∩Σ is a finite reduced set of Boolean points.

*Proof.* A symmetric rank-one matrix is s·zz^T. M_{jj}=M_{0j} gives z_j²=z_0z_j. If z_0=0 then z=0, so normalise z_0=1, which gives z_j∈{0,1}. The tangent claim is the computation in Border.md §3: in the chart M_{00}=1, Σ is parametrised by x_iy_j with x_0=y_0=1, symmetry forces x=y, and x_i²=x_i has derivative 2x_i−1≠0 at 0 and 1. Rank-one matrices in W⊆L_N are symmetric because W is. ∎

**Lemma C (collision).** If a Boolean section has border rank ≤ r, then P(W) contains at least r distinct Boolean points.

*Proof.* This is Border.md §3, or Characteristic.md §1, applied verbatim. That argument uses only that every point of P(W)∩Σ has zero tangent space, which holds by Lemma B. ∎

---

### Theorem 3 (a wild Boolean section). PROVED

Take N=4 and index matrices by 0,…,4. For x∈{0,1}³ put z_x=(1,x_1,x_2,x_3,0) and p_x=z_xz_x^T. Put D=E_{14}+E_{41}, and

W = span{p_x : x∈{0,1}³} + C·D ⊆ L_4.

Let T∈Z^{5}⊗Z^{5}⊗Z^{8} have as third slices the seven p_x with x≠0, together with D.

**Theorem 3.** (i) dim W=8 and T is a Boolean section with r=8. (ii) P(W)∩Σ consists of exactly the 8 points p_x, all reduced, and they span a 7-dimensional subspace. (iii) The border rank of T is 8. (iv) The rank of T is 9, and so is its cactus rank.

*Proof.* (i) D∈L_4, because D_{44}=D_{04}=0 and D_{jj}=D_{0j}=0 for j≤3. Each p_x∈L_4 because z_j²=z_j. The p_x are the moment matrices of the cube: their entries are 1, the x_j, and the products x_ix_j. The seven functions 1, x_1, x_2, x_3, x_1x_2, x_1x_3, x_2x_3 are linearly independent on {0,1}³, so span{p_x} is 7-dimensional. It is all of L_4 restricted to indices 0..3. The unique linear relation is

Σ_x (−1)^{|x|} p_x = 0, (∗)

because (−1)^{|x|} is orthogonal on the cube to every multilinear monomial of degree ≤ 2. Every coefficient in (∗) is nonzero, so any 7 of the p_x form a basis of their span. D has nonzero entries outside indices 0..3, so dim W=8, and the slices of T form a basis of W.

(ii) Every M∈W has M_{04}=M_{44}=0. For a Boolean point zz^T∈W this gives z_4=0, so zz^T is one of the p_x. All eight lie in W, and they are reduced by Lemma B.

(iii) For ε≠0 put Q_ε=(e_0+εe_4)(e_0+εe_4)^T and R_ε=(e_0+e_1+εe_4)(e_0+e_1+εe_4)^T. In (∗), p_0 has sign + and p_{e_1} has sign −. Expanding,

Q_ε − p_0 − (R_ε − p_{e_1}) = ε(e_0e_4^T+e_4e_0^T) + ε²E_{44} − ε((e_0+e_1)e_4^T + e_4(e_0+e_1)^T) − ε²E_{44} = −εD.

Replace p_0 by Q_ε and p_{e_1} by R_ε in (∗). This shows that D lies in W_ε := span{p_x (x∉{0,e_1}), Q_ε, R_ε}, a span of 8 rank-one matrices. Let T_ε have slices p_x (x∉{0,e_1}), R_ε and D, all of which lie in W_ε. Then rank T_ε ≤ 8 and T_ε→T as ε→0, so the border rank of T is ≤ 8. It is ≥ 8 by the third flattening.

(iv) Suppose T=Σ_{j=1}^{8}u_j⊗v_j⊗w_j. The slices of T lie in span{u_jv_j^T}, which has dimension ≤ 8 and contains W. So the two spaces are equal, and each u_jv_j^T is a rank-one element of W. By (ii) these span only 7 dimensions, a contradiction. Hence rank ≥ 9. The rank is exactly 9, since W = span{p_x} + C·D and D=E_{14}+E_{41} has rank 2.

For cactus rank, suppose T lies in the linear span of a finite subscheme Z of the three-factor Segre variety of length ≤ 8. The argument in the repository note GeometryForecasts (Cactus.md, proof of the Lemma) shows three things: the length is exactly 8; the restriction S*→H^0(Z,L) is onto with kernel W^⊥, where S=C^5⊗C^5 and L is the pulled-back hyperplane bundle; and Z→P(S) factors through Σ. A map of a finite scheme whose linear forms surject onto H^0(Z,L) is a closed embedding, because sections separate points and tangent vectors. So its image Z' is a length-8 subscheme of Σ whose linear span is P(W). Therefore Z'⊆P(W)∩Σ, which by (ii) is reduced and spans only a 6-dimensional projective space, a contradiction. So the cactus rank is ≥ 9, and it is ≤ rank = 9. ∎

*Remark.* T is wild in the sense of Buczyńska–Buczyński: its border rank is smaller than its cactus rank, so it is not in the span of any limit scheme. What is unusual is that the rank-one locus of the slice span is finite and reduced, with exactly r points. That is the best case for the point-counting method of Border.md, and the method still cannot decide rank versus border rank here.

---

### Theorem 4 (NP-completeness on Boolean sections). PROVED

Consider the following three predicates of a Boolean section T with r=dim W.
- RANK: rank T ≤ r over C. This is equivalent to rank ≤ r over Q, and to cactus rank ≤ r.
- BRANK: border rank of T ≤ r over C.
- POINTS: P(W) contains at least r distinct Boolean points.

**Theorem 4.** (i) RANK ⇒ BRANK ⇒ POINTS. (ii) RANK and POINTS are NP-complete. BRANK is NP-hard. (iii) BRANK does not imply RANK: the tensor of Theorem 3 satisfies BRANK but not RANK. (iv) For a Boolean section with threshold r, the rank over C, the rank over Q and the cactus rank are all ≤ r simultaneously or not at all.

*Proof.* (iv) Rank ≤ r implies cactus rank ≤ r, since a set of reduced points is a scheme. Suppose the cactus rank is ≤ r. The argument of Theorem 3(iv) gives a length-r subscheme Z'⊆P(W)∩Σ spanning P(W). By Lemma B, Z' is r reduced Boolean points, and they span W. Boolean points are rational, so W has a basis of rational rank-one matrices. Expanding the slices in this basis gives a rational decomposition of length r. Rational rank ≤ r trivially implies complex rank ≤ r.

(i) RANK ⇒ BRANK is trivial, and BRANK ⇒ POINTS is Lemma C.

(ii) *Membership.* A certificate for RANK is a list of r vectors x∈{0,1}^N. The verifier checks that each z_xz_x^T∈W and that the list is linearly independent, both by rational Gaussian elimination in polynomial time. Correctness: if rank ≤ r, the r rank-one matrices of a decomposition lie in W and span it (as in Theorem 3(iv)), and by Lemma B they are Boolean. Conversely, r independent Boolean points in W span it. A certificate for POINTS is a list of r distinct x with z_xz_x^T∈W.

*Hardness.* The reduction in Border.md outputs Boolean sections with threshold r=dim W. On yes-instances, W is spanned by Boolean points (edges and k-cliques), so RANK holds and hence BRANK and POINTS do too. On no-instances, Border.md §2 classifies all rank-one points of P(W): exactly |E|<r points, the edges. So POINTS fails, and hence BRANK and RANK fail. Each predicate therefore agrees with 3-colourability on the image of the reduction, which gives NP-hardness of all three. This uses only Border.md §§1–2 and the classification of rank-one points; the limiting argument in §3 is replaced by Lemma C, which is the same argument.

(iii) is Theorem 3. ∎

**What this says about target (b).** On the natural class that contains every hard instance, the natural NP certificate characterises rank, and rank equals cactus rank. Border rank lies strictly between two NP-complete predicates. So for this class, NP membership of border rank reduces to deciding which non-spanning configurations of at least r Boolean points in W are limits of bases, as in Theorem 3. The first-order part of that question is linear algebra in the tangent spaces T_{p}Σ, as in the proof of Theorem 3(iii), but higher-order degenerations are not controlled.

---

## What is new relative to the sources

- 0: nothing new; it records that IMW 2017 already proves (a) in unary and binary, and explains why our reduction cannot reprove it in degrees ≤ r.
- 1: the transfer of IMW hardness and of Slonim's exponential rate to occurrence in the unit-tensor orbit closure. The two lemmas are classical (no low-degree equations; inheritance). The combination with Slonim 2612.03886 is new.
- 2: a quantitative degree barrier (≥ 29m²) for representation-theoretic certificates on our NP-hard family, against the degree-(2m+3) ideal test in Cactus.md.
- 3: an explicit integer wild tensor with symmetric slices, minimal border rank and a finite reduced rank-one locus of exactly r points. Neither Border.md nor Cactus.md has this; it shows that their point count does not determine border rank.
- 4: NP-completeness of complex (and rational) tensor rank and of cactus rank on Boolean sections with minimal threshold, and strict separation of border rank from both. Border.md proved NP-hardness only and left membership open.

## Enumeration-only data

The program checks.cpp (g++ -O2 -std=c++17, under one second) verifies by modular Gaussian elimination:
- the 8 cube matrices have rank 7, (∗) holds, and dim W=8;
- exactly 8 of the 16 Boolean points of L_4 lie in W;
- the identity Q_ε−p_0−(R_ε−p_{e_1})=−εD holds for ε=1,…,5, and the eight rank-one matrices of T_ε span an 8-dimensional space containing D;
- |E|=32m²−2m−6e and r=32m²+4m+2−6e for 20 random graphs for each m≤6, by building the compatibility graph directly.

## Open questions

1. Is BRANK on Boolean sections (threshold r=dim W) in NP? Equivalently, is there a combinatorial characterisation of the configurations of distinct Boolean points p_1,…,p_t∈W (t≥r) for which W is a limit of spans of r rank-one matrices?
2. Does POINTS imply BRANK on Boolean sections? A counterexample would need t≥r Boolean points in W with no admissible degeneration. A linear dependency among Boolean moment matrices is a nonzero function on the cube orthogonal to all polynomials of degree ≤ 2. Such a function has support at least 2³=8 (a standard fact, not reproved here), so any counterexample has r≥8.
3. For the no-instances of Theorem 2, does any occurrence obstruction (λ,μ,ν) against σ_r exist at all? Theorem 2 forces |λ|>r and all lengths >3.6m.
4. Is Kronecker positivity (unary) in NP? This is unchanged by the present work. Slonim's certificates (2612.03886, Corollary on certificates) cover all but an exp(−(c_D+o(1))√n) fraction of triples.
