# Random tables, random multipartite states and the Kronecker law: probability, approximation and sampling

Status: informal, for review. Crossover of V. Nwabuisi, hexagon:2612.02414v2, with D. Ganz, hexagon:2612.02507 (repository folder KroneckerTilings).

Sources. V. Nwabuisi, "All character-table row sums and almost all Kronecker coefficients are in #P", hexagon:2612.02414v2 (cited below as [N]). D. Ganz, "Relabeling three-way tables and counting Kronecker coefficients", hexagon:2612.02507 (cited as [G]; repository folder KroneckerTilings).

## Headline

Let k ≥ 3. Take n copies of a Haar-random pure state on k parties. Each party runs weak Schur sampling and reports a Young diagram. To first order the k diagrams are independent Plancherel diagrams, and the error has an exact asymptotic. The total variation distance from k independent Plancherel diagrams is (2^{k−2} π^{−k/2} + o(1)) n^{−(k−2)}, which is (2/π^{3/2} + o(1))/n ≈ 0.359/n for k = 3. The χ²-distance equals Σ_{ρ ≠ 1^n} |C_ρ|^{2−k} exactly.

The same law is the law of the root shapes of a uniformly random three-way table in any tiling of [G] Theorem 3.1. Using [N] Theorem 7.1, it can be sampled exactly in polynomial expected time, even though its point probabilities are Kronecker coefficients.

## New results

| # | Statement (short) | Status |
|---|---|---|
| 1 | Exact χ² identity and total-variation asymptotics: TV(K_n^{(k)}, Pl_n^{⊗k}) = (2^{k−2}π^{−k/2}+o(1)) n^{2−k} for every k ≥ 3, with KL bounds | PROVED |
| 2 | Three readings of Theorem 1: (a) weak Schur sampling on n copies of a Haar-random k-partite pure state versus the maximally mixed state, for local dimension d ≥ n⁴; (b) root shapes of a uniformly random k-way table in any tiling of [G] Thm 3.1; (c) an exact likelihood-ratio identity for every d | PROVED |
| 3 | Conditional law. For independent Plancherel λ, μ: n·TV(P_{λ,μ}, Pl_n) − \|X₂(λ)X₂(μ)\|/√π → 0 in L¹, so n·TV(P_{λ,μ}, Pl_n) ⇒ \|G₁G₂\|/√π | PROVED |
| 4 | Exact classical sampler in polynomial expected time for K_n and for the finite-d law P_d (d ≥ n²). Covers root shapes of a uniform random table and Schur-sampling outcomes of a random tripartite state | PROVED, with [N] Theorem 7.1 and (60) as inputs (uniformity caveat in §Errors) |
| 5 | At independent uniform outcome triples, the optimal-test likelihood ratio of Theorem 2(c) tends to e^{6561/1000} in probability | PROVED (from [N] (59)) |

### Notation

- Pl_n(λ) = f_λ²/n! is Plancherel measure on partitions of n.
- r_λ(ρ) = χ^λ(ρ)/f_λ.
- C_ρ is the conjugacy class of cycle type ρ in S_n, and |C_ρ| = n!/z_ρ.
- X_ρ(λ) = |C_ρ|^{1/2} r_λ(ρ). For the class of transpositions write X₂(λ) = binom(n,2)^{−1/2} Σ_{b∈λ} c(b), where c(b) is the content of box b. This uses the classical identity χ^λ(τ)/f_λ = Σ_b c(b)/binom(n,2).
- For k ≥ 2, let g_k(λ₁,…,λ_k) = dim Hom_{S_n}(1, S^{λ₁}⊗…⊗S^{λ_k}). The Kronecker coefficient is g = g₃.
- **Kronecker law:** K_n^{(k)}(λ₁,…,λ_k) = g_k(λ) Π f_{λ_i}/(n!)^{k−1}. Write K_n = K_n^{(3)}.
- **Likelihood ratio:** R^{(k)}_n = n! g_k/Π f_{λ_i}. For k = 3 this is [N]'s R_n.
- **Tensor-product law** of [N]: P_{λ,μ}(ν) = f_ν g(λ,μ,ν)/(f_λ f_μ).
- Support s(ρ) is the number of non-fixed points of ρ.

**Lemma A (basic identities).**

- (i) K_n^{(k)} is a probability measure.
- (ii) Every (k−1)-dimensional marginal of K_n^{(k)} is Pl_n^{⊗(k−1)}. For k = 3, K_n(λ,μ,ν) = Pl_n(λ)Pl_n(μ)P_{λ,μ}(ν).
- (iii) dK_n^{(k)}/dPl_n^{⊗k} = R^{(k)}_n = Σ_ρ |C_ρ|^{1−k/2} Π_i X_ρ(λ_i).
- (iv) Under Pl_n the family {X_ρ} is orthonormal.

*Proof.*

(i) By character orthogonality, Σ_λ f_λ χ^λ(σ) = n!·[σ = 1]. Expand g_k = (1/n!) Σ_σ Π_i χ^{λ_i}(σ). Then Σ_λ g_k Π f_{λ_i} = (1/n!)(n!)^k.

(ii) Summing over λ_k gives the same computation with k−1 factors and an extra factor n!. For k = 3 it gives Σ_ν g f_ν = f_λ f_μ. The factorisation of K_n is then a rewriting.

(iii) The ratio is n! g_k/Π f. Insert g_k = Σ_ρ z_ρ^{−1} Π χ^{λ_i}(ρ) and r = |C|^{−1/2}X to get n! Σ_ρ z_ρ^{−1} Π r = Σ_ρ |C_ρ| · |C_ρ|^{−k/2} Π X.

(iv) Compute E_Pl[X_ρX_σ] = (|C_ρ||C_σ|)^{1/2}(1/n!) Σ_λ χ^λ(ρ)χ^λ(σ). Column orthogonality gives δ_{ρσ} z_ρ, so the expectation is δ_{ρσ}. ∎

**Lemma B (class-size tail).** Let S_n = Σ_{ρ ⊢ n, s(ρ) ≥ 3} 1/|C_ρ|. Then S_n ≤ C/n³ for an absolute constant C and all n ≥ 3.

*Proof.* Write ρ = ρ̄ ∪ 1^{n−s}, where ρ̄ ⊢ s has no part equal to 1. Then 1/|C_ρ| = z_ρ̄/(n)_s.

- s = 3, 4, 5: the types are (3); (4), (2,2); (5), (3,2). Their contributions are 3/(n)₃, 12/(n)₄ and 11/(n)₅, all O(n^{−3}).
- s ≥ 6. There are three bounds.
  - Since j m_j ≤ s and m_j! ≤ m_j^{m_j}, we get z_ρ̄ = Π j^{m_j} m_j! ≤ s^{Σ m_j} ≤ s^{s/2}. The last step uses that all parts are at least 2.
  - There are at most p(s) ≤ 2^{s−1} types.
  - (n)_s ≥ (n/e)^s, because Σ_{i<s} log(1−i/n) ≥ n∫₀^{s/n} log(1−x)dx ≥ −s.

  Since s ≤ n, the s-th term is at most ½(2e√s/n)^s ≤ ½(2e/√n)^s. For n ≥ 16e² the sum over s ≥ 6 is at most (2e/√n)⁶. For smaller n, enlarge C. ∎

### Theorem 1 (Kronecker law versus independent Plancherel)

For every k ≥ 3 and n ≥ 2:

(a) χ²(K_n^{(k)} ‖ Pl_n^{⊗k}) = Σ_{ρ⊢n, ρ≠1^n} |C_ρ|^{2−k}. For k = 3 this equals (1/n!) Σ_{λ,μ,ν} g(λ,μ,ν)² − 1 = Σ_{ρ≠1^n} 1/|C_ρ| = 2/(n(n−1)) + O(n^{−3}). For general k it equals binom(n,2)^{2−k}(1 + O(n^{−(k−2)})).

(b) Under Pl_n^{⊗k}, n^{k−2}(R^{(k)}_n − 1) ⇒ 2^{(k−2)/2} G₁⋯G_k, where the G_i are independent standard normal variables. The second moments also converge, to 2^{k−2}.

(c) TV(K_n^{(k)}, Pl_n^{⊗k}) = (2^{k−2}π^{−k/2} + o(1)) n^{−(k−2)}. For k = 3 this is (2/π^{3/2} + o(1))/n.

(d) 8π^{−3}n^{−2}(1+o(1)) ≤ KL(K_n ‖ Pl_n^{⊗3}) ≤ 2n^{−2}(1+o(1)). For general k the bounds are 2·4^{k−2}π^{−k}n^{−2(k−2)}(1+o(1)) ≤ KL ≤ 2^{k−2}n^{−2(k−2)}(1+o(1)).

*Proof.*

(a) By Lemma A(iii)–(iv), R−1 = Σ_{ρ≠1} |C_ρ|^{1−k/2} Π X_ρ(λ_i). The products Π_i X_ρ(λ_i) are orthonormal under the product measure. Hence E(R−1)² = Σ_{ρ≠1}|C_ρ|^{2−k}.

For k = 3 the identity also follows from the classical formula Σ_{λ,μ,ν} g² = Σ_ρ z_ρ, since E_{Pl^{⊗3}}R² = (1/n!)Σ g².

Asymptotics: the transposition class contributes binom(n,2)^{2−k}. Every other class has s ≥ 3. Lemma B and 1/|C_ρ| ≤ S_n give Σ_{s(ρ)≥3}|C_ρ|^{2−k} ≤ S_n^{k−2} ≤ (C/n³)^{k−2}.

(b) Split R−1 = A + B.

- The transposition term is A = binom(n,2)^{1−k/2} Π X₂(λ_i).
- The remainder B satisfies E B² ≤ (C/n³)^{k−2}, by (a).

Hence n^{k−2}B → 0 in L². Kerov's central limit theorem for Plancherel measure gives X₂ ⇒ N(0,1). The precise inputs are S. Kerov, C. R. Acad. Sci. Paris 316 (1993), and Ivanov–Olshanski 2002 as cited in [N]. The case of fixed degree in [N] Lemma 6.1 gives the same result by the method of moments. The coordinates are independent under the product measure, and n^{k−2}binom(n,2)^{1−k/2} → 2^{(k−2)/2}. Slutsky's lemma gives the limit law. The second moments are n^{2(k−2)}E(R−1)² → 2^{k−2} by (a).

(c) TV = ½E|R−1|. Bounded second moments make |n^{k−2}(R−1)| uniformly integrable. So E|n^{k−2}(R−1)| → 2^{(k−2)/2}(E|G|)^k = 2^{(k−2)/2}(2/π)^{k/2}. Halving gives 2^{k−2}π^{−k/2}.

(d) The upper bound is KL ≤ log(1+χ²) ≤ χ², together with (a). The lower bound is Pinsker's inequality KL ≥ 2TV², together with (c). ∎

Remark (k = 2). The statement fails for k = 2. There R^{(2)} = [λ=μ]/Pl_n(λ), and the two diagrams are equal almost surely. Three parties is the threshold at which the joint shape law becomes asymptotically independent.

### Theorem 2 (three readings)

Fix k ≥ 3 and local dimension d ≥ 1. Let V_i = C^d.

**(a) Random states.** Let ψ be Haar-random in V₁⊗…⊗V_k, and let each party apply weak Schur sampling to its n subsystems of ψ^{⊗n}. The outcome law is

P_d(λ) = g_k(λ) Π_i s_{λ_i}(1^d) / binom(d^k+n−1, n).

For the maximally mixed state the outcome law is Q_d(λ) = Π_i f_{λ_i}s_{λ_i}(1^d)/d^n. If d ≥ n⁴, then TV(P_d, K_n^{(k)}) = O(n^{−2}) and TV(Q_d, Pl_n^{⊗k}) = O(n^{−2}). Consequently the optimal advantage for distinguishing n copies of a random pure k-partite state from the maximally mixed state, using only the k local diagrams, is (2^{k−2}π^{−k/2}+o(1))n^{2−k}.

**(b) Random tables.** Let T be uniform among the multisets of n triples in [d]³. Fix any tiling of [G] Theorem 3.1 with alphabets of size d, and let Sh(T) be the shape of the root of the tile that contains T. Then Sh(T) has law P_d for k = 3, whichever tiling is chosen. The same holds for k-way tables, using the version of the tiling theorem for any number of axes stated in [G] §3.7. Hence, for d ≥ n⁴, the root shapes of a uniformly random table are three independent Plancherel diagrams up to total variation (2/π^{3/2}+o(1))/n.

The binary version (sets of distinct triples) has law g(λ,μ,ν′)Π s(1^d)/binom(d³,n). The same asymptotics hold for it, since ν ↦ ν′ preserves Plancherel measure and only flips the sign of X₂(ν).

**(c) Exact likelihood ratio.** For every d and every outcome in the support of Q_d,

dP_d/dQ_d = R^{(k)}_n · Π_{j=0}^{n−1}(1+j/d^k)^{−1}.

So the Neyman–Pearson test for (a) thresholds the Kronecker likelihood ratio n! g_k/Π f, with no dependence on d.

*Proof.*

(a) First, E[(ψψ*)^{⊗n}] is Π_sym/dim Sym^n(V₁⊗…⊗V_k). Next,

Sym^n(⊗V_i) = ((⊗_i V_i^{⊗n}))^{S_n} = ⊕_λ (⊗_i S_{λ_i}V_i) ⊗ (⊗_i S^{λ_i})^{S_n},

by Schur–Weyl duality on each party. The isotypic projector ⊗_i P_{λ_i} commutes with Π_sym, and its trace on Sym^n is g_k Π dim S_{λ_i}(C^d). This gives P_d. The formula for Q_d is the same computation applied to the identity operator.

By the hook-content formula, s_λ(1^d) = (f_λ/n!) Π_{b∈λ}(d+c(b)). Hence

- P_d = K_n^{(k)} · Π_i Π_{b∈λ_i}(1+c(b)/d) · Π_j(1+j/d^k)^{−1}, and
- Q_d = Pl_n^{⊗k} · Π_i Π_b(1+c(b)/d).

For d ≥ n⁴ we have |c(b)|/d ≤ n^{−3}. So |log Π_b(1+c(b)/d)| ≤ 2n·n^{−3}, and |log Π_j(1+j/d^k)| ≤ n²/d³. Both density factors are therefore 1+O(n^{−2}) uniformly, and the two total-variation bounds follow. The advantage of the best test on the k diagrams is TV(P_d,Q_d), which lies within O(n^{−2}) of TV(K_n^{(k)}, Pl^{⊗k}). Theorem 1(c) finishes the proof.

(b) In [G] Theorem 3.1, the tiles partition all tables of mass n. A root of shape (λ,μ,ν) has one place for each triple of semistandard tableaux over [d] of shapes λ, μ, ν, and each place receives exactly one output. So a tile has s_λ(1^d)s_μ(1^d)s_ν(1^d) tables. The number of roots of shape (λ,μ,ν) is g(λ,μ,ν), in every tiling. The number of tables is binom(d³+n−1,n). Dividing gives P_d. The binary statement uses the distinct-triple version of the same theorem, whose root counts are g(λ,μ,ν′).

(c) Divide the two formulas in (a). The factors Π_b(1+c(b)/d) cancel. ∎

### Theorem 3 (tensor products of two Plancherel irreducibles)

Let λ, μ be independent Pl_n-random. Then

E | n·TV(P_{λ,μ}, Pl_n) − |X₂(λ)X₂(μ)|/√π | → 0.

In particular n·TV(P_{λ,μ}, Pl_n) ⇒ |G₁G₂|/√π, and E[n·TV(P_{λ,μ},Pl_n)] → 2/π^{3/2}.

Here X₂(λ) = Σ_b c(b)/binom(n,2)^{1/2} is the normalised content sum. So, to first order, the constituent law of S^λ⊗S^μ deviates from Plancherel by an amount proportional to the product of the two content sums.

*Proof.* By Lemma A, P_{λ,μ}(ν)/Pl_n(ν) = R_n(λ,μ,ν). As in Theorem 1(b), write n(R_n−1) = a_n X₂(λ)X₂(μ)X₂(ν) + nB, where a_n = n·binom(n,2)^{−1/2} → √2. Then

| n·TV(P_{λ,μ},Pl) − (a_n/2)|X₂(λ)X₂(μ)|·m_n | ≤ ½ (E_ν (nB)²)^{1/2},

where m_n = E_{Pl}|X₂|. Averaging over (λ,μ) with Cauchy–Schwarz bounds the right side in L¹ by ½(n² S_n)^{1/2} = O(n^{−1/2}).

Next, m_n → √(2/π). This holds because X₂ ⇒ N(0,1) with E X₂² = 1, which gives uniform integrability. Then (a_n/2)m_n → 1/√π, and E|X₂(λ)X₂(μ)| ≤ 1. Together these give the L¹ statement. Kerov's limit theorem and independence give the limit law. The expectation is (1/√π)(2/π) = 2/π^{3/2}, in agreement with Theorem 1(c), because TV(K_n, Pl^{⊗3}) = E_{λ,μ} TV(P_{λ,μ},Pl). This identity holds because the two measures share the (λ,μ)-marginal Pl⊗Pl. ∎

### Theorem 4 (exact classical sampling of the Kronecker law)

There is a randomized algorithm that outputs a sample exactly distributed as K_n, in expected time polynomial in n. For every d ≥ n², the law P_d of Theorem 2 can likewise be sampled exactly in polynomial expected time, for any d ≥ n² given in binary. Equivalently, the following two objects can be sampled exactly without constructing a tiling or computing any Kronecker coefficient:

- the root-shape triple of a uniformly random three-way table over [d]³ in [G] Theorem 3.1, whose tilings require global search;
- the Schur-sampling outcome triple of n copies of a Haar-random tripartite pure state.

The binary-table and antisymmetric versions follow by conjugating ν.

Inputs:

- [N] Theorem 7.1, applied as in [N] §7.1 to pairs (λ,μ) ∈ A_{n,3}(a)². For such pairs it samples ν exactly from P_{λ,μ} in polynomial expected time, with the polynomial bound uniform over the pairs (see §Errors).
- [N] (60): the Plancherel complement of the family U_n has probability exp(−Ω(n^{2/3−ε} log n)).

*Algorithm.*

1. Sample λ, μ independently from Pl_n exactly. Use RSK applied to a uniformly random permutation, which is produced by exact Fisher–Yates with rejection on random bits.
2. If (λ,μ) ∈ A_{n,3}(a)², a polynomial-time test, sample ν with [N] Theorem 7.1.
3. Otherwise compute the full character table of S_n by the Murnaghan–Nakayama recursion with memoisation, in p(n)^{O(1)}poly(n) = exp(O(√n)) time. From it compute all g(λ,μ,ν), ν ⊢ n, and sample ν exactly from P_{λ,μ}.
4. For P_d, accept the triple with probability Φ_d/5, where Φ_d = Π_{i=1}^{3}Π_{b∈λ_i}(1+c(b)/d) · Π_j(1+j/d³)^{−1}. Otherwise restart.

*Proof.*

Correctness: by Lemma A(ii), steps 1–3 output K_n exactly. Step 4 is rejection sampling from K_n towards P_d = K_n Φ_d (Theorem 2(a)). It is valid because 0 ≤ Φ_d ≤ exp(3binom(n,2)/d) ≤ e^{3/2} < 5 for d ≥ n². Here we use Σ_b c(b) ≤ binom(n,2), and d+c(b) > 0 because d ≥ n > ℓ(λ_i)−1. The acceptance probability is E_{K_n}Φ_d/5 = 1/5. Φ_d is an explicit rational number, so the comparison with a uniform variable uses O(1) expected random bits beyond its bit length.

Expected time:

- For large n, U_n ⊂ A_{n,3}(a), since n^{2/3−η} ≤ an^{2/3} and n^{4/3−θ} ≤ a^{1/3}n^{4/3}.
- So step 3 is reached with probability at most 2exp(−Ω(n^{2/3−ε}log n)), by [N] (60). Its cost is exp(O(√n)), so it contributes o(1) to the expectation.
- Step 2 contributes a polynomial bound by the cited uniformity.
- Step 4 adds a geometric number of rounds with mean 5. ∎

Remark (sampling versus counting). Each point probability K_n(λ,μ,ν) = g(λ,μ,ν)f_λf_μf_ν/(n!)² determines a Kronecker coefficient, and exact computation of these is #P-hard in general (Bürgisser–Ikenmeyer, as cited in [N]). On a quantum computer, the law P_d is produced by weak Schur sampling of the maximally mixed state on the symmetric subspace. Theorem 4 shows that a classical computer reproduces this output distribution exactly, in expected polynomial time. So Kronecker-type Schur sampling of random symmetric tripartite states is not a candidate for a separation between quantum and classical sampling.

### Corollary 5 (typical uniform outcomes)

For independent uniform λ, μ, ν ⊢ n and any d = d(n) ≥ n²:

- the likelihood ratio dP_d/dQ_d(λ,μ,ν) of Theorem 2(c) tends to e^{6561/1000} ≈ 707 in probability;
- dK_n/dPl_n^{⊗3} tends to the same limit.

Thus outcomes that look like three independent uniform partitions are about 707 times more likely from a random pure state than from the maximally mixed state. Since such outcomes have super-polynomially small Plancherel probability, this does not affect Theorem 1(c).

*Proof.* By Theorem 2(c) the ratio is R_n·Π_j(1+j/d³)^{−1}. The second factor is 1+O(n²/d³) = 1+o(1). Apply [N] (59). ∎

## What is new relative to the sources

- **Theorem 1.**
  - [N] §6 proves n(R_n−1) ⇒ √2G₁G₂G₃ under Plancherel labels (k = 3), and gives the L² bound O(n^{−3}) after removing transpositions.
  - [G] does not consider probability.
  - We add the exact χ² identity, uniform integrability, the total-variation constant 2/π^{3/2}, every k ≥ 3 with constant 2^{k−2}π^{−k/2}, and KL bounds.
- **Theorem 2.**
  - [N] uses P_{λ,μ}, the dimension-weighted law, but not random states or tables.
  - [G] Theorem 3.1 gives root counts g, but no law on shapes.
  - We add the identification of the three laws (Haar-random state outcomes, root shapes of random tables, Kronecker law), the bound for finite d ≥ n⁴, and the exact likelihood-ratio identity that holds for every d.
- **Theorem 3.**
  - [N] §7.1 proves ‖P_{λ,μ}/Pl−1‖₂² = O(n^{−2/3}) for uniform-typical inputs.
  - We add the exact first-order total-variation law, |X₂X₂|/(√π n), for Plancherel inputs.
- **Theorem 4.**
  - [N] Theorem 7.1 samples ν given (λ,μ) in a density-one family.
  - [G] notes that selecting roots needs global search.
  - We add an exact polynomial-expected-time sampler for the joint law K_n and for P_d with d ≥ n². This includes the root-shape law of uniform random tables, without any tiling.
- **Corollary 5.**
  - [N] (59) gives the typical size e^{6561/1000}.
  - We add its reading as the optimal test statistic between pure and maximally mixed random states.

## Errors or gaps found in the sources

- [N] Theorem 7.1 states polynomial expected time "for the tensor pairs just considered", but does not state that the polynomial bound is uniform over all pairs in A_{n,3}(a)². The proof's constants (C, θ, the envelope M_s) depend only on the family, so the uniformity holds, but it should be written explicitly. Theorem 4 uses it.
- [N] §6, first display: the expansion of R_n − 1 is printed with weights (n)_{|ρ|}/z_ρ in front of products of X's. With the normalisation X_ρ = |C_ρ|^{1/2} r(ρ), the correct weight is |C_ρ|^{−1/2} = (z_ρ/(n)_{|ρ|})^{1/2}. The squared-norm statement that follows, Σ z/(n)_s, is consistent with the corrected weight, so this is a typographical point only.
- [G] §3.7: the multiplicities 2, 2, 4 at ((6,3)³, (6,3)³, (12,6)³) were rechecked and are correct (Enumeration-only data).
- No error was found in [N] (59). The constant (27/10)³/3 = 6.561 was rechecked from the uniform limit shape: E Σc²/n² → (2/3)∫₀^∞ x³/(1+e^{πx/√6})dx = 7/5, so n·r(3-cycle) → 3(7/5 − 1/2) = 27/10.

## Enumeration-only data

These figures come from exact character tables via Murnaghan–Nakayama in 128-bit integers. They are sanity checks, not proofs.

- For n = 2,…,16, the computed χ²(K_n‖Pl^{⊗3}) agrees with Σ_{ρ≠1}1/|C_ρ| to all printed digits, e.g. 9.538619·10^{−3} at n = 16.
- n²χ² takes the values 3.14 (n=10), 2.71 (12), 2.54 (14), 2.44 (16). These decrease towards 2, as expected from 2n/(n−1) + 3n²/(n)₃ + ….
- n·TV(K_n, Pl^{⊗3}) takes the values 0.458 (n=10), 0.420 (12), 0.420 (14), 0.408 (16). These decrease towards 2/π^{3/2} ≈ 0.359.
- g((6,3),(6,3),(6,3)) = 2 and g((12,6),(12,6),(12,6)) = 4.

## Open questions

1. Is KL(K_n‖Pl^{⊗3}) ~ 1/n², which is half the χ² asymptotic? This needs a third-moment bound for R_n − 1, that is, cubic structure constants of class sums.
2. Fixed local dimension d with n → ∞ gives the concentration regime of the quantum marginal problem. Is the analogue of Theorem 1, comparing P_d with Q_d, a TV distance of order n^{−α} for some explicit α?
3. Can the sampler of Theorem 4 be made to output a uniformly random table together with a root of a fixed tiling, that is, a polynomial-time root-selection rule in law?
4. In Theorem 3, does a deterministic version hold for explicit families, for instance n·TV(P_{λ,μ},Pl) → 0 for self-conjugate λ, where X₂(λ) = 0?
