# Free group actions force large sandpile groups

**Status.** Complete informal proof, AI-assisted, with a brute-force check script ([verify.py](verify.py)). Not formalized in Lean and not refereed. Novelty is stated only relative to the literature searches listed below.

## 0. Conventions

* **Graph** = finite multigraph; loops and parallel edges allowed. `G` is connected, `n = |V(G)|`.
* `L` = Laplacian, `L x = Σ (x − y)`, sum over the edges `xy` at `x` (a loop contributes 0). We view `L` as an endomorphism of `Z[V]`, the free abelian group on `V = V(G)`.
* **Sandpile group** `K(G) = Z[V]_0 / L Z[V]`, where `Z[V]_0` = elements of degree (coefficient sum) 0. It is finite of order `τ(G)` = number of spanning trees. The degree map gives `Z[V]/LZ[V] ≅ K(G) ⊕ Z`.
* `exp A` = exponent of a finite abelian group `A` (for `K(G)`: the largest invariant factor). `rank_p A = dim_{F_p} A/pA` = number of invariant factors divisible by `p`.
* A finite group `Γ` acts on `G` by automorphisms. The action is **free** if no `γ ≠ 1` fixes a vertex. A non-loop edge `e` is **inverted** if some `γ` maps `e` to itself and swaps its two ends. (A `γ` that swaps the ends of `e` but moves `e` to a parallel edge does not invert `e`.) "Free without inversions" is the same as: `G → H = G/Γ` is a regular (Galois) covering with deck group `Γ`.
* For a `p`-group `P`: `R = F_p[P]`, `𝔪` = augmentation ideal = kernel of `ε: R → F_p`, `γ ↦ 1`. Standard facts: `𝔪` is nilpotent, so every element outside `𝔪` is a unit; `γ ↦ γ−1` induces `P/[P,P]P^p ≅ 𝔪/𝔪²`. Put

      h_d(P) = dim 𝔪^d/𝔪^{d+1}   (d ≥ 0),   Σ h_d = |P|,  h_0 = 1,  h_1 = minimal number of generators of P.

  (Jennings' theorem computes them: `Σ h_d t^d = Π_i (1+t^i+…+t^{(p−1)i})^{e_i}`, `p^{e_i}` = orders of the factors of the dimension series. For `(Z/p)^r` it is `(1+t+…+t^{p−1})^r`. This formula is used only to read off numbers, never in a proof.)

## 1. The theorem

**Theorem.** Let a finite group `Γ` act freely and without inversions on a connected graph `G`, i.e. let `G → H` be a regular covering with deck group `Γ`. Let `p` be a prime.

* **(A)** `|Γ|` divides `exp K(G)`. So `K(G)` contains a cyclic subgroup of order `|Γ|`, whatever `Γ` is.
* **(B)** For every `p`-subgroup `P ≤ Γ`:  `rank_p K(G) ≥ max_{d≥0} ( h_d(P) + h_{d+1}(P) ) − 1`.
* **(C)** Let `P ≤ Γ` be an abelian `p`-subgroup of exponent `q > 1`. Then `rank_p K(G) ≥ |P|/q − 1`, and for `p = 2` even `rank_2 K(G) ≥ 2|P|/q − 1`.
  In particular, if `(Z/2)^r ≤ Γ`, `r ≥ 1`, then `K(G)` has **at least `2^r − 1` even invariant factors**; if `Γ = (Z/2)^r` and `τ(H)` is odd there are exactly `2^r − 1`.

If inverted edges are allowed (action still free on vertices):

* **(A′)** `|Γ|` divides `2·exp K(G)`. More generally, for *any* action of a finite group on `G`, the gcd `g_V` of the sizes of the vertex orbits divides `2·exp K(G)`, and divides `exp K(G)` if no edge is inverted. In particular **`n` divides `2·exp K(G)` for every connected vertex-transitive graph on `n` vertices.**
* **(C′)** If `(Z/2)^r` acts freely on `V(G)`, `r ≥ 1`, then `K(G)` has at least `2^{r−1} − 1` even invariant factors. If an abelian 2-group `P` of exponent `q ≥ 4` acts freely on `V(G)`, the bound `2|P|/q − 1` of (C) remains true.

**Sharpness.** (A): `K(C_n) = Z/n`, and `K(K_n) = (Z/n)^{n−2}` has exponent `|Γ|` for *every* group `Γ` of odd order `n` (`K_n` is a Cayley graph of `Γ`; without involutions nothing is inverted). (A′): `K(K_{3,3}) = (Z/3)² ⊕ Z/9`, `n = 6 ∤ 9`, so the 2 is needed. (B): equality occurs for cyclic `P` and, by the explicit covers printed by `verify.py`, for `Z/4×Z/2, D_4, Q_8, (Z/3)², (Z/3)³` (bounds 3, 3, 3, 4, 12). (C): the bound `2|P|/q − 1` is attained for **every** abelian 2-group `P`: let `x ∈ P` have order `q`, let `H` be one vertex with a loop of voltage `x` and, for each `y` in a generating set of `P`, two loops of voltage `y`. In (2)–(3) below `C = (λ)` with `λ ≡ x + x^{-1} = x^{-1}(x+1)²` mod 2, and `F_2[P]` is free of rank `|P|/q` over `F_2[⟨x⟩] ≅ F_2[t]/(t^q)`, `t = x+1`, so `dim F_2[P]/(λ) = 2|P|/q`. (C′): equality for the hypercube `Q_r` (H. Bai's theorem; rechecked for `r ≤ 6`).

**Corollary.** If the Sylow `p`-subgroup of `K(G)` is cyclic (e.g. if `K(G)` is cyclic) then the Sylow `p`-subgroups of `Γ` are cyclic. [Take `d = 0` in (B): `rank_p K(G) ≥ h_0+h_1−1 = h_1(P)`, and a `p`-group with one generator is cyclic.] If `p ∤ τ(G)` then `p ∤ |Γ|`, by (A).

**Complement (D)** (why (A) is true). Under the hypotheses of the Theorem, for every subgroup `Δ ≤ Γ` and every `i ∈ Z`, Tate cohomology satisfies

      Ĥ^i(Δ, K(G)) ≅ Ĥ^{i+2}(Δ, Z) ⊕ Ĥ^{i−1}(Δ, Z).

So the cohomology of the sandpile group of a regular cover depends only on the deck group, not on the graphs. In particular `Δ/[Δ,Δ]` is isomorphic to a subgroup of `K(G)` for every `Δ ≤ Γ`.

## 2. Proof of (A) and (A′)

Let `m = exp K(G)`. Orient each edge `e` arbitrarily from `s(e)` to `t(e)` and put `∂e = t(e) − s(e)`. Then `L = ∂∂ᵀ`, where `∂ᵀφ` is the function `e ↦ φ(t(e)) − φ(s(e))` (elements of `Z[V]` are also regarded as functions on `V`).

*The integers `a_e`.* `∂e` has degree 0, so `m∂e = Lφ_e` for some integer-valued `φ_e`, unique up to a constant (`G` is connected). Put `a_e = φ_e(t(e)) − φ_e(s(e)) ∈ Z`. Reversing `e` replaces `φ_e` by `−φ_e` and does not change `a_e`. If `γ ∈ Aut(G)`, then `γφ_e` serves for `γe`, so `a_{γe} = a_e`. For a loop `a_e = 0`.

*Foster's identity: `Σ_e a_e = m(n−1)`.* Let `A: Q^E → Q^E`, `Ae = ∂ᵀφ_e`. Then `⟨Ae, e⟩ = a_e`, so `tr A = Σ a_e`. Moreover `Ae ∈ im ∂ᵀ = (ker ∂)^⊥` and `∂(Ae − me) = Lφ_e − m∂e = 0`, so `Ae` is `m` times the orthogonal projection of `e` onto `im ∂ᵀ`. Hence `tr A = m·rank ∂ᵀ = m(n−1)`. Therefore

      m = m·n − Σ_{e not a loop} a_e.                                          (1)

*(A).* `V` is a union of `Γ`-orbits of size `|Γ|`. If `γ` fixes a non-loop edge it fixes both ends (then `γ = 1`) or swaps them (excluded); so non-loop edges also form orbits of size `|Γ|`, and `a_e` is constant on orbits. By (1), `|Γ|` divides `m`. ∎

*(A′).* Let `Γ` act arbitrarily and let `g_V` be the gcd of the sizes of the vertex orbits; `g_V | n`. Take a non-loop edge `e` and an arc `a` (= `e` with a direction) with tail `x`. The equivariant surjection `Γa → Γx` shows that `|Γx|`, hence `g_V`, divides `|Γa|`. Forgetting directions maps `Γa` onto `Γe`; it is bijective if no element inverts `e`, and 2-to-1 otherwise. So `g_V` divides `2|Γe|`, and divides `|Γe|` if there are no inversions. Multiply (1) by 2, respectively use (1) as it is. For a free action `g_V = |Γ|`; for a transitive one `g_V = n`. ∎

## 3. Set-up for (B), (C), (C′)

A subgroup of `Γ` also acts freely (and without inversions, if `Γ` does), so let `Γ = P` be a `p`-group acting freely on `V`. Choose representatives `x_1,…,x_ν` of the vertex orbits. `F_p[V] = ⊕ R x_i` is a free left `R`-module and `L` is `R`-linear. For an arc `a` starting at `x_i` write its head as `ρ_a x_{j(a)}` with `ρ_a ∈ P` (unique, the action is free). Ignoring loops of `G`,

      L x_i = Σ_a (x_i − ρ_a x_{j(a)}) = Σ_j c_ij x_j,    c_ij = δ_ij deg(x_i) − Σ_{a: j(a)=j} ρ_a ∈ R.      (2)

So `L` is the map `v ↦ vC` on row vectors `v ∈ R^ν`, `C = (c_ij)`. Let `M = F_p[V]/L F_p[V] = R^ν/R^νC`. Since `M = (Z[V]/LZ[V]) ⊗ F_p ≅ (K(G) ⊕ Z) ⊗ F_p`,

      dim M = 1 + rank_p K(G).                                                  (3)

*Arc reversal.* If `a` goes from `x_i` to `ρx_j`, then `ρ^{-1}·(reverse of a)` goes from `x_j` to `ρ^{-1}x_i`. This defines an involution `a ↦ a'` on the arcs starting at representatives, with `j(a)=j ⇔ a'` starts at `x_j`, and `ρ_{a'} = ρ_a^{-1}`. If `a' = a` then `ρ_a·a` is the reverse of `a`, i.e. `ρ_a` inverts the edge of `a`. So **without inversions `a ↦ a'` has no fixed points.** In all cases `C̄ := ε(C)` is a symmetric matrix over `F_p` with zero row sums. Without inversions `C̄` is the Laplacian of `H = G/P` mod `p`.

*Reduction.* Let `s = rank C̄ < ν` (row sums are 0), `N = ν − s ≥ 1`. Entries outside `𝔪` are units, so Gaussian elimination over `R` gives invertible `U, W` with `UCW = I_s ⊕ T`, where `T` is `N×N` with entries in `𝔪` (elimination stops exactly when all remaining entries are in `𝔪`, and then `s = rank C̄`). Hence

      M ≅ R^N / R^N T,      dim M = dim ker( v ↦ vT on R^N ).                  (4)

Without inversions `N = 1 + rank_p K(H)`, by (3) for `H`.

## 4. Proof of (B)

`P` acts without inversions. Let `F^d = (𝔪^d)^N ⊂ R^N`, so `dim F^d/F^{d+1} = N h_d`. Write `T: v ↦ vT`.

**Case `N ≥ 2`.** `F^d T ⊂ F^{d+1}`. So for every `d`: `rank T ≤ dim R^N/F^d + dim F^{d+1} = N|P| − N h_d`, i.e. `dim M ≥ N h_d`. Taking the best `d`, `dim M ≥ 2 max_d h_d ≥ max_d (h_d + h_{d+1})`.

**Case `N = 1`.** `T = (λ)`, `λ ∈ 𝔪`, `M ≅ R/Rλ`. *Claim: `λ ∈ 𝔪²`.* Given the claim, `F^d T ⊂ F^{d+2}`, so `rank T ≤ |P| − h_d − h_{d+1}` and `dim M ≥ h_d + h_{d+1}` for every `d`. With (3) this proves (B).

*Proof of the claim.* Let `χ: P → F_p` be a homomorphism. We construct `F: V → F_p` with

      F(γx) = F(x) + χ(γ)  (γ ∈ P, x ∈ V)   and   Σ_{edges xy at x} (F(x) − F(y)) = 0  for all x.      (5)

Try `F(γx_i) = z_i + χ(γ)`. The second condition at `x_i` (hence, by equivariance, on the whole orbit) reads `Σ_a (z_i − z_{j(a)}) = Σ_a χ(ρ_a) =: b_i`, i.e. `C̄z = b`. As `N = 1`, `C̄` is symmetric of rank `ν−1` with `C̄·1 = 0`, so its image is `{b : Σ b_i = 0}`. And `Σ_i b_i = Σ_a χ(ρ_a) = 0`: the arcs are paired by `a ↔ a' ≠ a`, and `χ(ρ_a) + χ(ρ_{a'}) = 0`. So `z` exists.

By the second part of (5), `Φ_F(Σ c_x x) = Σ c_x F(x)` is a well-defined linear functional on `M`. It kills `𝔪²M`: `𝔪²` is spanned by the products `(γ−1)(δ−1)` (because `ρ(γ−1) = (ργ−1) − (ρ−1)`), and `F(γδx) − F(γx) − F(δx) + F(x) = χ(γδ) − χ(γ) − χ(δ) = 0`. Take a basis `χ_1,…,χ_{h_1}` of `Hom(P, F_p)`, functions `F_1,…,F_{h_1}` as in (5), and the constant function 1 (which satisfies (5) with `χ = 0`). They are linearly independent: if `c + Σ c_k F_k = 0`, comparing the values at `γx` and `x` gives `Σ c_k χ_k = 0`, so all `c_k = 0`, then `c = 0`. Hence `dim M/𝔪²M ≥ 1 + h_1`. But `M/𝔪²M ≅ R/(Rλ + 𝔪²)` has dimension `1 + h_1 − dim (Rλ+𝔪²)/𝔪²`. So `λ ∈ 𝔪²`. ∎

## 5. Proof of (C) and (C′)

**Lemma.** Let `S` be a commutative ring of characteristic `p`, `J ⊂ S` an ideal and `q` a power of `p` with `c^q = 0` for all `c ∈ J`. Let `T` be an `N×N` matrix with entries in `J`.
(i) `T^{qN} = 0`.  (ii) If `p = q = 2` and `T` is alternating (symmetric, zero diagonal), then `T^N = 0`.
(iii) Let `S = F_2[P]`, `P` an abelian 2-group of exponent `q ≥ 4`, `J = 𝔪`, and let `*` be the ring involution `γ ↦ γ^{-1}` of `S`. If `T` is Hermitian (`T_ji = T_ij^*`), then `T^{Nq/2} = 0`.

*Proof.* Let `f(t) = det(tI − T) = t^N + c_1 t^{N−1} + … + c_N`; `f(T) = 0` by Cayley–Hamilton. `c_j` is, up to sign, the sum of the principal `j×j` minors, so `c_j ∈ J`. (i) `f(t)^q = t^{qN} + Σ c_j^q t^{q(N−j)} = t^{qN}`. (ii) A skew-symmetric integer polynomial matrix has zero determinant in odd size and determinant `Pf²` in even size; reducing mod 2, the principal minor of `T` on an index set `I` is 0 if `|I|` is odd and `Pf(T_I)²` if `|I| ≥ 2` is even, and `Pf(T_I) ∈ J`, so the minor is 0. Thus `f(t) = t^N`. (iii) For an index set `I`, `det(T_I)^* = det(T_I^*) = det(T_Iᵀ) = det(T_I)`, so `c_j^* = c_j`, and `c_j ∈ 𝔪`. Let `c = Σ c_γ γ ∈ 𝔪` with `c_γ = c_{γ^{-1}}`. Then `c^{q/2} = Σ c_γ γ^{q/2}` (`q/2` is a power of 2). If `γ² ≠ 1`, the terms of `γ` and `γ^{-1}` are equal, since `γ^q = 1`, and cancel. If `γ² = 1` then `γ^{q/2} = 1`, since `q/2` is even. So `c^{q/2} = Σ_{γ²=1} c_γ ∈ F_2`; by the same cancellation this is `Σ_γ c_γ = ε(c) = 0`. So `c_j^{q/2} = 0` and `f(t)^{q/2} = t^{Nq/2}`. ∎

**General bound in (C), and first part of (C′).** `P` abelian of exponent `q`, acting freely on `V`; inversions allowed. `R` is commutative, and for `c = Σ c_γ γ ∈ 𝔪` we have `c^q = Σ c_γ^q γ^q = Σ c_γ^q = ε(c)^q = 0`. By the Lemma `T^{qN} = 0` in (4). A nilpotent operator `T` with `T^k = 0` on a space of dimension `D` has `dim ker T ≥ D/k` (each quotient `ker T^{i+1}/ker T^i` embeds in `ker T`). So `dim M ≥ N|P|/(qN) = |P|/q`, and (3) gives `rank_p K(G) ≥ |P|/q − 1`. For `P = (Z/2)^r`, `r ≥ 1`, this is `2^{r−1} − 1`. ∎

**`p = 2`, `q ≥ 4`, inversions allowed.** By (2) and arc reversal `c_ji = c_ij^*`: `C` is Hermitian, and this is preserved by `C ↦ QCQ^{*ᵀ}`. Choose `Q_0 ∈ GL_ν(F_2)` with `Q_0C̄Q_0ᵀ = B_0 ⊕ 0`, `B_0` invertible of size `s` (split off the radical of the symmetric form `C̄`); `Q_0^* = Q_0`. Then `Q_0CQ_0ᵀ = [[B, X],[X^{*ᵀ}, Y]]` with `B` invertible over `R` (as `B ≡ B_0` mod `𝔪`) and `X, Y` with entries in `𝔪`. A further congruence turns this into `B ⊕ T`, `T = Y − X^{*ᵀ}B^{-1}X`, again Hermitian with entries in `𝔪`, of size `N = ν − s`, and `M ≅ R^N/R^NT`. By (iii) `T^{Nq/2} = 0`, so `dim M ≥ N|P|/(Nq/2) = 2|P|/q`. ∎

**`P = (Z/2)^r`, no inversions.** Now `ρ^{-1} = ρ` for all `ρ ∈ P`. By (2) and arc reversal `C` is symmetric. In `c_ii` the arcs with `j(a) = i` are paired by `a ↔ a' ≠ a` with `ρ_a = ρ_{a'}`, so their sum is 0 mod 2 and `c_ii = deg(x_i) ∈ F_2`. Thus `C` lies in the set `𝒮` of symmetric matrices over `R` with diagonal in `F_2`. `𝒮` is stable under `C ↦ QCQᵀ`: the `i`-th diagonal entry of `QCQᵀ` is `Σ_j Q_ij² C_jj + 2(…) = Σ_j ε(Q_ij)² C_jj`, because `c² = ε(c)²` in `R`.

The same two congruences as before (now `*` is the identity) give `B ⊕ T` with `T ∈ 𝒮`. `T` has entries in `𝔪`, so its diagonal lies in `F_2 ∩ 𝔪 = 0`: **`T` is alternating**, `N×N`, and `M ≅ R^N/R^NT`. By part (ii) of the Lemma `T^N = 0`, so `dim M ≥ N·2^r/N = 2^r`, i.e. `rank_2 K(G) ≥ 2^r − 1`.

If `τ(H)` is odd, then `N = 1 + rank_2 K(H) = 1`, so `T = (0)`, `M ≅ R`, and `rank_2 K(G) = 2^r − 1` exactly. ∎

## 6. Proof of (D)

It is enough to treat `Δ = Γ`. Facts used about Tate cohomology: `Ĥ^i(Γ, F) = 0` for all `i` if `F` is a free `Z[Γ]`-module; natural long exact sequences; `Ĥ^0(Γ, Z) = Z/|Γ|`, `Ĥ^{−1}(Γ, Z) = 0`, `Ĥ^2(Γ, Z) ≅ Hom(Γ, Q/Z)`; `Ĥ^0(Γ, A) = A^Γ/N_Γ A`.

Since the action is free without inversions, edges can be oriented `Γ`-equivariantly, and `Z[V]`, `Z[E]` are free `Z[Γ]`-modules (a loop at `x` is only fixed by the stabiliser of `x`). `∂` and `∂ᵀ` are equivariant. Let `Q = Z[V]/Z·Σx` and `J = Z[V]_0`. As `G` is connected, `ker ∂ᵀ = Z·Σx` and `im ∂ = J`, so

      0 → Q --f--> J → K(G) → 0,    f = ∂∘∂ᵀ : Q → Z[E] → J.                   (6)

`f` factors through the free module `Z[E]`, so `Ĥ^i(f) = 0` for all `i`, and (6) gives short exact sequences

      0 → Ĥ^i(J) → Ĥ^i(K(G)) --δ--> Ĥ^{i+1}(Q) → 0.                             (7)

They split: let `X = Z[E]/∂ᵀQ`. `∂` induces a map of short exact sequences from `(Q → Z[E] → X)` to `(Q → J → K(G))` that is the identity on `Q`. By naturality the composite `Ĥ^i(X) → Ĥ^i(K(G)) --δ--> Ĥ^{i+1}(Q)` is the connecting map of the first sequence, which is an isomorphism because `Ĥ^*(Z[E]) = 0`. So `δ` has a right inverse. Finally `0 → J → Z[V] → Z → 0` and `0 → Z → Z[V] → Q → 0` give `Ĥ^i(J) ≅ Ĥ^{i−1}(Z)` and `Ĥ^{i+1}(Q) ≅ Ĥ^{i+2}(Z)`. ∎

*Consequences.* `i = 1`: `Ĥ^1(Γ, K(G))` contains `Ĥ^0(Γ, Z) = Z/|Γ|`. It is killed by `exp K(G)`. So `|Γ|` divides `exp K(G)`: a **second, independent proof of (A)**. `i = 0`: `K(G)^Δ/N_ΔK(G) ≅ Hom(Δ, Q/Z) ≅ Δ/[Δ,Δ]`. A subquotient of a finite abelian group is isomorphic to a subgroup, so `Δ/[Δ,Δ]` embeds in `K(G)`.

## 7. Worked example: `G = C_3 □ C_3`

`Γ = (Z/3)²` acts by translation; `H` = one vertex with two loops, `n = 9`. Smith form: `K(G) = (Z/6)² ⊕ (Z/18)²`.

* (A): `9 | 18`. Here `a_e = 18·(8/18) = 8` for each of the 18 edges, and (1) reads `18 = 18·9 − 18·8`.
* (B): `R = F_3[a,b]/(a³,b³)` with `a = x−1`, `b = y−1`; layers `h = 1,2,3,2,1`; the bound is `3+2−1 = 4`. By (2) `C = (λ)`, `λ = 4−x−x^{-1}−y−y^{-1}`. Since `2−x−x^{-1} = −a²/(1+a) = −a²`, `λ = −(a²+b²) ∈ 𝔪²`. Multiplication by `λ` has rank `1+2+1 = 4` (degrees 0→2, 1→3, 2→4), so `dim M = 5`, `rank_3 K(G) = 4`: equality, and it matches the four invariant factors 6, 6, 18, 18.
* (D), `i = 0`: `(Z/3)² ⊂ K(G)`.

For the cube `Q_3` with `(Z/2)³` (every edge is inverted): `K = Z/2 ⊕ Z/8 ⊕ Z/24`. (C′): `2²−1 = 3` even factors, equality. (A′): `8 | 2·24`.

## 8. What cannot be weakened

* Regularity in (A): the connected 3-fold *irregular* cover of the bouquet of two loops given by the permutations `(1 2)`, `(0 1)` has `K = (Z/2)²`, and `3 ∤ 2`.
* The factor 2 in (A′): `K_{3,3}`. Also `K_2`: `n = 2`, `K` trivial.
* `|Γ|·exp K(H)` does **not** divide `exp K(G)` in general: `G` = path on 4 vertices with all edges doubled, `Γ = Z/2` the flip lifted from `H` = double edge plus a loop: `K(G) = (Z/2)³`, `K(H) = Z/2`.
* No inversions in the second part of (C): `Q_r` has only `2^{r−1}−1` even invariant factors.

## 9. Computer checks (`verify.py`, exact integers, one to two minutes)

`K(G)` always comes from the Laplacian of the big graph `G`: from its Smith form in items 1, 2, 3, 5, 6, from its rank mod `p` in item 4. Nothing from the proofs is used to compute it. Counts vary with machine load and seed; seeds 1, 2 and the default were run, no failure.

1. (A) and the embedding of `Δ^ab` for every subgroup `Δ`: all connected covers for listed small bases (≤ 3 loops, ≤ 2–3 vertices) and all groups of order ≤ 4 (smaller list of bases for orders 5, 6), about 1500 covers, plus roughly 700–2000 random covers with ≤ 28 vertices and 21 deck groups of order ≤ 12.
2. (D) for `i = −1, 0` and for `i = 1, −2`, computed from the bar resolution (definition of cocycles/boundaries), for `|Γ| ≤ 12` resp. `≤ 8`; about 30–60 covers per run in all.
3. Integrality and orbit-constancy of `a_e`, Foster's identity; additionally the exact sequence `0 → Γ^ab → K(G)_Γ → K(H) → 0` (observed, not claimed in the Theorem).
4. (B) with `h_d` computed from the definition by linear algebra, 15 groups of order ≤ 27, covers with ≤ 54 vertices; the finer inequality of Case `N ≥ 2`; (C), the equality clause, and (C′) for `(Z/2)^r`, `r ≤ 5`, and seven abelian 2-groups of exponent 4 or 8 and order ≤ 32, graphs with ≤ 160 vertices, including inverted edges; hypercubes `r ≤ 6`; the nilpotency Lemma on random matrices.
5. (A′): connected graphs on ≤ 5 vertices with many subgroups of `Aut(G)`; several hundred simple Cayley graphs of groups of order ≤ 12.
6. The examples of Sections 7 and 8.

## 10. Related work, and what is different here

Nothing below was found to contain (A), (B), (C) for general covers, or (D). That is a statement about the searches made (December 2026), not a proof of novelty. Most of these papers were consulted through abstracts, excerpts or automated digests rather than in full.

* V. Reiner, D. Tseng, *Critical groups of covering, voltage, and signed graphs*, https://arxiv.org/abs/1301.2977 — surjection `K(G) → K(H)`, its kernel as a voltage-graph critical group, splitting at primes not dividing `|Γ|`. The Theorem above is about the primes that do divide `|Γ|`.
* J. Gao, J. Marx-Kuo, V. McDonald, C. H. Yuen, *Sandpile groups of Cayley graphs of F_2^r*, https://arxiv.org/abs/1912.06919 — for Cayley graphs of `F_2^r`: exactly `2^{r−1}−1` even invariant factors in the generic case, strictly more otherwise. **(C′) extends this lower bound from Cayley graphs to every graph with a free `(Z/2)^r`-action**; the bound `2^r−1` without inversions, with its equality case, and the bounds for `q ≥ 4` are separate statements.
* H. Bai, *On the critical group of the n-cube*, Linear Algebra Appl. 369 (2003) — the number `2^{r−1}−1` for `Q_r` (cited from memory; value rechecked for `r ≤ 6`).
* The case `Δ = Γ` abelian, `G` a Cayley graph, of the embedding statement in (D) is **known** in the form "`K(G)` surjects onto `Γ`" (zero-sum Cayley digraphs, open-problem list of the 2015 BIRS–CMO sandpile workshop, https://www.samuelfhopkins.com/docs/birs_sandpile_problems.pdf; also B. Tamimi's 2022 Essex thesis). These were seen only as search excerpts. Not covered by them: arbitrary base graph, non-abelian `Γ`, all subgroups, the cohomology formula.
* T. Kataoka, *Fitting ideals of Jacobian groups of graphs*, https://arxiv.org/abs/2303.00447 — abelian covers, Fitting ideals over the group ring; no exponent, rank or cohomology statement found in the part consulted.
* M. Vetluzhskikh, D. Zakharov, *Critical groups in harmonic abelian quotients*, https://arxiv.org/abs/2409.04629, and M. Meyer, D. Zakharov, *Chip-firing on graphs of groups*, https://arxiv.org/abs/2307.03348 — orders of kernels of push-forward maps.
* S. Gonet, *Iwasawa theory of Jacobians of graphs*, https://arxiv.org/abs/2106.11221; S. Kleine, K. Müller, https://arxiv.org/abs/2211.09763 — asymptotics of `|K|_p` in towers.
* A. Adem, I. Hambleton, *Free finite group actions on rational homology 3-spheres*, https://arxiv.org/abs/1706.08109 — the closest analogue of (D): a stable exact sequence for `H_1(M)` with an obstruction class `σ`. The argument in Section 6 has the same shape; the point for graphs is that the corresponding class always vanishes, because `f` factors through `Z[E]`.
* Exponents of sandpile groups of 2-connected graphs in terms of maximum degree: H. Lheem et al., https://arxiv.org/abs/1910.06442, and A. Nifa, https://zenodo.org/records/22859833, https://zenodo.org/records/23622186. They do not involve group actions as far as their abstracts show.

Search phrases used: exponent of sandpile/critical group and covering/deck group; Tate or Galois cohomology, Herbrand quotient, genus theory and Jacobian of a graph; coinvariants and abelianization; class field theory for graphs; vertex-transitive graph and critical group exponent, Foster's theorem; p-rank, number of generators, Loewy length, Jennings and critical group; bicycle space and elementary abelian automorphism groups; surjection from the sandpile group of a Cayley graph.

## 11. Open questions

1. Is (B) sharp for `(Z/p)^r` with `p` odd, all `r`? It is for `(Z/3)²` and `(Z/3)³`.
2. Find one bound that contains both (B) and (C). For abelian 2-groups (C) can beat (B): 7 against 6 for `(Z/4)²`, `2^r − 1` against `C(r+1, ⌊(r+1)/2⌋) − 1` for `(Z/2)^r`. For non-abelian 2-groups only (B) is available.
3. Which finite groups `Γ` of even order have a regular cover with `exp K(G) = |Γ|`? (All groups of odd order do.)
4. `rank_2 K(G)` when `(Z/2)^r` acts freely and `rank_2 K(H) = k ≥ 2`: random covers (a separate exploratory run, not included here, about 700 covers for this case) suggest that the minimum is well above `2^r − 1` once `r ≥ 2` (e.g. 19, not 15, for `r = 4`, `k = 2`).
