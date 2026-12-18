# Asymptotic subrank, slice rank and spectral points of the NP-hard graph tensors

## Headline

**Theorem 1.** For the graph tensor T_G of every properly 3-coloured graph G (the 0/1 tensor on which geometric rank, slice rank and partition rank equal the vertex cover number τ(G) and are NP-hard), over every field the asymptotic subrank, the asymptotic slice rank and the asymptotic geometric rank all exist and equal 2^{σ(G)}, where σ(G) = max over probability distributions P on the edge set of min_i H(P_i), the smallest of the three marginal entropies. Every Strassen support functional, and over C every quantum functional, has the exact value 2^{max_P Σ θ_i H(P_i)}. All of these are concave programs and can be computed in polynomial time to any precision. On one fixed family of 0/1 tensors, the one-shot ranks are NP-hard and APX-hard, while their asymptotic versions and all known spectral points (Chapter 5 of the textbook) are tractable. A second result uses these spectral points to bound border subrank: Q̲(T_G) ≤ |U| + ⌊2^{σ(G−U)}⌋ for every vertex set U. This gives Q̲ = ν < τ = GR exactly on several families, for example C₅ ⊔ jK₂.


## Results

| # | Statement | Status |
|---|---|---|
| 1 | T_G is free and tight. Hence over every field Q̃(T_G) = lim SR(T_G^{⊗n})^{1/n} = lim GR(T_G^{⊗n})^{1/n} = 2^{σ(G)}. Also ζ^θ(T_G) = 2^{σ_θ(G)}, and over C, F^θ(T_G) = 2^{σ_θ(G)} | PROVED (uses Strassen's tight-set lemma and oblique theorem, and the CVZ free-tensor theorem, all cited) |
| 2 | ν(G) ≤ 2^{σ(G)} ≤ τ(G). Equality throughout for bipartite G. Q̃(W^{⊕k}) = k·2^{h(1/3)} ≈ 1.88988k | PROVED |
| 3 | Complexity split: given G and ε, σ(G) and every σ_θ(G) can be computed to additive ε in time poly(\|G\|, log 1/ε). The same holds for every tight 0/1 3-tensor, and tightness is decidable in polynomial time. In contrast GR(T_G) = SR(T_G) = τ(G) is NP-hard and APX-hard | PROVED (uses the polynomial-time solvability of explicit convex programs, Grötschel–Lovász–Schrijver) |
| 4 | Spectral bound on border subrank: if T is oblique over an infinite field, then Q̲(T) ≤ min_θ ζ^θ(T) | PROVED (textbook Theorem 5.5 plus the cited oblique theorem) |
| 5 | Slice removal: Q̲(T + a⊗M) ≤ Q̲(T) + 1 over an algebraically closed field | PROVED |
| 6 | For every properly 3-coloured G and every U ⊆ V(G), Q̲(T_G) ≤ \|U\| + ⌊2^{σ(G−U)}⌋ | PROVED |
| 7 | σ(C₅) < log₂3, so Q̲(T_{C₅} ⊕ ⟨j⟩) = Q = ν = j+2 < τ = GR = j+3. Likewise Q̲(W ⊕ ⟨j⟩) = j+1 < τ = j+2 | PROVED |
| 8 | NP-hardness of border subrank (order 3, over C); Q̲(T_G) = ν(G) in general; Q̲(W^{⊕k}) = k; exact realizable set of analytic-rank profiles | OPEN |

---

## 0. Definitions and inputs

A 3-tensor is T ∈ F^{n₁}⊗F^{n₂}⊗F^{n₃}. Restriction S ⪯ T means S = (A⊗B⊗C)T for linear maps. ⟨r⟩ = Σ_{l≤r} e_l⊗e_l⊗e_l.

- Subrank Q(T) is the largest r with ⟨r⟩ ⪯ T. Border subrank Q̲(T), over an algebraically closed F, is the largest r such that ⟨r⟩ lies in the Zariski closure of {(A⊗B⊗C)T : A, B, C linear maps to F^r}. Asymptotic subrank is Q̃(T) = lim Q(T^{⊗n})^{1/n}, where T^{⊗n} is the Kronecker power regrouped as a 3-tensor. The limit exists by supermultiplicativity (Fekete).
- SR is slice rank and GR is geometric rank (Kopparty–Moshkovitz–Zuiddam, arXiv 2002.09472, KMZ below). KMZ Theorem 4.1 gives Q ≤ Q̲ ≤ GR ≤ SR.
- **Curve lemma.** If ⟨r⟩ lies in the closure of the restrictions of T, there are matrices A(t), B(t), C(t) with entries in F((t)) such that (A(t)⊗B(t)⊗C(t))T has entries in F[[t]] and value ⟨r⟩ at t = 0. Truncating at high order, the entries can be taken to be Laurent polynomials. This is the generalized Hilbert–Mumford/curve-selection statement of Biaggi–Chang–Draisma–Rupniewski (arXiv 2402.10674, Proposition 6), whose proof is recalled in §2 of the repository note ExactGenericBorderSubrank.
- **Support, oblique, tight, free.** Φ = supp T ⊆ I₁×I₂×I₃. Φ is *tight* if there are injective u_i: I_i → Z with u₁(i)+u₂(j)+u₃(k) = 0 for all (i,j,k) ∈ Φ. T is *oblique* if its support is an antichain for some product order in some basis. T is *free* if any two distinct support elements differ in at least two coordinates. A tight Φ is an antichain when each I_i is ordered by u_i. If (i,j,k) ≤ (i′,j′,k′) are two support elements, then all differences are ≥ 0 and sum to 0, so they are 0, and by injectivity the elements are equal.
- **Entropies.** For P a probability distribution on Φ, P_i is its i-th marginal, H is Shannon entropy in bits, and H_θ(P) = Σ θ_i H(P_i) for θ in the 2-simplex Θ. Define σ_θ(Φ) = max_P H_θ(P) and σ(Φ) = max_P min_i H(P_i).
- **Cited results.**
  - (S1) Strassen's oblique theorem (Strassen, "Degeneration and complexity of bilinear maps: some asymptotic spectra", J. reine angew. Math. 413 (1991); stated as Theorem "obliquetheorem" in Christandl–Vrana–Zuiddam, "Universal points in the asymptotic spectrum of tensors", arXiv 1709.07851, CVZ below). The upper support functional ζ^θ is monotone under restriction on all tensors. If supp_C T is an antichain, then ζ^θ(T) = 2^{σ_θ(supp_C T)}. On the semiring of oblique tensors, ζ^θ is additive on ⊕ and multiplicative on ⊗, with ζ^θ(⟨r⟩) = r. This holds over every field.
  - (S2) Strassen's tight-set lemma (Strassen 1991, Lemma 5.1, via the Coppersmith–Winograd method; CVZ Theorem "cwconstr"). For tight Φ ⊆ I₁×I₂×I₃, the combinatorial asymptotic subrank lim_n Q(Φ^{×n})^{1/n} equals 2^{σ(Φ)}. Here Q(Φ) is the largest free diagonal: a set D ⊆ Φ, pairwise distinct in all three coordinates, with D = Φ ∩ (D₁×D₂×D₃). A free diagonal of supp T gives ⟨|D|⟩ ⪯ T by coordinate restriction over every field. So Q̃(T) ≥ 2^{σ(Φ)} over every field.
  - (S3) CVZ (free tensors section): for complex free tensors, F^θ = ζ^θ for θ ∈ Θ.
  - Textbook "Arithmetic Tensor Geometry Done Right", Chapter 5: Definition 5.3 (asymptotic restriction X ≲ Y) and Theorem 5.5 (interpolation over an infinite field). If F(t) = t^s X + … + t^d X_d and F(t) ⪯ Y for all t ≠ 0, then X ≲ Y.

**Graph tensor** (repository note GeometricRankIsNPHard, §1). G has a proper colouring V(G) = V ⊔ H ⊔ D, and the colour classes are attached to modes 1, 2, 3. An edge between two classes gives the entry 1 at its two endpoints in their modes and at a fresh *private* index in the third mode. Write Φ_G = supp T_G, which is in bijection with E(G), and σ(G) := σ(Φ_G). That note proves GR(T_G) = SR(T_G) = τ(G) over every algebraically closed field (its Theorem 1). Its Theorems 2–3 show that these are NP-hard and APX-hard on the subdivided graphs G″. The repository note AnalyticRankOverFTwoIsSharpPHardAndPartitionRankIsNPHard adds partition rank in every order.

## 1. Theorem 1: exact asymptotic values on graph tensors

**Lemma 1.1.** Φ_G is free and tight.

*Proof.* Free: two distinct edges e ≠ f give support elements that differ at the private index of e, because private indices are unique to their edge. Suppose they agreed in both other modes. If e and f have their private indices in the same mode, they would share both endpoints, so e = f. Otherwise one of e's vertex coordinates sits in the mode of f's private index, and those differ. Either way they differ in at least two coordinates.

Tight: number all vertices 1, …, |V(G)| and give vertex v the weight 4^v in its own mode. Give the private index of edge uv the weight −(4^u + 4^v). Then every support element has coordinate sum 0. Vertex weights are distinct positive numbers. Private weights are negative, and they are distinct because the base-4 expansion of 4^u + 4^v determines {u, v}. ∎

**Lemma 1.2 (type-class bound, any field, any coefficients).** If supp T ⊆ Φ, then SR(T^{⊗n}) ≤ (n+1)^{|Φ|} 2^{n σ(Φ)}.

*Proof.* Split the support of T^{⊗n}, a subset of Φ^n, according to joint type P (empirical distribution on Φ); there are at most (n+1)^{|Φ|} types. The part of T^{⊗n} supported on type-P words has all its mode-i indices in the type class of P_i. That class has at most 2^{nH(P_i)} words. Grouping the part by its mode-i index writes it as at most 2^{nH(P_i)} slices. Choose the best i, and sum over types, using SR(X+Y) ≤ SR(X)+SR(Y). ∎

**Theorem 1 (PROVED).** Let G be properly 3-coloured and F any field. Then

  Q̃(T_G) = lim_n SR(T_G^{⊗n})^{1/n} = lim_n GR(T_G^{⊗n})^{1/n} = lim_n Q̲(T_G^{⊗n})^{1/n} = 2^{σ(G)},

and all these limits exist. For every θ ∈ Θ, ζ^θ(T_G) = 2^{σ_θ(G)}, and over C also F^θ(T_G) = 2^{σ_θ(G)}. Moreover σ(G) = min_θ σ_θ(G).

*Proof.*
- Lower bound: by Lemma 1.1 and (S2), Q(T_G^{⊗n})^{1/n} → Q̃(T_G) ≥ 2^{σ(G)}.
- Upper bound: Lemma 1.2.
- Sandwich: Q ≤ Q̲ ≤ GR ≤ SR (KMZ Theorem 4.1, applied over F̄ for GR and Q̲; subrank over F is at most subrank over F̄). This holds for every power, so all four n-th roots converge to 2^{σ(G)}.
- Support functionals: Φ_G is an antichain in the standard basis (Lemma 1.1), so (S1) gives ζ^θ(T_G) = 2^{σ_θ(G)}.
- Quantum functionals: T_G is free, so (S3) applies.
- Minimax: P ↦ H_θ(P) is concave, because entropy is concave and marginals are linear. It is linear in θ, and both domains are compact and convex. Sion's theorem gives max_P min_θ = min_θ max_P, and min_θ Σθ_iH(P_i) = min_i H(P_i). ∎

So the asymptotic slice rank target ("equals X on graph tensors") is answered with X = 2^{σ(G)}. This is an entropy program, not a covering or packing number. For the triangle (T = W) it is 2^{h(1/3)} ≈ 1.89. So ν = 1 < 2^{σ} < τ = 2, and 2^{σ} exceeds the fractional vertex cover number τ* = 3/2, so it is not the fractional vertex cover either.

## 2. Theorem 2: comparison with ν and τ, and two exact families

**Theorem 2 (PROVED).** ν(G) ≤ 2^{σ(G)} ≤ τ(G). If G uses only two colour classes (G is bipartite), equality holds throughout. For k disjoint triangles, 2^{σ} = k·2^{h(1/3)}.

*Proof.*
- Lower bound: take P uniform on a maximum matching. Matching edges are distinct in every mode (distinct endpoints in the endpoint modes, distinct private indices), so each marginal is uniform on ν atoms.
- Upper bound: 2^{σ} = lim SR(T_G^{⊗n})^{1/n} ≤ SR(T_G) = τ(G), because SR is submultiplicative on Kronecker products. Subadditivity is enough here: a slice decomposition of T tensored with one of T′ gives one of T⊗T′ with SR(T)·SR(T′) terms.
- Bipartite case: ν = τ by König's theorem.
- Disjoint triangles: T is W^{⊕k}, which is oblique, so ζ^θ(W^{⊕k}) = k ζ^θ(W) by (S1). Also θ ↦ log ζ^θ(W) = max_P H_θ(P) is a maximum of linear functions, hence convex, and it is symmetric under permuting modes. So the minimum is at θ = (1/3,1/3,1/3). There, for P = (a,b,c) on the three entries, H_θ = (h(a)+h(b)+h(c))/3 ≤ h(1/3) by Jensen. Equality holds at the uniform P. ∎

## 3. Theorem 3: the complexity split

**Theorem 3 (PROVED).** There is an algorithm that, given a tight 0/1 3-tensor (as its support list Φ), θ ∈ Θ ∩ Q³ and ε > 0, outputs σ_θ(Φ) and σ(Φ) to within additive ε in time poly(|Φ|, log 1/ε). Hence Q̃(T), the asymptotic slice rank, every ζ^θ(T) and, over C, every F^θ(T) are computed to relative precision ε in the same time. Deciding whether a given finite Φ is tight takes polynomial time. On graph tensors, GR, SR and PR are NP-hard and APX-hard (repository notes GeometricRankIsNPHard, Theorems 2–3; AnalyticRankOverFTwoIsSharpPHardAndPartitionRankIsNPHard, Theorem 6). Their asymptotic versions are computable in polynomial time by Theorem 1.

*Proof.*
- The programs: σ_θ maximizes a concave function, and σ maximizes the concave function min_i H(P_i), or equivalently maximizes t subject to H(P_i) ≥ t. The feasible set is the probability simplex on Φ. The objective is bounded by log₂|Φ| and can be evaluated in polynomial time. Concave maximization over an explicit polytope with a value oracle is solvable to additive ε in time polynomial in the dimension and log 1/ε. This is the ellipsoid method with a weak membership oracle (Grötschel–Lovász–Schrijver, *Geometric Algorithms and Combinatorial Optimization*, Chapter 4, weak constrained convex function minimization). Entropy is not Lipschitz at the boundary. This is handled by optimizing over the shrunken simplex {P ≥ δ}, where entropies are Lipschitz with constant O(log 1/δ), with δ = ε/(3|Φ|·log₂(3|Φ|/ε)). Mixing any P with the uniform distribution at weight |Φ|δ changes each H(P_i) by at most ε/3 (continuity of entropy, Fannes-type bound).
- The values on tensors follow from Theorem 1, which holds for all tight supports (S1–S3).
- Tightness test: the solutions u of the linear system u₁(i)+u₂(j)+u₃(k) = 0 over Q form a subspace L, computable by Gaussian elimination. Φ is tight iff, for every pair of distinct indices x ≠ x′ in the same mode, the functional u ↦ u(x) − u(x′) is not identically zero on L. Then a generic, hence some integer, point of L avoids the finitely many hyperplanes. Each check is a rank computation. ∎

**Consequence.** Unless P = NP, no NP-hardness proof for asymptotic subrank, asymptotic slice rank or any support functional can use tight (in particular graph-tensor) instances. Hardness of asymptotic invariants needs non-oblique tensors, where neither Strassen's nor the CVZ formula is available.

## 4. Theorems 4–6: spectral points bound border subrank

**Theorem 4 (PROVED).** Let F be infinite and T oblique. Then Q̲(T) ≤ min_θ ζ^θ(T), with Q̲ computed over F̄. If T is tight, Q̲(T) ≤ Q̃(T) = 2^{σ(supp T)}.

*Proof.* Let r = Q̲(T). By the curve lemma there are Laurent polynomial A(t), B(t), C(t) with F(t) := (A⊗B⊗C)T = ⟨r⟩ + tX₁ + … + t^dX_d, a polynomial in t. For each t ≠ 0, F(t) ⪯ T. These maps are defined over a finite extension of F, and the support functional and obliqueness do not change under field extension (S1 holds over every field). By the textbook's Theorem 5.5 (s = 0, X = ⟨r⟩), ⟨r⟩ ≲ T: that is, ⟨r⟩^{⊗n} ⪯ ⊕_{i=1}^{m_n} T^{⊗n} with log m_n = o(n). Every tensor here is oblique, and oblique tensors are closed under ⊕ and ⊗. By (S1), r^n = ζ^θ(⟨r⟩^{⊗n}) ≤ m_n ζ^θ(T)^n. Take n-th roots and let n → ∞. The tight case follows from Strassen's Proposition 5.4 (CVZ Corollary "cwcor"), Q̃(T) = min_θ ζ^θ(T), and Theorem 1. ∎

**Theorem 5 (PROVED, slice removal).** Over algebraically closed F, Q̲(T + a⊗M) ≤ Q̲(T) + 1. The same holds for a slice in any mode.

*Proof.* Let T′ = T + a⊗M and r = Q̲(T′). Take a curve with (A⊗B⊗C)T′ = ⟨r⟩ + O(t), entries Laurent polynomials, and set v(t) = A(t)a.
- If v = 0, the same curve shows Q̲(T) ≥ r.
- Otherwise write v = t^k w with w polynomial and w(0) ≠ 0, and pick i with w_i(0) ≠ 0. Let P(t) be the (r−1)×r matrix over F[[t]] with rows e_l^T − (w_l/w_i) e_i^T for l ≠ i. Then P(t)w(t) = 0, and P(0) restricted to the columns l ≠ i is the identity.
- Then (P A ⊗ B ⊗ C)T = P·(A⊗B⊗C)T′ − (P v)⊗(B M Cᵀ) = P·(⟨r⟩ + O(t)) → P(0)⟨r⟩. Replace P by its truncation P_N modulo t^N. Then P_N v = O(t^{N+k}), while B M Cᵀ has pole order at most some K. For N > K − k the error is O(t), and the limit is unchanged.
- So P(0)⟨r⟩ = Σ_l P(0)e_l ⊗ e_l ⊗ e_l lies in the closure of the restrictions of T. Restricting modes 2 and 3 to the coordinates l ≠ i yields ⟨r−1⟩. Closures of restriction sets are stable under further restriction, by continuity. Hence Q̲(T) ≥ r − 1. ∎

**Theorem 6 (PROVED).** For every properly 3-coloured G and every U ⊆ V(G),

  ν(G) ≤ Q(T_G) ≤ Q̲(T_G) ≤ |U| + ⌊2^{σ(G−U)}⌋,

where G − U carries the inherited colouring.

*Proof.*
- The lower bound is GeometricRankIsNPHard, item 6.
- For u ∈ U, the entries of the edges at u all have index u in the mode of u's colour, so together they form one slice e_u⊗M_u. Removing them leaves T_{G−u}, padded by zero coordinates (the unused private indices), which changes no subrank.
- Apply Theorem 5 |U| times.
- G − U is properly coloured, so T_{G−U} is tight (Lemma 1.1). Apply Theorem 4 over F̄ and use integrality of Q̲. ∎

## 5. Theorem 7: exact values strictly between the bounds

**Lemma 7.1.** For C₅ with any proper 3-colouring, σ(C₅) < log₂ 3.

*Proof.* A proper 3-colouring of C₅ has class sizes 2, 2, 1. Up to symmetry the cycle is 0–1–2–3–4–0 with 0, 2 ∈ V, 1, 3 ∈ H and 4 ∈ D. Let p₁, …, p₅ be the masses on the edges 01, 12, 23, 34, 40. The marginals are:
- mode 1: P₁ = (p₁+p₅, p₂+p₃, p₄), with atoms at vertices 0 and 2 and at the private index of 34;
- mode 2: P₂ = (p₁+p₂, p₃+p₄, p₅);
- mode 3: P₃ = (p₄+p₅, p₁, p₂, p₃).

If min_i H(P_i) ≥ log₂3, then P₁ and P₂, having three atoms each, are uniform. From p₄ = p₅ = 1/3 we get p₁ = 0 and then p₂ = 1/3 and p₃ = 0. That gives P₃ = (2/3, 0, 1/3, 0), with H(P₃) = h(1/3) < log₂3, a contradiction. The maximum defining σ is attained, because it is a continuous function on a compact set, so σ(C₅) < log₂3. ∎

**Theorem 7 (PROVED).** For every j ≥ 0, with ⟨j⟩ = T_{jK₂} the graph tensor of j disjoint edges:
- Q̲(T_{C₅ ⊔ jK₂}) = Q = ν = j + 2, while GR = SR = τ = j + 3;
- Q̲(T_{C₃ ⊔ jK₂}) = Q = ν = j + 1, while GR = SR = τ = j + 2.

The same holds after adding any set U of vertices with |U| + ν(G − U) = ν(G) and G − U of one of these two forms.

*Proof.*
- The tensors are T_{C₅} ⊕ ⟨j⟩ and W ⊕ ⟨j⟩, both tight.
- By (S1) additivity, ζ^θ(T ⊕ ⟨j⟩) = ζ^θ(T) + j. So min_θ ζ^θ = min_θ ζ^θ(T) + j.
- That minimum is 2^{σ(C₅)} < 3 (Lemma 7.1 with Theorem 1's minimax), or 2^{h(1/3)} < 2 (Theorem 2).
- Theorem 4 gives Q̲ ≤ j+2 (respectively j+1). The lower bound is ν.
- τ = GR = SR by GeometricRankIsNPHard, Theorem 1.
- The extension follows from Theorem 6. ∎

This answers the question "Is Q̲(T_G) = ν(G)?" (GeometricRankIsNPHard, item 7) affirmatively on these families. It is the first case where border subrank is pinned strictly below geometric rank by an asymptotic-spectrum argument rather than by orbit dimension; the triangle case there used orbit dimension.

## What is new relative to the sources

1. Lemma 1.1 and Theorem 1: graph tensors are free and tight. Their asymptotic subrank, asymptotic slice rank, asymptotic geometric rank and asymptotic border subrank all equal 2^{σ(G)}, and every support and quantum functional is evaluated exactly. The general tight-set formula is Strassen's, and the repository note ComplexityBridges (subrank) uses a type-class version for hypergraph labels. Its application to the NP-hard family and the asymptotic geometric rank are new.
2. Theorem 2: the sandwich ν ≤ 2^{σ} ≤ τ and the value k·2^{h(1/3)} for disjoint triangles. Elementary.
3. Theorem 3: the complexity split on one family (one-shot NP-hard and APX-hard, asymptotic in polynomial time) and the barrier for asymptotic-hardness proofs. New as a statement. The ingredients are cited.
4. Theorem 4: border subrank ≤ min ζ^θ for oblique tensors, via the textbook's interpolation theorem. Probably folklore in substance (ζ^θ is degeneration-monotone), but not stated in the sources.
5. Theorem 5: slice removal for border subrank with an explicit curve argument. Not in the sources.
6. Theorems 6–7: Q̲(T_G) ≤ |U| + ⌊2^{σ(G−U)}⌋, and exact Q̲ = ν < τ on C₅ ⊔ jK₂ and C₃ ⊔ jK₂. New, and they answer GeometricRankIsNPHard item 7 on these families.

## Enumeration-only data

All programs are C++17, compiled with `g++ -O2`, and each run took under two minutes. None of this is used in a proof.

- `sigma.cpp`: numerical σ by minimax (exponentiated-gradient inner maximization, grid plus refinement over θ).

  | Graph | 2^σ | optimal θ |
  |---|---|---|
  | C₃ | 1.88988 | (1/3, 1/3, 1/3) |
  | C₅ | 2.98236 | (0.478, 0.478, 0.043) |
  | C₇ | 3.9998 | — |
  | C₉ | 4.9997 | — |
  | C₁₁ | 5.9997 | — |
  | 2C₃ | 3.77976 | — |
  | C₃ ⊔ K₂ | 2.88988 | — |
  | C₅ ⊔ K₂ | 3.98236 | — |
  | bowtie | 3.0000 | — |

  So for odd cycles C_{2k+1} with k ≥ 3, numerically 2^σ = k+1 = τ, and Theorem 6 gives nothing new there.
- `subrank_f2.cpp`: exhaustive subrank over F₂. Q_{F₂}(W) = 1 and Q_{F₂}(W ⊕ W) = 2, which supports Q̲(W^{⊕2}) = ν = 2. A tensor "diagonal plus symmetric edge entries" fails to have subrank α(G): on the triangle it has Q_{F₂} ≥ 2. This rules out a naive independent-set reduction for subrank.
- `approxsub.cpp`: a real gradient search for inf ‖(A⊗B⊗C)T − ⟨r⟩‖². It finds residual about 1e−11 on the 2×2×2 tensor {000,011,101,110}, consistent with Q = 2. For W⊕W with r = 3, 200 restarts stall at residual 1/3. For T_{C₇} with r = 4, they stall at about 0.505. This is evidence, not proof, that Q̲(W⊕W) = 2 and Q̲(T_{C₇}) = 3 = ν, even though Q̃(T_{C₇}) ≈ 4.

## Open questions

1. **Order-three border subrank over C.** Is deciding Q̲(T) ≥ r NP-hard for 0/1 3-tensors in characteristic 0? The repository note ComplexityBridges (subrank) settles order ≥ 4 over every field and order 3 in characteristic 2. Its obstruction polynomial fails in odd order away from characteristic 2. Theorem 3 shows that any reduction must leave the tight or oblique world, or else use one-shot features invisible to every support functional.
2. **Q̲(T_G) = ν(G)?** Theorems 6–7 settle it when one Tutte–Berge barrier leaves a single small odd core. The first open cases are W ⊕ W (bound 3, conjectured 2) and C₇ (bound 4, conjectured 3). A positive answer would need an invariant that is additive on ⊕, monotone under degeneration and equal to 1 on W. No spectral point qualifies, since every spectral point is at least Q̃(W) ≈ 1.89.
3. **Hardness of an asymptotic invariant.** Is computing Q̃(T), or any quantum functional F^θ with θ in the interior, NP-hard on non-oblique 0/1 tensors?
4. **Oscillation profiles** (TensorLocalGlobalAndPadicClosures, OscillationPatternsOfAnalyticRank, question F). Nothing new is proved here. A cheap necessary condition is g(1) − g(N) ≤ min(a, b, r_gen) − GR. It comes from the rational subvarieties {0}×A^b, A^a×{0} and K(A^a). It depends on the format, so it does not decide F.
