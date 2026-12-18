# Joint sandpile laws for pencils of random graphs, and joint cokernel laws over Z_p

New domain: chip-firing and sandpile (critical) groups of graphs, specifically their random-graph theory (Wood; Clancy–Leake–Payne; Mészáros; Nguyen–Wood). Our result used: the repository note JointCohenLenstraLawForRandomMatrixSpaces (Theorem 3 there, including the inequality ρ(K) ≥ D(K) in its proof, and its Open Question 3). The repository notes OneValueIntegralPairings, GapTwoCounterexample, IntegralRankAdditivity and AnalyticRankOfBilinearMaps were examined. They produced no result here (see the end of the "What is new" section).

## Headline

**Take k independent random weightings of the complete graph, uniform modulo p^e, and form every nonnegative integer combination whose coefficient vectors are pairwise non-proportional modulo p. The sandpile groups of all these multigraphs, tensored with Z/p^e, become asymptotically independent, each with the Clancy–Leake–Payne/Wood law (Theorem 4).** The engine is Theorem 2: for iid Haar matrices, symmetric or not, over Z_p, the full cokernels of all members of the random k-dimensional space at points that are pairwise non-proportional mod p are asymptotically independent. This closes Open Question 3 of JointCohenLenstraLawForRandomMatrixSpaces, whose missing step was the "subdirect span lemma" proved here as Lemma 1.

A concrete special case (Corollary 5) is the following. Let G_1, …, G_k be independent uniform random graphs on n labelled vertices. Then the parities of the spanning-tree counts of all 2^k − 1 symmetric differences Δ_{i∈I} G_i are asymptotically independent, and each is odd with probability → Π_{j≥1}(1 − 2^{1−2j}) ≈ 0.4194. The same holds for their whole 2-ranks.

Honest ranking: clean, complete and, as far as we can find, new, but not of top-20 strength. We would place it around 30–40, alongside the matrix-space theorem it upgrades. It answers no named conjecture of the chip-firing literature. The genuinely hard case would be Erdős–Rényi graphs at odd p, where the edge weights are not uniform mod p. That needs a module-valued version of Wood's universality theorem, and it stays OPEN (Question 1; the data support it).

## Results

| # | Statement | Status |
|---|---|---|
| 1 | Subdirect span lemma: for Γ ⊆ ⊕_{v∈S} G_v subdirect and points v ∈ S pairwise non-proportional mod p, Σ_i D_i Γ has size ≥ \|Γ\|, with equality iff Γ = ⊕ G_v | PROVED |
| 2 | Joint law over O = W(F_q) (e.g. Z_p): cokernels of Σ v_i A_i (A_i iid Haar, all n×n or all symmetric), v ∈ S, are asymptotically independent. Each has the single-matrix limit law (Cohen–Lenstra; symmetric: Clancy–Kaplan–Leake–Payne–Wood) | PROVED (uses the Sawin–Wood moment theorem) |
| 3 | Finite-field symmetric version, self-contained: coranks of the members of a random k-dimensional space of symmetric n×n matrices over F_q, at the [k]_q projective points, are asymptotically iid with law ν(r) = Π_{j≥1}(1−q^{1−2j}) q^{−r(r+1)/2}/η_r | PROVED |
| 4 | Sandpile pencils: for multigraphs with iid multiplicities uniform mod p^e, the groups K(G_v) ⊗ Z/p^e over a pencil/net are asymptotically independent, each with the Wood/Clancy–Leake–Payne law reduced mod p^e | PROVED |
| 5 | Erdős–Rényi, p = 2: the 2-ranks of the sandpile groups of the 2^k − 1 symmetric differences of k independent G(n,1/2) are asymptotically iid ν (q = 2). In particular P(all spanning-tree counts odd) → 0.41942…^{2^k−1} | PROVED |
| 6 | Erdős–Rényi pencils at odd p (edge weights a·x_e + b·y_e, x, y ∈ {0,1}) | OPEN (reduction stated; data consistent) |

Notation: q is a prime power and η_r = Π_{i=1}^r (1 − q^{−i}). For a finite abelian group or module G, d(G) is the minimal number of generators, Sur means surjections, and |∧²G| = Π_{j<l} q^{min(λ_j,λ_l)} when G ≅ ⊕_j O/p^{λ_j}.

---

## 0. Setting

O denotes W(F_q), the unramified extension of Z_p with residue field F_q (so O = Z_p when q = p), with uniformiser p. Finite O-modules have cardinality a power of q. "Haar" refers to the Haar probability measure on M_n(O), or on Sym_n(O) (symmetric matrices). Fix k ≥ 1 and a finite set S ⊂ O^k of vectors with nonzero reductions v̄ ∈ F_q^k, pairwise non-proportional. For A_1, …, A_k iid Haar put M(v) = Σ_i v_i A_i and X_v = cok M(v) = O^n / M(v)O^n.

**Sandpile groups.** For a multigraph H on vertex set {0, 1, …, n} with multiplicities w_{ab} = w_{ba} ∈ Z_{≥0} and no loops, the Laplacian is L = D − W. The reduced Laplacian Δ_H is L with row and column 0 removed. Set K(H) = Z^n / Δ_H Z^n. If H is connected, K(H) is the sandpile (critical, Jacobian) group of H, and |K(H)| = det Δ_H = τ(H), the number of spanning trees (Kirchhoff). For every e, K(H) ⊗ Z/p^e = cok(Δ_H mod p^e).

## 1. The subdirect span lemma

For Γ ⊆ G = ⊕_{v∈S} G_v, let D_i act on G_v as multiplication by v_i, and put RΓ = Σ_{i=1}^k D_i Γ. Call Γ subdirect if every projection π_v : Γ → G_v is onto.

**Lemma 1.** If Γ is subdirect, then |RΓ| ≥ |Γ|, with equality iff Γ = G.

*Proof.* Write M^∨ = Hom_O(M, K/O) with K = Frac O. This is exact and contravariant, with |M^∨| = |M|. Let ρ_v : G_v^∨ → Γ^∨, χ ↦ χ∘π_v|_Γ. Each ρ_v is injective because π_v is onto.

The annihilator of RΓ in G^∨ = ⊕ G_v^∨ is

Ann = {(χ_v) : Σ_v v_i ρ_v(χ_v) = 0 in Γ^∨ for i = 1, …, k},

so |RΓ| = |G|/|Ann|. Let K_0 = {(χ_v) : Σ_v ρ_v(χ_v) = 0}. This is the kernel of the restriction G^∨ → Γ^∨, which is onto, so |K_0| = |G|/|Γ|. We must show |Ann| ≤ |K_0|.

Let O_f = W(F_{q^f}). It is free of rank f over O, so −⊗_O O_f is exact, multiplies cardinalities to the f-th power, and Ann ⊗ O_f, K_0 ⊗ O_f are the corresponding kernels over O_f.

Choose f with q^f > |S|. The |S| hyperplanes {c̄ : ⟨c̄, v̄⟩ = 0} in F_{q^f}^k cannot cover it, so there is c ∈ O_f^k with u_v := ⟨c, v⟩ ∈ O_f^× for all v. The map (χ_v) ↦ (u_v χ_v) sends Ann ⊗ O_f into K_0 ⊗ O_f, because Σ_v ρ_v(u_v χ_v) = Σ_i c_i Σ_v v_i ρ_v(χ_v) = 0. It is injective because the u_v are units. Hence |Ann|^f ≤ |K_0|^f.

*Equality.* Suppose |Ann| = |K_0| but Γ ≠ G, so K_0 ≠ 0. For every f and every admissible c the injection above is then a bijection. So for each ξ ∈ K_0, (u_v^{−1} ξ_v) ∈ Ann ⊗ O_f, that is,

Σ_v v_i ⟨c, v⟩^{−1} ρ_v(ξ_v) = 0 for all i.

Replace ξ by p^t ξ, with t chosen so that p^t ξ ≠ 0 and p^{t+1} ξ = 0. Now every η_v := ρ_v(ξ_v) lies in the F_q-space Γ^∨[p], and only reductions mod p of the scalars matter. So the identity Σ_v v̄ ⊗ η_v · ⟨c̄, v̄⟩^{−1} = 0 holds in F̄_q^k ⊗ Γ^∨[p] for every c̄ ∈ F̄_q^k off the hyperplanes H_v = {⟨c̄, v̄⟩ = 0}.

Multiply by Π_w ⟨c̄, w̄⟩. The polynomial identity Σ_v v̄ ⊗ η_v Π_{w≠v} ⟨c̄, w̄⟩ = 0 holds on a Zariski-dense set, hence identically. If k = 1 then |S| = 1 and Γ = G trivially. If k ≥ 2, the H_v are distinct hyperplanes. Evaluating at c̄ ∈ H_{v_0} outside every other H_w leaves v̄_0 ⊗ η_{v_0} times a nonzero scalar, so η_{v_0} = 0. Hence every ρ_v(ξ_v) = 0, so ξ = 0, a contradiction. If Γ = G, then RΓ = G and equality holds. ∎

For elementary abelian G_v this is the dual form of the inequality ρ(K) ≥ D(K), with equality iff K = 0, in Theorem 3(a) of JointCohenLenstraLawForRandomMatrixSpaces. The extension-field device replaces the basis-choice argument there, which does not extend to non-elementary groups. That failure was the obstruction recorded in Open Question 3 of that note.

## 2. Joint law of cokernels over O

**Theorem 2.** Let A_1, …, A_k be iid Haar in M_n(O) (*general case*) or in Sym_n(O) (*symmetric case*), and let S be as in §0. For every tuple (G_v)_{v∈S} of finite O-modules, as n → ∞:

E Π_{v∈S} #Sur_O(X_v, G_v) → Π_v 1 (general case),  → Π_v |∧²G_v| (symmetric case),

with error O_{(G_v)}(q^{−n}). Consequently (X_v)_{v∈S} converges in distribution to independent random modules. Each has the limit law of the cokernel of a single Haar matrix of the same type. For O = Z_p these are the Cohen–Lenstra law P(G) ∝ 1/|Aut G| (Friedman–Washington) and, in the symmetric case, P(G) = #{symmetric perfect pairings G×G → Q_p/Z_p} · Π_{j≥1}(1 − p^{1−2j}) / (|G| |Aut G|) (Clancy–Leake–Payne conjecture; Clancy–Kaplan–Leake–Payne–Wood; Wood).

*Proof.* Put G = ⊕_v G_v. A tuple of surjections (F_v : O^n → G_v) is the same thing as a map F : O^n → G whose image Γ is subdirect. So

E Π_v #Sur(X_v, G_v) = Σ_{Γ subdirect} Σ_{F : O^n ↠ Γ} P(Ψ_F = 0),  Ψ_F := Σ_i D_i F A_i ∈ Hom(O^n, G),

since F_v M(v) = 0 for all v iff Ψ_F = 0. The set of subdirect Γ is finite and independent of n.

*General case.* The columns of the A_i are independent. Column c of Ψ_F is Σ_i D_i F(a_{i,c}) with F(a_{i,c}) uniform on Γ, so it is uniform on RΓ. Hence P(Ψ_F = 0) = |RΓ|^{−n}, and the Γ-term is at most (|Γ|/|RΓ|)^n. By Lemma 1 this is ≤ q^{−n} for Γ ≠ G. The Γ = G term is #Sur(O^n, G)/|G|^n = Π_{i=0}^{d(G)−1}(1 − q^{i−n}) → 1.

*Symmetric case.* Let d = d(Γ). There is g ∈ GL_n(O) with F g = (F_0, 0), where F_0 : O^d ↠ Γ is a minimal surjection: lift a minimal generating set and complete to a basis. Since A ↦ g^{−1} A g^{−T} preserves Haar measure on Sym_n(O), and Σ D_i F A_i = 0 iff Σ D_i (Fg)(g^{−1}A_i g^{−T}) = 0, we may assume F = (F_0, 0). Write A_i = [[P_i, B_i], [B_i^T, C_i]] with P_i ∈ Sym_d. Then Ψ_F = (Σ D_i F_0 P_i, Σ D_i F_0 B_i). The B_i are iid Haar d×(n−d) and independent of the P_i. As in the general case, P(Σ D_i F_0 B_i = 0) = |RΓ|^{−(n−d)}. So

P(Ψ_F = 0) = c(Γ) · |RΓ|^{−(n−d)},  c(Γ) := P(Σ_i D_i F_0 P_i = 0).

c(Γ) does not depend on F_0: any two minimal surjections differ by some h ∈ GL_d(O), and P ↦ hPh^T preserves Haar measure.

For Γ ≠ G, the Γ-term is ≤ |Γ|^n |RΓ|^{−(n−d)} ≤ |G|^{d} q^{−n} by Lemma 1.

For Γ = G take F_0 = ⊕_v F_{0,v}, with F_{0,v} : O^{d_v} ↠ G_v minimal (d = Σ d_v), and split the d coordinates into blocks indexed by S. The condition Σ D_i F_0 P_i = 0 says F_{0,v} M_P(v)[v, w] = 0 for all v, w ∈ S, where M_P(v) = Σ_i v_i P_i. Here [v,w] is the block with rows in block v and columns in block w. The block P_i[v,w] (v ≠ w) occurs only in the conditions for (v,w) and, transposed, for (w,v). The diagonal block occurs only in the condition for (v,v). Blocks for distinct unordered pairs are independent.

For v ≠ w: v̄, w̄ are independent, so (v, w) extends to a basis of O^k, and (Σ v_i X_i, Σ w_i X_i) with X_i = P_i[v,w] is a pair of independent Haar d_v×d_w matrices Y, Y′. The conditions F_{0,v} Y = 0 and F_{0,w} Y′^T = 0 have probability |G_v|^{−d_w} |G_w|^{−d_v}.

For the diagonal block: Σ v_i P_i[v,v] is Haar in Sym_{d_v} because v̄ ≠ 0. With G_v = ⊕_j O/p^{λ_j} and F_{0,v} the coordinatewise reduction, F_{0,v} Q = 0 iff Q_{jl} ≡ 0 mod p^{max(λ_j,λ_l)}. That has probability Π_{j≤l} q^{−max(λ_j,λ_l)} = |∧²G_v| · |G_v|^{−d_v}, because Σ_{j,l} λ_j − Σ_{j≤l} max(λ_j, λ_l) = Σ_{j<l} min(λ_j, λ_l).

Multiplying, c(G) = Π_v |∧²G_v| · Π_v |G_v|^{−d}, so c(G)|G|^d = Π_v |∧²G_v|. The Γ = G term is therefore (#Sur(O^n, G)/|G|^n) · c(G)|G|^d → Π_v |∧²G_v|.

*Convergence of laws.* A tuple of finite O-modules is a finite module over the ring O^S, and epimorphisms of O^S-modules are tuples of epimorphisms. The limiting moments are bounded by |∧²_O G| (since ⊕ ∧²G_v ⊆ ∧²(⊕ G_v)). The moment theorem of Sawin–Wood ("The moment problem for random objects in a category", arXiv 2210.06279), which covers finite modules and moments of this growth (for abelian p-groups this is Wood, JAMS 2017, Thm. 8.3), therefore gives a unique limit law and convergence to it. The product of the single-matrix limit laws has these product moments, so it is the limit. For |S| = 1 these single laws are the cited Cohen–Lenstra and symmetric laws. ∎

**Remark (Open Question 3 of JointCohenLenstraLawForRandomMatrixSpaces).** The general case of Theorem 2 with O = Z_p is exactly that question, now answered affirmatively.

## 3. Finite-field symmetric version (self-contained)

**Theorem 3.** Let S_1, …, S_k be iid uniform in Sym_n(F_q), and let R be a set of representatives of P^{k−1}(F_q). As n → ∞, the coranks (corank Σ v_i S_i)_{v∈R} converge to iid random variables with law

ν(r) = Π_{j≥1}(1 − q^{1−2j}) · q^{−r(r+1)/2} / η_r.

*Proof.* Work over F_q with G_v = F_q^{m_v}. Lemma 1 (vector-space case) and the computation of §2 apply verbatim: change of basis, the block computation, and |∧²F_q^m| = q^{m(m−1)/2}. They give

E Π_v #Inj(F_q^{m_v}, ker M(v)) = Π_v q^{m_v(m_v−1)/2} + O(q^{−n}).

(#Inj(F^m, ker M) = #Sur(cok M, F^m) by duality.)

Tightness and uniform integrability follow as in Theorem 3(b) of JointCohenLenstraLawForRandomMatrixSpaces, using f_m(X)² ≤ C_m(1 + f_{2m+1}(X)). Uniqueness uses the same Gaussian inversion: 1[X = r] = Σ_{m≥r} (−1)^{m−r} q^{C(m−r,2)} [m r]_q G_m(X), with E G_m = q^{C(m,2)}/|GL_m(q)| = q^{−m(m+1)/2}/η_m. Since [m r]_q ≤ q^{r(m−r)}/η_∞², the m-th term is O_r(q^{C(m−r,2) + r(m−r) − m(m+1)/2}) = O_r(q^{−m + (r−r²)/2}). This is summable, so Fubini applies to the product over v. The limit is therefore a product of copies of one law φ.

The case k = 1 identifies φ with the known limit corank law of a uniform symmetric matrix, which is ν (MacWilliams' count of symmetric matrices of given rank; equivalently the p-rank marginal of the Clancy–Kaplan–Leake–Payne–Wood law). As a check, the inversion series evaluated numerically equals ν to 8 digits for q = 2, 3 and r ≤ 3 (Enumeration-only data). ∎

Corollaries, by the continuous mapping theorem:

- The rank profile of a random k-dimensional space of symmetric matrices over F_q tends to Multinomial([k]_q; ν).
- P(every nonzero member is invertible) → Π_{j≥1}(1 − q^{1−2j})^{[k]_q}.

## 4. Sandpile groups of pencils

**Theorem 4.** Fix a prime p, e ≥ 1, k ≥ 1, and M with p^e | M. Let W^{(1)}, …, W^{(k)} be independent random multigraphs on {0, …, n}, each multiplicity iid uniform on {0, …, M−1}. Let S ⊂ Z_{≥0}^k be a finite set of vectors that are nonzero and pairwise non-proportional mod p. For v ∈ S let H_v be the multigraph with multiplicities Σ_i v_i W^{(i)}_{ab}. Then, as n → ∞, (K(H_v) ⊗ Z/p^e)_{v∈S} converges in distribution to independent copies of Y ⊗ Z/p^e, where Y has the symmetric law of Theorem 2 with O = Z_p. Moreover P(every H_v is connected) → 1, so K(H_v) is the sandpile group with high probability.

*Proof.* Δ_{H_v} = Σ_i v_i Δ^{(i)}, because Laplacians are linear in the multiplicities.

Mod p^e, the off-diagonal entries −w_{ab} (1 ≤ a < b ≤ n) of Δ^{(i)} are iid uniform. The diagonal entry at a is Σ_{b≠a} w_{ab}, which includes w_{a0}. Each w_{a0} occurs in no other entry of the reduced matrix and is uniform mod p^e. So the diagonal is uniform and independent of the rest, and Δ^{(i)} mod p^e is uniform in Sym_n(Z/p^e). This is the law of the reduction of a Haar element of Sym_n(Z_p), and the k matrices are independent.

Hence (cok(Σ v_i Δ^{(i)} mod p^e))_v has the same law as (X_v ⊗ Z/p^e)_v in Theorem 2, symmetric case. A finite p-group G with p^e G = 0 has #Sur(X ⊗ Z/p^e, G) = #Sur(X, G). So Theorem 2's moments, restricted to such G_v, together with the moment theorem applied to the category of Z/p^e-module tuples, give the claim.

Connectivity: each edge is present in H_v with probability ≥ 1 − 1/M ≥ 1/2 independently, so H_v contains a G(n+1, 1/2)-dominating random graph, which is connected with probability → 1. ∎

**Corollary 5 (Erdős–Rényi, p = 2).** Let G_1, …, G_k be independent uniform random graphs on {0, …, n}, and for ∅ ≠ I ⊆ [k] let G_I = Δ_{i∈I} G_i (symmetric difference of edge sets). Then the 2-ranks dim_{F_2} K(G_I)/2K(G_I) converge jointly to 2^k − 1 iid copies of ν (q = 2). In particular

P(τ(G_I) is odd for every nonempty I) → (Π_{j≥1}(1 − 2^{1−2j}))^{2^k−1} = 0.41942…^{2^k−1}.

*Proof.* Mod 2, Δ_{G_I} ≡ Σ_{i∈I} Δ_{G_i}. Off the diagonal this is clear. On the diagonal, deg_{G Δ H} = deg_G + deg_H − 2|common neighbours| ≡ deg_G + deg_H. Bernoulli(1/2) multiplicities are uniform mod 2, so this is Theorem 4 with p = 2, e = 1, M = 2 and S = F_2^k ∖ {0}, whose points are pairwise non-proportional. Equivalently, apply Theorem 3 directly with q = 2. Then τ(G_I) = det Δ_{G_I}, which is odd iff the 2-rank is 0. ∎

For k = 2 the three graphs G_1, G_2, G_1ΔG_2 are pairwise independent but not jointly independent. The content of the corollary is that the triple of 2-ranks is nevertheless asymptotically independent, and the same holds for all 2^k − 1 graphs at once.

Further corollaries, by continuous mapping in Theorem 4: the probability that all the p-parts (mod p^e) of K(H_v), v ∈ S, are cyclic tends to the |S|-th power of the single-graph probability.

## 5. Erdős–Rényi pencils at odd p (Item 6, OPEN)

For p odd and G_1, G_2 independent G(n,1/2), the weightings a G_1 + b G_2 have edge weights in {0, a, b, a+b}, which are not uniform mod p. The joint moment equals Σ_F P(Σ_i D_i F Δ^{(i)} = 0) exactly as in §2, but the probabilities are no longer exact.

What is needed is Wood's estimate (JAMS 2017, the "codes / depth" argument) for a random symmetric matrix whose off-diagonal entries are iid vectors (x_e, y_e) ∈ {0,1}², acting through the module map (x, y) ↦ (a_v x + b_v y)_v into ⊕_v G_v. Wood's argument is for scalar ε-balanced entries. Pairwise non-proportionality mod p makes the vector (a_v x + b_v y)_v not concentrated on any coset of a proper subgroup, which is the natural analogue of ε-balance. We have not written that extension, so this item is OPEN. Data (below) are consistent with independence.

## What is new relative to the sources

1. Lemma 1: new. It is the missing step recorded in JointCohenLenstraLawForRandomMatrixSpaces, Open Question 3. The closest known statements are the elementary-abelian basis argument there and the CRT-type independence lemmas in Cheong–Kaplan.
2. Theorem 2: closest known results are
   - Cheong–Kaplan, and J. Lee ("Joint distribution of the cokernels of random p-adic matrices", arXiv 2201.09572): cok P_j(A) for one Haar A;
   - J. Lee (arXiv 2304.03583): cok(A + p x_i I);
   - Fulman, and our note's Theorem 3: the F_q corank level.

   Ours is the full-cokernel law for k independent Haar generators, including the symmetric case, which none of these treat. A targeted search found no joint law for spaces or pencils of independent symmetric matrices.
3. Theorem 3: symmetric analogue of our note's Theorem 3. Its single-matrix case is MacWilliams / Clancy–Kaplan–Leake–Payne–Wood.
4. Theorem 4: single-graph analogues are Wood (JAMS 2017, G(n,q), universality), Clancy–Leake–Payne (conjecture), Koplewitz (directed graphs) and Mészáros (regular graphs). Wood also proves asymptotic independence across different primes. Ours is independence across members of a pencil at the same prime, which is not covered there; the uniform-multiplicity model makes it exact rather than universal.
5. Corollary 5: the single-graph parity limit 0.4194 is a special case of Wood's theorem. The joint statement for all symmetric differences appears to be new.
6. OneValueIntegralPairings and GapTwoCounterexample / IntegralRankAdditivity: we found no honest interface. The pairing problems there fix vertex vectors and prescribe pairing values per edge. That is a Gram-realization problem, not a cokernel, and no sandpile statement followed from it. We did not attempt the gonality questions (Aidun–Morrison product conjecture; van Dobben de Bruyn–Gijswijt treewidth bound; Gijswijt–Smit–van der Wegen NP-hardness), because none of our results bears on them.

## Enumeration-only data

These come from checks.cpp beside this report (g++ -O2 -std=c++17; output in checks_output.txt; one seed). They are sanity checks only.

- Gaussian inversion series with moments q^{C(m,2)} (Theorem 3) equals ν(r) to 8 digits for q = 2, 3 and r = 0..3. For example, q = 2 gives 0.41942244, 0.41942244, 0.13980748, 0.01997250.
- G(51, 1/2), p = 2, k = 2 (G_1, G_2, G_1ΔG_2), 20000 samples:
  - all three marginals within 0.005 of ν = (0.4194, 0.4194, 0.1612);
  - P(all three τ odd) = 0.0750 against 0.4194³ = 0.0738;
  - total variation between the empirical joint law of capped 2-ranks (0, 1, ≥2) and the product law: 0.012.
- G(41, 1/2), p = 2, k = 3 (7 symmetric differences), 20000 samples:
  - P(all seven τ odd) = 0.00210 against 0.4194⁷ = 0.00228;
  - all seven marginals within 0.008 of ν;
  - the joint TV of 0.11 over 2187 cells is dominated by sampling noise at this sample size.
- Uniform multiplicities in {0,1,2}, p = 3, the four points of P¹(F_3), n = 40, 8000 samples:
  - P(all four coranks 0) = 0.171 against ν(0)⁴ = 0.167;
  - joint TV 0.023.
- Erdős–Rényi pencils at p = 3 (the OPEN case 6), same parameters:
  - P(all four coranks 0) = 0.162 against 0.167;
  - joint TV 0.030;
  - consistent with independence.

## Open questions

1. (Item 6) Let G_1, …, G_k be independent G(n, 1/2), p an odd prime, and S ⊂ Z_{≥0}^k pairwise non-proportional mod p. Are the p-parts of the sandpile groups of Σ v_i G_i (v ∈ S) asymptotically independent with Wood's law? The case p = 2 and 2-ranks is Corollary 5.
2. Perturbation: for G ~ G(n,1/2) and a fixed-size random perturbation (for example, flipping one random edge), what is the joint law of (K(G)_p, K(G′)_p)? Here Lemma 1 does not apply, since the two Laplacians differ by a rank-one matrix.
3. Growing k: for which k = k(n) does P(all 2^k − 1 symmetric differences have odd τ) remain ≈ 0.4194^{2^k−1}? Our error term O_μ(q^{−n}) depends on the moment orders, so the proof gives only fixed k.
4. Alternating analogue: the same block computation gives moments Π|Sym²G_v| for iid Haar alternating matrices (n even), which is the Bhargava–Kane–Lenstra–Poonen–Rains setting. We have not written the convergence step.

## Credits

- Sandpile groups and random graphs: Wood, "The distribution of sandpile groups of random graphs", J. Amer. Math. Soc. 30 (2017), arXiv 1402.5149, including the moment theorem (Thm. 8.3); Clancy–Leake–Payne (conjectural law); Clancy–Kaplan–Leake–Payne–Wood (symmetric p-adic matrices); Koplewitz (directed graphs); Mészáros (regular graphs, arXiv 1806.03736); Nguyen–Wood.
- Moment problem: Sawin–Wood, "The moment problem for random objects in a category", arXiv 2210.06279.
- Cohen–Lenstra laws: Cohen–Lenstra; Friedman–Washington; Fulman (Bull. AMS 2002).
- Symmetric matrices of given rank over F_q: MacWilliams (1969).
- Joint cokernel laws for one matrix: Cheong–Kaplan; J. Lee (arXiv 2201.09572, 2304.03583).
- Matrix-Tree theorem: Kirchhoff.
- Our input: the repository note JointCohenLenstraLawForRandomMatrixSpaces (Theorem 3 and Open Question 3).
