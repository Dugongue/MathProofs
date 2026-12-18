# Binary row sums, refined row sums and symmetric squares of Specht modules

Status: informal, for review. Crossover of V. Nwabuisi, hexagon:2612.02414v2, with our counting results. Result 1 is an elementary size argument; Result 5 is open (checked n ≤ 24).

## Headline

Pak's Conjecture 8.3, which Nwabuisi says is still open for partitions written in binary, is in fact **true** in binary, for an elementary reason. R((n)) = p(n) has about √n bits, while the input has only about log n bits. More sharply, a polynomial-time domain D of binary-encoded partitions carries a #P (or even GapP) rule for row sums **if and only if** n is polynomially bounded on D, so the size condition in Nwabuisi's Theorem 4.8 cannot be removed.

Two further results. First, refined row sums dim (S^λ)^{Z_μ} are in #P for **every** target λ whenever every part j ≥ 3 of μ has multiplicity at most 2. Second, an exact Young-restriction formula for Sym² and Λ² of Specht modules has three consequences:
- the cumulative two-row symmetric and exterior multiplicities are in #P for all λ;
- closed depth-3 formulas hold for all λ (Bessenrodt–Bowman only go to depth 2);
- the Bessenrodt–Bowman refined Saxl conjecture holds for every target with first row at least n−3.

## New results

| # | Statement | Status |
|---|---|---|
| 1 | Binary row sums: λ ↦ R(λ) = Σ_μ χ^λ(μ) is not in GapP, hence not in #P, for binary-encoded λ. This is Pak's Conj. 8.3 in binary. | PROVED (elementary) |
| 2 | Lemma: R(λ) ≥ e^{c√n} for all λ ⊢ n ≥ n₀. Theorem: for polynomial-time D (binary encoding), R·1_D ∈ #P ⇔ R·1_D ∈ GapP ⇔ n ≤ poly(input) on D. | PROVED (lemma uses inequalities established in the proof of Nwabuisi Thm 4.1) |
| 3 | Refined row sums a^λ_μ = dim(S^λ)^{Z_μ} are in #P (unary) on {(λ, μ) : m_j(μ) ≤ 2 for all j ≥ 3}, for all λ. m₁ and m₂ are unrestricted. Also a universal bound a^λ_μ ≥ K_{λ,ρ(μ)}. | PROVED (cited inputs: Kraśkiewicz–Weyman, Littlewood, Carré–Leclerc) |
| 4 | Young restriction of the split square: for ν ⊢ k, [h_{n−k}s_ν : Sym²S^λ] = Σ_{κ⊢n−k}[S^ν : Sym²S^{λ/κ}], and likewise for Λ². | PROVED |
| 4.1 | G^±_k(λ) := Σ_{j≤k} g^±(λ,(n−j,j)) = Σ_{κ,θ} C(c^λ_{κθ}+1, 2), resp. C(c^λ_{κθ}, 2). Both are in #P with k part of the input, for all λ. | PROVED |
| 4.2 | For fixed ν ⊢ k, g^±(λ,(n−k,ν)) is a fixed integer combination of local removal counts N_τ(λ) (|τ| ≤ k), valid for all λ once n − k ≥ ν₁. | PROVED |
| 4.3 | Explicit depth-3 split for all λ, n ≥ 6, e.g. g^−(λ,(n−3,3)) = C(r,3), with r the number of removable corners. Λ²S^λ never contains (n), (n−1,1) or (n−2,2). | PROVED (depth ≤ 2 part = Bessenrodt–Bowman Thm 5.2) |
| 4.4 | Staircases: Sym²S^{δ_m} contains every S^μ with μ₁ ≥ n−3 (m ≥ 3). This is Bessenrodt–Bowman Conj. 10.2 on that range. Exact Λ² profile on the same range. | PROVED |
| 5 | Universal minimum: R(λ) ≥ R(1ⁿ) = #{partitions of n into distinct odd parts} for n ≥ 4. | OPEN (verified for n ≤ 24) |

Notation: p(n) is the number of partitions of n, f^λ = χ^λ(1), z_μ is the centraliser order, and Z_μ is the centraliser of a permutation of type μ. m_j(μ) is the multiplicity of the part j. c^λ_{κθ} is a Littlewood–Richardson coefficient, g^+(λ,μ) = [S^μ : Sym²S^λ] and g^−(λ,μ) = [S^μ : Λ²S^λ]. C(a,b) denotes a binomial coefficient.

---

### Result 1 (Pak's Conjecture 8.3 holds in binary)

**Encoding.** A partition is given as a list of parts in binary, as in Nwabuisi §3 and the proof of Thm 4.8. Any encoding listing (part, multiplicity) pairs in binary gives the same conclusion. #P and GapP are as usual: f ∈ GapP implies |f(x)| ≤ 2^{q(|x|)} for a polynomial q.

**Theorem 1.** For binary-encoded λ, the function λ ↦ R(λ) is not in GapP, so it is not in #P.

*Proof.* χ^{(n)} ≡ 1, so R((n)) = p(n). The binary encoding of (n) has length ⌈log₂(n+1)⌉ + O(1), while log₂ p(n) = (π√(2/3)/ln 2 + o(1))√n (Hardy–Ramanujan). Write x_n for the encoding of (n). Then log₂ R = 2^{Ω(|x_n|)}, which exceeds every polynomial q(|x_n|). The same holds along λ = (1ⁿ): R(1ⁿ) = Σ_μ (−1)^{n−ℓ(μ)} is the number of partitions of n into distinct odd parts, which is e^{(π/√6+o(1))√n}. ∎

So the binary form of Conj. 8.3 is settled, and the claim in Nwabuisi §1 and §4 Remark (Encoding) that it "remains open" is incorrect (see Errors). Theorem 2 shows exactly where binary rules can exist.

### Result 2 (exact binary dichotomy)

**Lemma 2.1.** There are absolute c > 0 and n₀ with R(λ) ≥ e^{c√n} for every λ ⊢ n ≥ n₀.

*Proof.* We use the proof of Nwabuisi Theorem 4.1 for one layer (t = 1). Set L = max(λ₁, λ'₁) and V = n − L. That proof writes R = h + Σ a_i and applies Lemma 2.1 there, which gives R ≥ h − B⁻. The two regimes are as follows.

(a) *V ≥ n/100.* Eq. (33) gives a fixed-support main term H_D ≥ c₁ f^λ. The total reservation for supports > D is at most c₁f^λ/2 (end of §4.2). Hence R ≥ c₁f^λ/2. Now bound f^λ.
- If μ ⊆ λ, then f^λ ≥ f^μ. To see this, extend each standard tableau of μ by filling λ/μ row by row with |μ|+1, …, n. The extension is standard and the map is injective.
- Assume λ₁ = L (otherwise conjugate) and put ℓ = λ'₁ ≤ λ₁. Rows 2..ℓ hold the V boxes, so (ℓ−1)λ₂ ≥ V and max(ℓ−1, λ₂) ≥ √V.
- If ℓ−1 ≥ √V, use the hook μ = (λ₁, 1^{ℓ−1}): f^μ = C(λ₁+ℓ−2, ℓ−1) ≥ 2^{ℓ−1}.
- If λ₂ ≥ √V, use μ = (λ₁, λ₂): f^μ = C(λ₁+λ₂, λ₂)(λ₁−λ₂+1)/(λ₁+1) ≥ 2^{λ₂}/(n+1).

So f^λ ≥ 2^{√(n/100)}/(n+1).

(b) *V < n/100.* §4.3, eqs. (37)–(38), show that the capacity is at most H/7, so R ≥ 6H/7. Here H = F₀ Σ_{k≤V} A_k C_k(n−k), with F₀ ≥ 1, A₀ = 1 and C₀(n) = [xⁿ]P. P is either the generating function of all partitions or that of partitions into distinct odd parts, so H ≥ #{partitions of n into distinct odd parts} = e^{Ω(√n)}. (When V = 0, R is p(n) or that same count.) ∎

**Theorem 2.** Let D be a polynomial-time decidable set of binary-encoded partitions. The following are equivalent:
- (i) R·1_D ∈ #P;
- (ii) R·1_D ∈ GapP;
- (iii) there is k with n(x) ≤ |x|^k + k for all x ∈ D.

*Proof.* (i) ⇒ (ii) is trivial.

(ii) ⇒ (iii): |R(x)| ≤ 2^{q(|x|)}. With Lemma 2.1, c√n ≤ q(|x|) ln 2 for n ≥ n₀, so n ≤ (q(|x|) ln 2 / c)² + n₀.

(iii) ⇒ (i): the verifier first tests x ∈ D, then writes λ in unary in time poly(n) = poly(|x|), and runs the unary #P verifier of Nwabuisi Thm 4.1. Witness length and running time are poly(n) = poly(|x|). ∎

*Consequence.* Every binary row-sum rule has to carry a size condition, such as the condition n ≤ (1+ℓ(λ))⁴ in Nwabuisi Thm 4.8, and no rule can do without one. The same argument applies to the t-layer sums of Nwabuisi Thm 4.1: they are not in GapP in binary (take all layers equal to (n)). The dichotomy there needs a lower bound that fails, because t-layer sums can vanish.

### Result 3 (refined row sums with multiplicities ≤ 2 above 2)

**Definitions.** The conjugation representation is ⊕_μ C[class μ] ≅ ⊕_μ Ind_{Z_μ}^{S_n} 1. Let a^λ_μ = [S^λ : Ind_{Z_μ}1] = dim(S^λ)^{Z_μ}, so that R(λ) = Σ_μ a^λ_μ. Every term is nonnegative.

Z_μ = Π_j C_j ≀ S_{m_j}. The Frobenius characteristic is ch Ind_{Z_μ}1 = Π_j h_{m_j}[B_j], with B_j = ch Ind_{C_j}^{S_j} 1 (see the proof of Nwabuisi Cor. 5.16). Kraśkiewicz–Weyman gives B_j = Σ_{κ⊢j} w_κ^{(j)} s_κ, where w_κ^{(j)} = #{standard tableaux T of shape κ with maj T ≡ 0 mod j}. Note B₁ = s₁ and B₂ = s₂.

**Theorem 3.** On the polynomial-time domain 𝓜 = {(λ, μ) : λ, μ ⊢ n, m_j(μ) ≤ 2 for every j ≥ 3}, (λ, μ) ↦ a^λ_μ is in #P, with unary input. In particular, R_𝓜(λ) := Σ_{μ : (λ,μ)∈𝓜} a^λ_μ ∈ #P. This is a positive rule, not a reservation, for the part of the row sum coming from these classes.

*Proof.* Expand each factor of Π_j h_{m_j}[B_j] as a nonnegative sum of Schur functions with counted coefficients:
- j = 1: h_{m₁}[s₁] = h_{m₁}.
- j = 2: h_{m₂}[h₂] = Σ_{ρ ⊢ 2m₂, all rows even} s_ρ (Littlewood).
- j ≥ 3, m_j = 1: B_j, with coefficients w^{(j)}_κ. A witness is a standard tableau with major index ≡ 0 mod j.
- j ≥ 3, m_j = 2: write B_j = Σ_κ w_κ s_κ. Then

  h₂[B_j] = Σ_κ ( C(w_κ+1, 2) h₂[s_κ] + C(w_κ, 2) e₂[s_κ] ) + Σ_{κ<κ'} w_κ w_{κ'} s_κ s_{κ'},

  using h₂[A+B] = h₂[A] + AB + h₂[B] and h₂[w·s] = C(w+1,2)h₂[s] + C(w,2)e₂[s]. The coefficients of s_ν in h₂[s_κ] and in e₂[s_κ] count Yamanouchi domino tableaux of a shape determined by κ and evaluation ν, separated by the parity of their cospin (Carré–Leclerc, "Splitting the square of a Schur function into its symmetric and antisymmetric parts", J. Algebraic Combin. 4 (1995)). Unordered pairs (with or without repetition) of KW tableaux realise the binomials, and s_κ s_{κ'} is expanded by Littlewood–Richardson tableaux.

Then [s_λ] Π_i F_i = Σ over chains ∅ = ν⁰ ⊂ … ⊂ ν^r = λ and shapes θ^i of Π_i [s_{θ^i}]F_i · c^{ν^i}_{ν^{i−1}θ^i}. The number of factors is r ≤ n. A witness is the chain, the shapes, one LR tableau per step and one counted object per factor. All of these have size poly(n) and are checkable in time poly(n). ∎

**Lemma 3.1 (Kostka lower bound).** For every μ let ρ(μ) be the composition (j·m_j(μ))_j. Then a^λ_μ ≥ K_{λ,ρ(μ)}. If μ has distinct odd parts, also a^λ_μ ≥ K_{λ',μ}.

*Proof.* Z_μ ≤ Π_j S_{j m_j}, so Ind_{Z_μ}1 ⊇ Ind_{Π S_{j m_j}} 1 = h_{ρ(μ)}. For distinct odd parts, sgn is trivial on each C_{μ_i} (an odd cycle is even). Hence B_{μ_i} ⊇ e_{μ_i}, and Ind ⊇ e_μ. ∎

Summing over μ gives R((n)) = p(n) exactly, through the first bound with K_{(n),ρ} = 1. It also gives R(1ⁿ) ≥ #(distinct odd), which is an equality.

*Relation to the sources.* Pak's observation, quoted by Nwabuisi, covers μ with distinct parts (m_j ≤ 1 for all j). Theorem 3 adds m_j = 2 for j ≥ 3 and arbitrary m₁, m₂, for all targets. Nwabuisi Cor. 5.16 covers fixed J ⊆ {3, 4, …} with arbitrary multiplicities, but only for targets in a density-one family. The two results overlap only on 𝓜 ∩ (J-supported types). The barrier to going further is h₃[s_κ] for general κ, which is a plethysm with inner degree ≥ 3, exactly the regime of Nwabuisi Thm 1.1(iii).

### Result 4 (Young restriction of Sym² and Λ²)

**Theorem 4.** Let λ ⊢ n, 0 ≤ k ≤ n and ν ⊢ k. Let S^{λ/κ} be the skew Specht module, with S^{λ/κ} ≅ ⊕_θ c^λ_{κθ} S^θ. Then

[Ind_{S_{n−k}×S_k}(1 ⊠ S^ν) : Sym²S^λ] = Σ_{κ⊢n−k} [S^ν : Sym² S^{λ/κ}],
[Ind_{S_{n−k}×S_k}(1 ⊠ S^ν) : Λ²S^λ] = Σ_{κ⊢n−k} [S^ν : Λ² S^{λ/κ}].

Here Sym² and Λ² on the right are the inner symmetric and exterior squares of S_k-modules.

*Proof.* Res V = ⊕_κ U_κ ⊠ W_κ, with V = S^λ, U_κ = S^κ and W_κ = S^{λ/κ}. Then

Sym²V = ⊕_κ Sym²(U_κ⊠W_κ) ⊕ ⊕_{κ<κ'} (U_κ⊠W_κ)⊗(U_{κ'}⊠W_{κ'}).

The S_{n−k}-invariants of U_κ⊗U_{κ'} vanish for κ ≠ κ', because Specht modules are self-dual and pairwise non-isomorphic. Under the diagonal action,

Sym²(U⊠W) = Sym²U⊠Sym²W ⊕ Λ²U⊠Λ²W.

U_κ is absolutely irreducible and defined over Q (Frobenius–Schur indicator +1), so dim(Sym²U_κ)^{S_{n−k}} = 1 and (Λ²U_κ)^{S_{n−k}} = 0. Hence (Sym²V)^{S_{n−k}} ≅ ⊕_κ Sym²W_κ as S_k-modules, and in the same way (Λ²V)^{S_{n−k}} ≅ ⊕_κ Λ²W_κ. Frobenius reciprocity finishes the proof. ∎

**Corollary 4.1 (cumulative two-row split in #P).** h_{n−k}h_k = Σ_{j≤min(k,n−k)} s_{(n−j,j)}. A symmetric (resp. alternating) invariant form on ⊕_θ c_θ S^θ is counted by Σ_θ C(c_θ+1, 2) (resp. Σ_θ C(c_θ, 2)). Therefore

G⁺_k(λ) = Σ_{j≤k} g⁺(λ,(n−j,j)) = Σ_{κ⊢n−k, θ⊢k} C(c^λ_{κθ}+1, 2),
G⁻_k(λ) = Σ_{κ,θ} C(c^λ_{κθ}, 2).

Both are in #P for all λ, with k part of the input. A witness is (κ, θ, T ≤ T') for G⁺, or (κ, θ, T < T') for G⁻, where T, T' are LR tableaux of shape λ/κ and content θ, compared in a fixed total order. Since C(c+1,2) + C(c,2) = c², this refines the classical identity Σ_{j≤k} g(λ,λ,(n−j,j)) = Σ c².

**Corollary 4.2 (stable local formulas).** As a symmetric function, s_{λ/κ} depends only on the multiset of translation classes of the connected components of λ/κ. Call that multiset the type τ, and let N_τ(λ) = #{κ : λ/κ has type τ}. Jacobi–Trudi along the first row gives s_{(n−k,ν)} = Σ_i (−1)^i h_{n−k+i} s_{ν/(1^i)} when n−k ≥ ν₁. Theorem 4 then gives

g^±(λ,(n−k,ν)) = Σ_{|τ|≤k} α^±_{ν,τ} N_τ(λ),

with integers α depending only on (ν, τ). In particular, for fixed k these values are in FP.

**Corollary 4.3 (depth ≤ 3, all λ).** Let r be the number of removable corners of λ, and let D = C(r,2), T₃ = C(r,3). Define:
- H, V: the numbers of removable horizontal and vertical dominoes;
- N_row, N_col: removable straight 3-strips;
- N_hook: removable connected 3-box skew shapes that are neither a row nor a column (shapes (2,1) and (2,2)/(1));
- N_dh, N_dv: a removable horizontal or vertical domino together with a separate removable box.

Three separate corners always form a removable skew shape, and each box of a disconnected removable 3-box skew shape is a corner, so that type is counted by T₃.

The S₃-structure of the six 3-box types is:

| type | W | Sym²W | Λ²W |
|---|---|---|---|
| row | 1 | 1 | 0 |
| col | ε | 1 | 0 |
| hook | V | 1+V | ε |
| dh | 1+V | 2+2V | ε+V |
| dv | ε+V | 2+2V | ε+V |
| 3 boxes | 1+2V+ε | 5+7V+2ε | 1+5V+4ε |

Here 1 is the trivial module, ε the sign and V the 2-dimensional standard module. The 2-box types are a domino (W = 1 or ε, Sym² = 1, Λ² = 0) and two separate boxes (W = 1+ε, Sym² = 2·1+ε, Λ² = ε).

Combining with the Pieri expansions of h_{n−k}h_k, h_{n−2}e₂, h_{n−3}s₂₁ and h_{n−3}e₃ gives, for n ≥ 6:

| μ | g⁺(λ,μ) | g⁻(λ,μ) |
|---|---|---|
| (n−1,1) | r−1 | 0 |
| (n−2,2) | H+V+2D−r | 0 |
| (n−2,1,1) | C(r−1,2) | C(r,2) |
| (n−3,3) | N_row+N_col+N_hook+2N_dh+2N_dv+5T₃−H−V−2D | C(r,3) |
| (n−3,2,1) | N_hook+2N_dh+2N_dv+7T₃−H−V−2D+1−C(r−1,2) | N_dh+N_dv+5T₃−D |
| (n−3,1,1,1) | 2T₃−C(r−1,2) | N_hook+N_dh+N_dv+4T₃−D |

The depth-≤ 2 rows agree with Bessenrodt–Bowman ("Splitting Kronecker squares…", Algebr. Comb. 2023), Thm 5.2. The depth-3 rows are new as far as we can determine: that paper stops at depth 2 for arbitrary λ. A universal corollary: [S^μ : Λ²S^λ] = 0 for μ ∈ {(n), (n−1,1), (n−2,2)} and every λ.

**Corollary 4.4 (staircases).** For δ_m with m ≥ 3, we have r = m, H = V = N_row = N_col = N_dh = N_dv = 0 and N_hook = m−1. Therefore:
- g⁺: m−1, m(m−2), C(m−1,2), (m−1)+5C(m,3)−m(m−1), (m−1)+7C(m,3)−m(m−1)+1−C(m−1,2), 2C(m,3)−C(m−1,2). All of these are positive for m ≥ 3; the smallest values occur at m = 3 and are 2, 3, 1, 1, 3, 1.
- g⁻: 0, 0, C(m,2), C(m,3), 5C(m,3)−C(m,2), (m−1)+4C(m,3)−C(m,2). All of these are positive for m ≥ 3 except the two forced zeros.

Hence the refined Saxl conjecture (Bessenrodt–Bowman Conj. 10.2: Sym²S^{δ_m} contains every S^μ except S^{1ⁿ} when m ≡ 2 mod 4) holds for every μ with μ₁ ≥ n−3. Nwabuisi Thm 5.11 does not reach these targets, because they have exterior area ≍ n, outside the window.

**Remark (sharpness of equipartition).** The equipartition g^± = ½ g (1 + o(1)) of Nwabuisi Thm 5.11 cannot hold on any family that contains targets with μ₁ ≥ n−2 other than (n−2,1,1): there g⁻ = 0 < g⁺ = g. So the restriction to the exterior-area family is needed, not only convenient.

## What is new relative to the sources

- **1:** Nwabuisi says binary is open. The arXiv preprint 2612.02507 (D. Ganz) does not treat it. We settle it (the conjecture is true) by an output-size argument.
- **2:** Nwabuisi gives unary #P and a binary rule under n ≤ (1+ℓ)⁴. 2612.02507: nothing. We add the exact iff on all polynomial-time binary domains, and the universal lower bound R ≥ e^{c√n} extracted from Nwabuisi's proof.
- **3:** Nwabuisi gives refined row sums on a density-one target family for J ⊆ {3, …}. Pak (as quoted) covers distinct parts. 2612.02507: nothing. We add all targets for m_j ≤ 2 (j ≥ 3) with arbitrary m₁, m₂, and the Kostka lower bound.
- **4–4.4:** Nwabuisi gives g^± on a density-one family A² only. 2612.02507 has Kronecker witnesses in boundary regimes, but none for the Sym²/Λ² split. We add the exact restriction identity for all λ, #P for the cumulative two-row split, stable local formulas, explicit depth-3 splits, and the refined Saxl conjecture for μ₁ ≥ n−3.

## Errors or gaps found in the sources

1. Nwabuisi, §1 (Remark "Conventions") and §4 (Remark "Encoding") state that Pak's Conjecture 8.3 "remains open" for partitions written in binary. This is incorrect: by Theorem 1 the conjecture is trivially true in binary (R((n)) = p(n) has 2^{Ω(input length)} bits). The meaningful binary question is the domain question settled by Theorem 2.
2. Nwabuisi Thm 5.11 states the uniform error as O(n^{−n/6}). Its proof gives |τ| ≤ K·B ≤ H_d n^{−n/6}, consistent with this. That is not an error, but the Remark after Corollary 4.4 shows the window restriction is essential.
3. No error found in the parts of 2612.02507 that bear on these results. That paper does not discuss row sums or the Sym²/Λ² split.

## Enumeration-only data

C++ (g++ -O2), characters by Murnaghan–Nakayama, g^± from 2g^± = g ± Σ_ρ χ^λ(ρ^{[2]})χ^μ(ρ)/z_ρ:
- Corollary 4.1 checked for all λ ⊢ n and all k ≤ n/2, 2 ≤ n ≤ 12, with LR coefficients computed from characters: no failures.
- Every entry of the table in Corollary 4.3, both signs, checked for all λ ⊢ n, 6 ≤ n ≤ 12: 3055 checks in total, no failures. A first draft had the wrong [V : Λ²V] entry for the hook type; the enumeration caught it and the table above is corrected.
- Minimum row sum: for 4 ≤ n ≤ 24, min_λ R(λ) is attained at (1ⁿ) and equals the number of partitions into distinct odd parts (1,1,1,1,2,2,2,2,3,3,3,4,5,5,5,6,7,8,8,9,11 for n = 4..24). The next smallest value is strictly larger for every n in this range, and for 5 ≤ n ≤ 24 it is attained at (2,1^{n−2}), with values 3,4,5,5,7,9,11,12,15,18,20,23,28,33,37,42,48,56,63,70.

## Open questions

1. (Result 5) Is R(λ) ≥ R(1ⁿ) for all λ ⊢ n ≥ 4? A proof would give a self-contained Lemma 2.1 with the optimal constant π/√6.
2. Are the individual g^±(λ,(n−k,k)) = G^±_k − G^±_{k−1} in #P for unbounded k? This needs an explicit injection of level-(k−1) LR-tableau pairs into level-k pairs that mirrors M^{(n−k+1,k−1)} ↪ M^{(n−k,k)}.
3. Can Theorem 3 be extended to m_j = 3? The obstruction is a positive rule for h₃[s_κ]. Combining it with Nwabuisi Thm 5.12 would require the density-one family to be closed under the Littlewood–Richardson factorisation of Theorem 3, which it is not.
4. Meta-theorem target: abstracting Nwabuisi's reservation principle (Lemma 2.1 / Thm 2.8) gives exactly the statement "#P is closed under adding FP-located, FP-bounded signed corrections dominated by an FP main term". We found no signed sum in our own packages with an FP-computable dominant term beyond those already listed (row sums and the conjugation-type class sums). So this target produced no new membership, and we record it as negative.
