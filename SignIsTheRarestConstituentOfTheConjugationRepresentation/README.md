# The sign is the rarest constituent of the conjugation representation, and the symmetric/exterior split of staircase squares

Status: informal, for review. Crossover of V. Nwabuisi, hexagon:2612.02414v2, with the repository folder BinaryRowSumsAndSymmetricSquaresOfSpechtModules. Result 5 is conditional; Results 1.2 and 7 are open.

## Headline

The sign representation is the rarest irreducible in the conjugation representation of S_n. For every λ ⊢ n, the character-table row sum R(λ) = Σ_μ χ^λ(μ) satisfies R(λ) ≥ R(1ⁿ), and R(1ⁿ) is the number of partitions of n into distinct odd parts. This settles the open question left in the companion package BinaryRowSumsAndSymmetricSquaresOfSpechtModules (Result 5 there). The proof is short once two published theorems are combined: Sundaram's classification of global conjugacy classes and Swanson's theorem on major indices modulo n.

Secondary results:
- a sign-multiplicative semigroup law for the symmetric and exterior Kronecker multiplicities g^±;
- with Nwabuisi's Thm 5.11, this law proves both halves of the refined Saxl problem on a new family of staircase targets with long first rows, which lies outside Nwabuisi's density-one window;
- strict Foulkes inequalities for almost every target;
- a reduction of refined row sums with m_j = 3 to plethysm coefficients of outer degree 3;
- a counterexample to Nwabuisi's lower bound (73).

## New results

| # | Statement | Status |
|---|---|---|
| 1 | R(λ) ≥ R(1ⁿ) = q(n) := #{partitions of n into distinct odd parts}, for every n ≥ 1 and λ ⊢ n. Equivalently, the sign has the smallest multiplicity in the conjugation representation. | PROVED (uses Sundaram 2018, Swanson 2018, Frumkin 1986) |
| 1.1 | Refinement: Σ_{μ ∈ DOP(n)} dim(S^λ)^{Z_μ} ≥ q(n) − 1 for all λ. Equality with q(n) − 1 is possible only for n odd and λ ∈ {(n−1,1), (2,1^{n−2})}, or for n ∈ {3, 4}. | PROVED |
| 1.2 | λ = 1ⁿ is the unique minimiser for n ≥ 4. | OPEN (true for 4 ≤ n ≤ 24 by enumeration) |
| 2 | Sign-semigroup law: g^ε(λ,μ) > 0 and g^{ε'}(α,β) > 0 imply g^{εε'}(λ+α, μ+β) > 0, and also g^{εε'}(λ∪α, μ+β) > 0. | PROVED |
| 3 | For staircases: if r ≥ r₀, δ_r and ν ⊢ N_r := r(r+1)/2 lie in Nwabuisi's exterior-area family, and m ≥ r, then both g^+(δ_m, ν + (N_m − N_r)) and g^−(δ_m, ν + (N_m − N_r)) are positive. In general, g^±(δ_m, ν+(N_m−N_r)) > 0 whenever g^±(δ_r, ν) > 0. | PROVED (r₀ is not effective, inherited from Nwabuisi Thm 5.11) |
| 3.1 | Both signs are positive on (λ+(k), μ+(k)) for all (λ,μ) in Nwabuisi's family A², and on many targets outside A. | PROVED |
| 4 | Strict Foulkes for almost all targets: for fixed d ≥ 3, [s_λ] h_d[h_m] = 0 < [s_λ] h_m[h_d] for a density-one set of λ ⊢ dm. More generally, [s_λ] h_d[s_β] = 0 < [s_λ] s_ν[h_d] for every ν, β ⊢ m with ℓ(β) ≤ C on that set. | PROVED (from Nwabuisi Thm 1.1(iii)) |
| 5 | Refined row sums a^λ_μ are in #P for all λ on {μ : m_j(μ) ≤ 3 for all j ≥ 3}, provided that the outer-degree-3 plethysm coefficients [s_ν] s_ψ[s_α] (ψ ⊢ 3) are in #P. Explicit positive decomposition given. | CONDITIONAL (hypothesis: outer-degree-3 plethysm in #P) |
| 6 | Nwabuisi's inequality (73), min{g^+(δ_m,μ), g^−(δ_m,μ)} ≥ K_i(μ), is false: at m = 4, i = 2, μ = (9,1), K_2(μ) = 1 but g^−(δ_4, (9,1)) = 0. The same failure occurs for every m ≥ 4 and also at μ = (n−2,2). | PROVED (counterexample) |
| 7 | Individual g^±(λ,(n−k,k)) in #P for unbounded k. | OPEN (no progress beyond the cumulative result in the companion package) |

Notation. χ^λ is the irreducible character, S^λ the Specht module and f^λ = χ^λ(1). DOP(n) is the set of partitions of n into distinct odd parts, q(n) = |DOP(n)|. Z_μ is the centraliser of a permutation of cycle type μ, and a^λ_μ = dim(S^λ)^{Z_μ} = [S^λ : Ind_{Z_μ}^{S_n} 1]. The module Ind_{Z_μ}1 ≅ C[class μ] is the conjugation action on the class μ. We write g^+(λ,μ) = [S^μ : Sym² S^λ], g^−(λ,μ) = [S^μ : Λ² S^λ], and δ_m = (m, m−1, …, 1). For partitions, λ+α is the row-wise sum and λ∪α is the multiset union of parts.

---

### Result 1 (the sign is the rarest constituent of the conjugation representation)

**Inputs.**
- (F) Frame/Frumkin. The multiplicity of S^λ in the conjugation representation C[S_n] equals R(λ) = Σ_μ χ^λ(μ). Moreover C[S_n] = ⊕_μ C[class μ], so R(λ) = Σ_μ a^λ_μ with every a^λ_μ ≥ 0. Frumkin (1986): R(λ) ≥ 1 for all λ when n ≠ 2.
- (Sw) Swanson, "On the existence of tableaux with given modular major index", Algebraic Combinatorics 1 (2018). Let n ≥ 3 be odd. Then a^λ_{(n)} = #{SYT T of shape λ : maj T ≡ 0 mod n} (Kraśkiewicz–Weyman) is positive for every λ ⊢ n except λ ∈ E_n := {(n−1,1), (2,1^{n−2})}. This is quoted as Prop. 5.2 in the next reference.
- (Su) Sundaram, "On conjugacy classes of S_n containing all irreducibles", Israel J. Math. 225 (2018). Let n ∉ {4, 8}. If μ ⊢ n has at least two parts, all odd and distinct, then C[class μ] contains every irreducible, so a^λ_μ ≥ 1 for all λ ⊢ n.

**Lemma 1.0.** R(1ⁿ) = q(n).

*Proof.* We have a^{1ⁿ}_μ = dim Hom_{Z_μ}(ε, 1), which is 1 if Z_μ ⊆ A_n and 0 otherwise. A j-cycle in Z_μ is odd when j is even. Swapping two j-cycles of equal length is a product of j transpositions, which is odd when j is odd. Conversely, if μ has distinct odd parts then Z_μ = Π C_{μ_i} is generated by odd-length cycles, which are even permutations. Hence Z_μ ⊆ A_n exactly when μ ∈ DOP(n). ∎

**Lemma 1.1.** Let n ≥ 5 be odd and λ ∈ E_n. Then a^λ_{(n−2,1,1)} = 1, and (n−2,1,1) ∉ DOP(n).

*Proof.* Z = C_{n−2} × S_2 has two orbits on [n]: O₁, of size n−2, and O₂, of size 2. Write π for the permutation module C^n, so π = 1 ⊕ S^{(n−1,1)}.
- For λ = (n−1,1): a = dim π^Z − 1 = 2 − 1 = 1, since the number of orbits is dim π^Z.
- For λ = (2,1^{n−2}) = (n−1,1)': a = dim Hom_Z(ε, π) − dim Hom_Z(ε, 1). By Mackey, dim Hom_Z(ε, π) = Σ_orbits [ε restricted to the point stabiliser is trivial]. A point of O₁ has stabiliser {1} × S_2, which contains a transposition, so it contributes 0. A point of O₂ has stabiliser C_{n−2} × 1, generated by an (n−2)-cycle with n−2 odd, which is an even permutation, so it contributes 1. Also Hom_Z(ε, 1) = 0, since Z contains a transposition. So a = 1.

The part 1 is repeated, so (n−2,1,1) ∉ DOP(n). ∎

**Theorem 1.** For every n ≥ 1 and every λ ⊢ n, R(λ) ≥ R(1ⁿ) = q(n).

*Proof.* Lemma 1.0 gives the equality. Let D₂ ⊆ DOP(n) be the partitions with at least two parts. Then q(n) = |D₂| + [n odd], because the only one-part element is (n), for n odd.

*Case n ∉ {1, 2, 3, 4, 8}.* By (Su), R(λ) ≥ Σ_{μ∈D₂} a^λ_μ ≥ |D₂|. If n is even, this is q(n). If n is odd and λ ∉ E_n, (Sw) adds a^λ_{(n)} ≥ 1, which gives R(λ) ≥ q(n). If n is odd and λ ∈ E_n, Lemma 1.1 adds a^λ_{(n−2,1,1)} = 1 from a class outside DOP(n), which again gives R(λ) ≥ q(n).

*Small n.* For n = 1, 2 the claim is trivial (q(2) = 0). For n = 3, 4, q(n) = 1 and R(λ) ≥ 1 by (F).

For n = 8, DOP(8) = {(7,1), (5,3)}, so q = 2. We first show a^λ_{(7,1)} ≥ 1 for all λ ⊢ 8. Peel off the fixed point: a^λ_{(7,1)} = Σ_{κ = λ − corner} a^κ_{(7)}. By (Sw), a^κ_{(7)} ≥ 1 unless κ ∈ {(6,1), (2,1⁵)}. Only λ ∈ {(7,1), (6,2), (6,1,1)} and their conjugates contain such a κ. Each of these has another corner whose removal gives (7), (6,2)−box = (5,2), (6,1,1)−box = (5,1,1), or the conjugates, none of which is in E_7. So a^λ_{(7,1)} ≥ 1.

By (Su), a^λ_{(5,3)} ≥ 1 unless λ ∈ {(4,4), (2⁴)} (Sundaram's n = 8 exception; these are the only failures, see Enumeration). For λ = (4,4): a^{(4,4)}_{(7,1)} = a^{(4,3)}_{(7)} = #{SYT of shape (4,3) with maj ≡ 0 mod 7}. Among the 14 tableaux this count is 2: maj 7 and maj 14 (= 0 mod 7) are each attained once. For (2⁴) the count is the same, because transposing a tableau sends maj to C(7,2) − maj, which is ≡ −maj mod 7. So R(λ) ≥ 2 = q(8) in every case. ∎

**Corollary 1.1.** Every λ satisfies Σ_{μ∈DOP} a^λ_μ ≥ q(n) − 1. Equality with q(n) − 1 is possible only for n odd and λ ∈ E_n, or for n ∈ {3, 4}. For n = 8 the sum is still ≥ 2 = q(8), since a_{(7,1)} = 2 at (4,4) and (2⁴).

*Remarks.*
1. Theorem 1 also gives a self-contained form of Lemma 2.1 in the companion package with the optimal exponent: R(λ) ≥ q(n) = e^{(π/√6+o(1))√n}. That lemma's constant had been extracted from Nwabuisi's proof of Thm 4.1.
2. Frumkin's theorem (R ≥ 1) is the case q(n) = 1 of Theorem 1, so the theorem is a quantitative strengthening of it.
3. Sundaram (J. Algebraic Combin. 48 (2018), "The conjugacy action of S_n and modules induced from centralisers") computes the sign multiplicity as q(n). Neither of her papers, as far as we could read them, states the minimality.
4. The proof gives a positive witness for each of the q(n) units of R(1ⁿ) inside R(λ): an injection of DOP(n) into the pairs (class, invariant vector). This fits Nwabuisi's #P viewpoint.

### Result 2 (sign-semigroup law for g^±)

**Theorem 2.** Let ε, ε' ∈ {±}. If g^ε(λ,μ) > 0 and g^{ε'}(α,β) > 0, then g^{εε'}(λ+α, μ+β) > 0. Since g^±(λ',μ) = g^±(λ,μ), the same holds with λ∪α in place of λ+α.

*Proof.* Let V, U be complex vector spaces of dimension at least all lengths involved, put X = V ⊗ V ⊗ U, and let τ be the involution of X swapping the two V factors. τ acts on the polynomial ring Sym(X) = ⊕_n Sym^n X by algebra automorphisms. Let B be the upper-triangular Borel subgroup, and let H(λ,μ) ⊆ Sym^n X be the space of B×B×B_U-highest-weight vectors of weight (λ,λ,μ). τ maps H(λ,μ) to itself, because it conjugates B×B into itself.

**Claim.** The ε-eigenspace of τ on H(λ,μ) has dimension g^ε(λ,μ).

Indeed, Sym^n X = (X^{⊗n})^{S_n} and X^{⊗n} = V^{⊗n} ⊗ V^{⊗n} ⊗ U^{⊗n}. Schur–Weyl duality gives V^{⊗n} = ⊕_α S_αV ⊗ S^α, and under it τ exchanges the two V^{⊗n} factors. On the (λ,λ,μ) highest-weight space, τ fixes the highest-weight line of S_λV ⊗ S_λV and swaps the two copies of S^λ. Taking S_n-invariants, H(λ,μ) ≅ (S^λ ⊗ S^λ ⊗ S^μ)^{S_n}, τ-equivariantly. Its ±-eigenspaces are (Sym²S^λ ⊗ S^μ)^{S_n} and (Λ²S^λ ⊗ S^μ)^{S_n}. Since S^μ is self-dual, their dimensions are g^±(λ,μ).

Now take nonzero f ∈ H(λ,μ) with τf = εf and h ∈ H(α,β) with τh = ε'h. Then fh ≠ 0 because Sym X is a domain. The product fh is B-invariant up to the product character, so it is a highest-weight vector of weight (λ+α, λ+α, μ+β), and τ(fh) = εε' fh. The union form follows from (λ'+α')' = λ∪α and the invariance g^±(λ',μ) = g^±(λ,μ), which holds because Sym²(V⊗sgn) = Sym²V. ∎

(This is the classical highest-weight proof of the Kronecker semigroup property (Christandl–Harrow–Mitchison) with the exchange sign tracked. We did not find the signed form stated.)

### Result 3 (refined Saxl on long-first-row staircase targets)

Bessenrodt–Bowman (Algebr. Comb. 2023) conjecture that Sym²S^{δ_m} contains every S^μ, except S^{1ⁿ} when m ≡ 2 mod 4. Nwabuisi's Thm 5.11 gives g^±(λ,μ) > 0 for all λ, μ in the exterior-area family A_n = {λ : E_ℓ(λ) ≤ c n^{2/3}}, ℓ = n^{51/100}, for n large. For large r, δ_r ∈ A, since its longest side is √(2N_r) < N_r^{51/100}.

**Theorem 3.** We have δ_m = δ_r + (1^{r+1}) + (1^{r+2}) + … + (1^m) (row-wise). Moreover g^+((1^j),(j)) = 1, since Sym²(sgn) = triv. Hence, by Theorem 2 applied repeatedly with sign +:

g^ε(δ_r, ν) > 0 ⟹ g^ε(δ_m, ν + (N_m − N_r)) > 0 for every m ≥ r and both signs ε.

Here ν + (s) means ν with s added to its first row. With Nwabuisi Thm 5.11: for r ≥ r₀, every ν ∈ A_{N_r} and every m ≥ r, both g^+ and g^− of (δ_m, ν + (N_m − N_r)) are positive.

*Proof.* The decomposition can be checked row by row: row i of the right-hand side is (r+1−i)_+ + #{j ∈ (r, m] : j ≥ i} = m+1−i. The rest is Theorem 2 together with Nwabuisi Thm 5.11 at rank N_r. ∎

*Why this is new coverage.* Write s = N_m − N_r. The targets μ = ν + (s) have μ₁ ≥ s, so for s ≥ c'N_m their exterior area is ≍ N_m, outside Nwabuisi's window. The companion package covered only μ₁ ≥ n−3, so these targets are not reached there either. The family runs over all depths n − μ₁ up to about N_r: it contains every μ whose first-row truncation (N_r − |μ̄|, μ̄) lies in A_{N_r}, where μ̄ = (μ₂, μ₃, …).

**Corollary 3.1.** For (λ,μ) ∈ A_n² with n large and any k ≥ 0, both g^±(λ+(k), μ+(k)) > 0 and g^±(λ∪(k), μ+(k)) > 0. This uses g^+((k),(k)) = 1 in Theorem 2.

The depth-3 table of the companion package (Cor. 4.4, all m ≥ 3) also propagates by Theorem 3, but it lands in the same range μ₁ ≥ n − 3, so it adds nothing there.

### Result 4 (strict Foulkes for almost all targets)

**Theorem 4.** Fix d ≥ 3. There is a polynomial-time decidable family U ⊆ P_{dm} of density → 1 with the following property: for all large m, every λ ∈ U and every ν ⊢ m, [s_λ] s_ν[h_d] > 0. For every β ⊢ m with ℓ(β) < ℓ(λ)/d, [s_λ] h_d[s_β] = 0. In particular, Foulkes' inequality [s_λ]h_d[h_m] ≤ [s_λ]h_m[h_d] holds strictly on U.

*Proof.* Positivity is Nwabuisi Thm 1.1(iii) with π = (d). For vanishing: h_d[s_β] is a summand of s_β^d, because Ind_{S_m ≀ S_d} ⊆ Ind_{S_m^d}. Every constituent of s_β^d has length at most dℓ(β). For the density-one family, intersect U with {ℓ(λ) > d·C} for any fixed C. Partitions of dm with at most dC rows have density → 0, by Erdős–Lehner (the length of a uniform partition is ~ (√(6dm)/(2π)) log(dm) in probability). ∎

This is easy, but it is the first statement of Foulkes type that is strict on a density-one set. On the complementary set, ℓ(λ) ≤ d, both sides can be positive and Foulkes' conjecture is open there.

### Result 5 (refined row sums with m_j = 3: exact reduction)

Write B_j = ch Ind_{C_j}^{S_j} 1 = Σ_{α⊢j} w_α s_α, where w_α counts SYT with maj ≡ 0 mod j (Kraśkiewicz–Weyman). The plethystic Cauchy identity h_3[A·B] = Σ_{ψ⊢3} s_ψ[A] s_ψ[B], with B = w ones, gives h_3[w s_α] = C(w+2,3) h_3[s_α] + (w(w²−1)/3) s_{21}[s_α] + C(w,3) e_3[s_α]. Expanding h_3 of a sum:

h_3[B_j] = Σ_{α<β<γ} w_α w_β w_γ s_α s_β s_γ + Σ_{α≠β} (C(w_α+1,2) h_2[s_α] + C(w_α,2) e_2[s_α]) w_β s_β + Σ_α h_3[w_α s_α].

Every coefficient here is a nonnegative integer.

**Theorem 5.** Assume that (α, ν, ψ) ↦ [s_ν] s_ψ[s_α] (ψ ⊢ 3, unary input) is in #P. Then (λ, μ) ↦ a^λ_μ is in #P on {(λ,μ) : m_j(μ) ≤ 3 for every j ≥ 3}, for all λ.

*Proof.* Write ch Ind_{Z_μ}1 = Π_j h_{m_j}[B_j]. The factors with m_j ≤ 2 and the factors for j ≤ 2 are handled as in the companion package's Theorem 3: Littlewood, Carré–Leclerc and LR tableaux. For m_j = 3 the displayed decomposition writes [s_θ] h_3[B_j] as a sum of products of the following:
- counted KW tableaux, together with binomial counts realised as multisets of 2 or 3 KW tableaux;
- Carré–Leclerc domino counts;
- LR tableaux;
- by hypothesis, #P-witnesses for [s_ν] s_ψ[s_α].

A witness consists of the chain of shapes, one object per factor and the LR tableaux joining them. It has polynomial size and can be checked in polynomial time. ∎

*The barrier is real.* For ψ = (3), the outer-degree-3 coefficients with α ⊢ j unbounded are exactly what Theorem 5 needs. By Swanson, w_α ≥ 1 for all α ⊢ j outside E_j, so the term h_3[s_α] occurs with positive weight for essentially every α. Nwabuisi Thm 1.1(iii) is the opposite regime: inner degree fixed and outer degree growing. So it cannot supply the hypothesis. For bounded j (j ≤ J₀) and m_j ≤ M the factor is a fixed finite Schur expansion, and the conclusion holds unconditionally on {m_j ≤ 2 for j > J₀, m_j ≤ M for j ≤ J₀}.

### Result 6 (counterexample to Nwabuisi (73))

In §5.5 ("A possible route beyond the density-one family"), Nwabuisi defines modules U_i for 2 ≤ i ≤ m/2. The paper claims min{g^+(δ_m,μ), g^−(δ_m,μ)} ≥ [S^μ : U_i] = K_i(μ) (eq. (73)) and states that exact computation confirms this for m ≤ 6.

**Proposition 6.** For every m ≥ 4 and n = N_m: K_2((n−1,1)) ≥ 1 but g^−(δ_m,(n−1,1)) = 0. So (73) fails.

*Proof.* We have g^−(λ,(n−1,1)) = dim(Λ²S^λ)^{S_{n−1}}. The restriction of S^λ to S_{n−1} is multiplicity-free, with pairwise non-isomorphic, self-dual, orthogonal constituents. So Λ² of the restriction has no invariants, and g^− = 0 for every λ.

Now K_2: take T of shape (n−1,1) and content δ_m (value k appears m+1−k times), with second row the single entry m and the first row holding everything else. Then:
- row 2 has no entry ≤ 2, so (a) holds;
- the row reading word, read bottom to top, starts with m and later meets m−1 in row 1, so (b) holds.

Hence K_2 ≥ 1. The same works for μ = (n−2,2) with row 2 = (m−1, m), where g^− = 0 by the depth-2 formula. From the module side: U_2 is induced from (at most one row) ⊗ (trivial) ⊗ (exactly two rows of M^{(2,1)}), and it contains S^{(n−1,1)} through s_{(|α|)} h_{mid} s_{(2,1)}. ∎

The step that fails is the claim that "both 1 + σ and 1 − σ are injective on the image": the twisted image of U_i is not orthogonal to its exchange.

## What is new relative to the sources

- **1:** Nwabuisi proves R ∈ #P and cites Frumkin's R ≥ 1. 2612.02507 has nothing on this. Sundaram gives R(1ⁿ) = q(n) and the global-class theorem. We add the sharp universal bound R(λ) ≥ R(1ⁿ), with explicit positive witnesses, which settles the companion question.
- **2:** Nwabuisi gives g^± only on A². 2612.02507 has the unsigned semigroup-type tilings. We add the sign-multiplicative semigroup.
- **3:** Nwabuisi gives refined Saxl on A, and the companion package on μ₁ ≥ n−3. We add both signs on the long-first-row targets ν + (N_m − N_r), which lie outside both.
- **4:** Nwabuisi gives almost-all plethysm positivity. We add the strict Foulkes consequence.
- **5:** The companion package covers m_j ≤ 2. We add the exact reduction of m_j = 3 to outer-degree-3 plethysm.
- **6:** This is an error in Nwabuisi §5.5.

## Errors or gaps found in the sources

1. Nwabuisi §5.5, eq. (73), and the claim that it was checked for m ≤ 6, are false (Result 6). It already fails at m = 4, μ = (9,1), i = 2. The section is offered only as "a possible route", so no main theorem depends on it.
2. No error was found in 2612.02507 on these topics.

## Enumeration-only data

All C++ (g++ -O2); characters by Murnaghan–Nakayama, and a^λ_μ from the wreath-product cycle index of Π_j h_{m_j}[B_j].
- For μ ∈ DOP(n), 1 ≤ n ≤ 21, the zero set {λ : a^λ_μ = 0} is exactly:
  - E_n for μ = (n);
  - {(2,2)} for μ = (3,1);
  - {(4,4), (2⁴)} for μ = (5,3);
  - empty otherwise.

  This agrees with Swanson and Sundaram.
- min_λ Σ_{μ∈DOP} a^λ_μ = q(n) for n = 6 and 8 ≤ n ≤ 18. It is q(n) − 1 = 0 at n = 3, 4, 5, 7.
- At n = 8, R((4,4)) = 25 and R((2⁴)) = 19, with a_{(7,1)} = 2 in both.
- The unique minimiser of R is 1ⁿ for 4 ≤ n ≤ 24 (companion package data).

## Open questions

1. Uniqueness (1.2): is R(λ) > q(n) for all λ ≠ 1ⁿ when n ≥ 4? The proof above gives an extra unit when n is odd and λ ∈ E_n. In general this needs one non-DOP class with a^λ_μ ≥ 1, for example μ = (n−2,1,1) via Pieri together with Swanson.
2. Is the outer-degree-3 plethysm [s_ν] h_3[s_α] in #P? By Theorem 5, this would settle refined row sums for m_j ≤ 3.
3. Can Theorem 2 plus Saxl's conjecture (Slonim 2026) give the full refined Saxl conjecture? For that one needs decompositions of δ_m into two pieces of the same exchange sign whose targets cover every μ.
4. Is there an effective r₀ in Theorem 3? This is inherited from Nwabuisi §8.3.
5. (From the companion package, still open.) Is each individual g^±(λ,(n−k,k)) in #P for unbounded k?

## Sources consulted

- S. Sundaram, On conjugacy classes of S_n containing all irreducibles, Israel J. Math. 225 (2018); arXiv:1607.08581.
- S. Sundaram, The conjugacy action of S_n and modules induced from centralisers, J. Algebraic Combin. 48 (2018); arXiv:1603.05898.
- J. P. Swanson, On the existence of tableaux with given modular major index, Algebraic Combinatorics 1 (2018).
